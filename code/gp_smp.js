// gp_smp.js - Cex_GenPerf_001
// Controllo del sampler gp.smp~ (oggetto [v8] dentro l'abstraction). Traduce i messaggi
// del sequencer e del pannello nei parametri del motore gen~ (code/gp_smp.genexpr),
// carica file e kit, calcola le fette e gestisce la registrazione.
//
// Argomento: numero di traccia (buffer~ <t>_gpsmp, buffer~ temporaneo <t>_gptmp)
//
// Inlet 0:
//   note <n> | gate <vel> <ms> | mod <0..1>        dal sequencer (nota 48 = C3 = altezza originale)
//   m_A m_B m_C m_D m_tune <amount>                matrice di modulazione: manopola + amount × mod
//   m_freeze <amount>                              freeze attivo quando Freeze + amount × mod supera 0.5
//   steptime <ms>                                  durata di un 1/16
//   mode <0..4>                                    one-shot, slice, kit, granulare, wavetable
//   ui <A|B|C|D> <0..1>                            le quattro manopole (significato secondo la modalità)
//   tune <semitoni> | rev <0/1> | freeze <0/1>
//   nslices <0..3> (4/8/16/32) | cut <0/1> (uguali/transienti)
//   rec <0/1> | recsrc <0/1> (ingresso/mix) | recbars <0..2> (1/2/4 battute)
//   replace [percorso] | kit [cartella] | drop <percorso> | droptype <tipo>
//   fname <nome> (da info~) | pos <0..1> | recst <0/1> (dal motore) | init
//   savestate <wav> | loadstate <wav>              preset (gp_preset.js): stato nel dict <t>_gpsmpstate, buffer nel .wav
// Inlet 1: bang a lettura completata del buffer~ temporaneo (caricamento del kit)
// Inlet 2: bang a lettura completata del buffer~ principale
// Outlet 0: parametri del gen~   1: buffer~ principale   2: buffer~ temporaneo
// Outlet 3: verso il pannello (label, knob, recbtn, setmode, view, dests = nomi delle manopole per il motore)
// Outlet 4: selector~ della sorgente da registrare   5: opendialog fold

autowatch = 1;
inlets = 3;
outlets = 6;

const TRACK = jsarguments.length > 1 ? jsarguments[1] : 7;
const BUF = TRACK + "_gpsmp", TMP = TRACK + "_gptmp";
const MODES = ["one-shot", "slice", "kit", "granular", "wavetable"];
const LABELS = [
	["Start", "Length", "Attack", "Release"],
	["Shift", "Length", "Attack", "Release"],
	["Shift", "Length", "Attack", "Release"],
	["Position", "Grain", "Density", "Spray"],
	["Position", "Window", "Attack", "Release"]
];
const KEYS = ["A", "B", "C", "D"];
const DEF = [[0, 1, 0.05, 0.3], [0, 1, 0.05, 0.3], [0, 1, 0.05, 0.3], [0.3, 0.3, 0.45, 0.1], [0.2, 0.5, 0.1, 0.4]];
const knobs = DEF.map(a => a.slice());
const NSL = [4, 8, 16, 32], BARS = [1, 2, 4];

const S = {
	mode: 0, tune: 0, rev: 0, freeze: 0,
	note: 48, mod: 0, mm: { A: 0, B: 0, C: 0, D: 0, tune: 0, freeze: 0 }, fzOut: -1, vel: 1, dur: 100, stepms: 125,
	nsl: 16, cut: 0, recbars: 1, recording: false, trigc: 0, recc: 0,
	sliceStarts: [0, 1], kitStarts: null, fileName: "", dropType: "",
	frames: 1, durms: 1, marksKey: "",
	lastPos: -2, lastRecSt: 0, kitQ: [], kitData: [], kitDir: "",
	fixedName: null   // nome da mostrare dopo un preset (il buffer arriva da un .wav del banco)
};

const clamp = (v, lo, hi) => Math.max(lo, Math.min(hi, v));
const ratioOf = st => Math.pow(2, st / 12);
const base = p => String(p).replace(/[\\/]+$/, "").split(/[\\/]/).pop();
const gen = (...a) => outlet(0, ...a);
const view = (...a) => outlet(3, "view", ...a);

// ---------- dal sequencer ----------
function note(n) { S.note = n; }
function gate(v, ms) {
	S.vel = v;
	S.dur = ms;
	apply();
	S.trigc++;
	gen("trig", S.trigc);
}
function mod(v) {
	S.mod = v;
	freezeOut();
	if (S.mode >= 3 && modOn()) apply();   // granulare e wavetable seguono la mod in continuo
}
// matrice di modulazione: amount per manopola (somma degli slot, 1 = 100%)
const modOn = () => Object.keys(S.mm).some(k => S.mm[k] !== 0);
function setmm(k, v) { S.mm[k] = +v || 0; apply(); freezeOut(); }
function m_A(v) { setmm("A", v); }
function m_B(v) { setmm("B", v); }
function m_C(v) { setmm("C", v); }
function m_D(v) { setmm("D", v); }
function m_tune(v) { setmm("tune", v); }
function m_freeze(v) { setmm("freeze", v); }
function steptime(ms) { if (ms > 0) S.stepms = ms; }
function anything() { post("gp_smp: unknown message " + messagename + "\n"); }

// ---------- parametri del motore secondo la modalità ----------
function regions() {
	if (S.mode === 2 && S.kitStarts) return S.kitStarts;
	return S.sliceStarts;
}

// marker per la vista: terne <etichetta> <da> <a>, con a < 0 = linea singola
function marks(...m) {
	const key = m.map(v => typeof v === "number" ? v.toFixed(4) : v).join(" ");
	if (key === S.marksKey) return;
	S.marksKey = key;
	view("marks", ...m);
}

function apply() {
	// manopole effettive: valore + amount × mod; Tune: ±24 semitoni per amount 1
	const [A, B, C, D] = knobs[S.mode].map((v, i) => clamp(v + S.mm[KEYS[i]] * S.mod, 0, 1));
	const tn = S.tune + S.mm.tune * S.mod * 24;
	const atk = 1 + C * C * 500, rel = 5 + D * D * 2000;
	const n48 = Math.round(S.note) - 48;
	const dur = Math.max(1, S.durms), frames = Math.max(1, S.frames);
	gen("vel", S.vel);
	gen("dur", S.dur);
	gen("rev", S.rev);
	switch (S.mode) {
		case 0: {   // one-shot: nota = altezza
			const st = clamp(A, 0, 0.99);
			const en = st + (1 - st) * Math.max(0.01, B);
			gen("rs", st);
			gen("re", en);
			gen("ratio", ratioOf(n48 + tn));
			gen("atk", atk); gen("rel", rel);
			marks("", st, en, "start", st, -1, "end", en, -1);
			break;
		}
		case 1: case 2: {   // slice / kit: nota = quale fetta
			const r = regions(), n = r.length - 1;
			const shift = Math.round(A * (n - 1));
			const idx = (((n48 + shift) % n) + n) % n;
			const en = r[idx] + (r[idx + 1] - r[idx]) * Math.max(0.05, B);
			gen("rs", r[idx]);
			gen("re", en);
			gen("ratio", ratioOf(tn));
			gen("atk", atk); gen("rel", rel);
			marks((S.mode === 2 ? "sample " : "slice ") + (idx + 1), r[idx], en, "shift", r[shift], -1);
			break;
		}
		case 3: {  // granulare: nota = altezza dei grani
			const gp = A, gs = 10 + B * B * 490;
			const sw = D * 500 / dur;              // spray: fino a +/- 0.5 s
			gen("gpos", gp);
			gen("gsize", gs);
			gen("gdens", 1 + C * C * 99);
			gen("spray", D);
			gen("ratio", ratioOf(n48 + tn));
			gen("atk", 20); gen("rel", 400);
			marks("spray", gp - sw, gp + sw, "grain", gp, gp + gs / dur, "pos", gp, -1);
			break;
		}
		case 4: {  // wavetable: nota = altezza (48 = C3 = 130.8 Hz)
			const gp = A, wl = Math.round(64 * Math.pow(2, B * 6));
			const wn = Math.min(1, wl / frames), ws = gp * (1 - wn);
			gen("gpos", gp);
			gen("wlen", wl);
			gen("wfreq", 440 * Math.pow(2, (S.note + tn - 69) / 12));
			gen("atk", atk); gen("rel", rel);
			marks("window " + wl, ws, ws + wn, "pos", ws, -1);
			break;
		}
	}
}

// ---------- dal pannello ----------
function sendPanel() {
	LABELS[S.mode].forEach((l, i) => outlet(3, "label", KEYS[i], l));
	outlet(3, "dests", ...LABELS[S.mode]);
	knobs[S.mode].forEach((v, i) => outlet(3, "knob", KEYS[i], v));
	view("mode", MODES[S.mode]);
	sendSlicesView();
}

function sendSlicesView() {
	if (S.mode === 1 || S.mode === 2) view("slices", ...regions());
	else view("slices");
}

function mode(m) {
	S.mode = clamp(Math.round(m), 0, 4);
	gen("mode", S.mode);
	sendPanel();
	apply();
}
function ui(k, v) {
	const i = KEYS.indexOf(String(k));
	if (i < 0) return;
	knobs[S.mode][i] = clamp(v, 0, 1);
	apply();
}
function tune(v) { S.tune = v; apply(); }
function rev(v) { S.rev = v ? 1 : 0; apply(); }
function freeze(v) {
	S.freeze = v ? 1 : 0;
	freezeOut();
}
// freeze effettivo: pulsante + matrice (amount × mod), acceso sopra 0.5
function freezeOut() {
	const f = S.freeze + S.mm.freeze * S.mod > 0.5 ? 1 : 0;
	if (f === S.fzOut) return;
	S.fzOut = f;
	gen("freeze", f);
	view("freeze", f);
}
function nslices(i) { S.nsl = NSL[clamp(i, 0, 3)]; computeSlices(); }
function cut(v) { S.cut = v ? 1 : 0; computeSlices(); }
function recbars(i) { S.recbars = BARS[clamp(i, 0, 2)]; }
function recsrc(v) { outlet(4, v ? 2 : 1); }
function normalize() {
	outlet(1, "normalize", 0.95);   // picco a -0.4 dB
	view("reload");
}

// ---------- caricamento ----------
function replace(path) {
	S.kitStarts = null;
	S.fixedName = null;
	if (path === undefined) { outlet(1, "replace"); return; }   // finestra di scelta del file
	S.fileName = base(path);
	outlet(1, "replace", path);
}
function fname(n) { S.fileName = S.fixedName || base(n) || S.fileName; }   // nome vuoto: lettura fallita, resta il nome di prima
function droptype(t) { S.dropType = String(t); }
function drop(path) {
	if (S.dropType === "fold") kit(path);
	else replace(path);
}

// bang: inlet 2 = buffer principale letto, inlet 1 = buffer temporaneo letto (kit)
function bang() {
	if (inlet === 2) postload();
	else if (inlet === 1) kitNext();
}

function postload() {
	const b = new Buffer(BUF);
	S.frames = b.framecount();
	S.durms = b.length();
	S.marksKey = "";
	computeSlices();
	apply();
	view("file", S.fileName);
	view("reload");
}

// ---------- fette ----------
function computeSlices() {
	S.sliceStarts = S.cut ? transients(S.nsl) : equal(S.nsl);
	sendSlicesView();
}
function equal(n) {
	const s = [];
	for (let i = 0; i <= n; i++) s.push(i / n);
	return s;
}
// transienti: aumento di energia (log) su blocchi di 512 campioni; si tengono gli n-1 più forti
function transients(n) {
	const b = new Buffer(BUF);
	const N = b.framecount();
	if (N < 4096) return equal(n);
	const x = b.peek(1, 0, N);
	const H = 512, nb = Math.floor(N / H);
	const E = new Array(nb);
	for (let i = 0; i < nb; i++) {
		let e = 0;
		for (let j = i * H; j < (i + 1) * H; j++) e += x[j] * x[j];
		E[i] = Math.log(e / H + 1e-9);
	}
	const cand = [];
	for (let i = 2; i < nb - 1; i++) {
		const f = E[i] - E[i - 1];
		if (f > 0.5 && f >= E[i + 1] - E[i] && E[i] > -14) cand.push([f, i]);
	}
	cand.sort((p, q) => q[0] - p[0]);
	const pick = [];
	for (const [, i] of cand) {
		if (pick.length >= n - 1) break;
		if (pick.every(q => Math.abs(q - i) >= 4)) pick.push(i);
	}
	pick.sort((p, q) => p - q);
	return [0, ...pick.map(i => i * H / N), 1];
}

// ---------- kit: tutti i file audio di una cartella, uno dopo l'altro nel buffer ----------
function kit(dir) {
	if (dir === undefined) { outlet(5, "bang"); return; }   // finestra di scelta della cartella
	const d = String(dir).replace(/[\\/]*$/, "/");
	const names = [];
	const f = new Folder(d);
	f.reset();
	while (!f.end) {
		if (f.filename && /\.(wav|aif|aiff|flac|mp3|m4a)$/i.test(f.filename)) names.push(f.filename);
		f.next();
	}
	f.close();
	names.sort();
	if (!names.length) { post("gp_smp: no audio files in " + d + "\n"); return; }
	S.kitDir = base(d);
	S.fixedName = null;
	S.kitQ = names.slice(0, 32).map(n => d + n);
	S.kitData = [];
	outlet(2, "replace", S.kitQ[0]);
}

function kitNext() {
	if (!S.kitQ.length) return;
	const t = new Buffer(TMP);
	const n = t.framecount(), ch = t.channelcount();
	const a = Array.from(t.peek(1, 0, n));
	if (ch > 1) {
		const b = t.peek(2, 0, n);
		for (let i = 0; i < n; i++) a[i] = (a[i] + b[i]) * 0.5;
	}
	S.kitData.push(a);
	S.kitQ.shift();
	if (S.kitQ.length) { outlet(2, "replace", S.kitQ[0]); return; }
	// tutti caricati: concatena nel buffer principale
	const total = S.kitData.reduce((s, x) => s + x.length, 0);
	const m = new Buffer(BUF);
	m.send("sizeinsamps", total);
	const starts = [];
	let at = 0;
	for (const x of S.kitData) {
		starts.push(at / total);
		for (let i = 0; i < x.length; i += 65536) m.poke(1, at + i, x.slice(i, i + 65536));
		at += x.length;
	}
	starts.push(1);
	S.kitStarts = starts;
	S.fileName = "kit " + S.kitDir + " (" + S.kitData.length + " samples)";
	S.kitData = [];
	outlet(3, "setmode", 2);
	mode(2);
	postload();
}

// ---------- registrazione ----------
function rec(v) {
	if (v && !S.recording) {
		S.recording = true;
		S.kitStarts = null;
		outlet(1, "size", S.recbars * 16 * S.stepms);   // battute di 16 passi, in ms
		gen("rec", ++S.recc);
		view("rec", 1);
	} else if (!v && S.recording) {
		gen("rec", ++S.recc);        // ferma prima della fine
	}
}
function recst(v) {
	if (S.lastRecSt && !v && S.recording) {
		S.recording = false;
		S.fixedName = null;
		S.fileName = "recording";
		outlet(1, "normalize", 0.9);   // il mix delle tracce entra a livello basso
		outlet(3, "recbtn", 0);
		view("rec", 0);
		postload();
	}
	S.lastRecSt = v;
}

function pos(p) {
	if (Math.abs(p - S.lastPos) < 0.002) return;
	S.lastPos = p;
	view("pos", p);
}

// ---------- preset (gp_preset.js): stato in JSON nel dict <t>_gpsmpstate, chiave "json" ----------
// Il buffer va in un .wav (vale per file, kit e registrazioni); il nome mostrato resta quello originale.
const STATE = new Dict(TRACK + "_gpsmpstate");   // riferimento fisso: un dict senza riferimenti può sparire
function savestate(path) {
	S.fixedName = S.fileName;
	if (!writeWav(String(path))) outlet(1, "writewave", String(path));   // riserva: scrittura di buffer~
	STATE.set("json", JSON.stringify({
		knobs: knobs.flat(), kit: S.kitStarts || 0, name: S.fileName }));
}
// .wav a 32 bit float scritto dallo script con File: buffer~ writewave non sa scrivere su un percorso
// di rete (progetto aperto da \\server\cartella, che Max chiama "server:/cartella/..."), File sì.
function writeWav(path) {
	const b = new Buffer(BUF);
	const n = b.framecount(), ch = Math.max(1, b.channelcount());
	const ms = b.length();
	const sr = n > 0 && ms > 0 ? Math.round(n / (ms / 1000)) : 44100;
	let f;
	try { f = new File(path, "write", "WAVE"); } catch (e) { f = null; }
	if (!f || !f.isopen) { post("gp_smp: cannot write " + path + "\n"); return false; }
	const h = new DataView(new ArrayBuffer(44));
	const tag = (o, s) => { for (let i = 0; i < 4; i++) h.setUint8(o + i, s.charCodeAt(i)); };
	const data = n * ch * 4;
	tag(0, "RIFF"); h.setUint32(4, 36 + data, true); tag(8, "WAVE");
	tag(12, "fmt "); h.setUint32(16, 16, true); h.setUint16(20, 3, true); h.setUint16(22, ch, true);
	h.setUint32(24, sr, true); h.setUint32(28, sr * ch * 4, true); h.setUint16(32, ch * 4, true); h.setUint16(34, 32, true);
	tag(36, "data"); h.setUint32(40, data, true);
	f.position = 0;
	f.writebytes(Array.from(new Uint8Array(h.buffer)));
	const CH = 8192;
	for (let i = 0; i < n; i += CH) {
		const m = Math.min(CH, n - i);
		const fa = new Float32Array(m * ch);
		for (let c = 0; c < ch; c++) {
			let x = b.peek(c + 1, i, m);
			if (!Array.isArray(x) && !(x && x.length !== undefined)) x = [x];
			for (let k = 0; k < m; k++) fa[k * ch + c] = x[k] || 0;
		}
		f.writebytes(Array.from(new Uint8Array(fa.buffer)));
	}
	f.eof = f.position;
	f.close();
	return true;
}

function loadstate(path) {
	const j = STATE.get("json");
	if (!j) return;
	const s = JSON.parse(String(j));
	if (Array.isArray(s.knobs) && s.knobs.length === 20)
		knobs.forEach((a, m) => a.forEach((_, i) => { a[i] = clamp(+s.knobs[m * 4 + i] || 0, 0, 1); }));
	S.kitStarts = Array.isArray(s.kit) && s.kit.length > 1 ? s.kit.map(Number) : null;
	S.fileName = S.fixedName = String(s.name || base(path));
	if (readWav(String(path))) return;
	outlet(1, "replace", String(path));   // riserva (wav non scritto da writeWav): a lettura completata postload()
}

// legge con File un .wav scritto da writeWav (float 32 bit) e lo mette nel buffer: buffer~ replace non sa
// leggere da un percorso di rete. Altri formati: false, e si usa buffer~ replace.
function readWav(path) {
	let f;
	try { f = new File(path, "read"); } catch (e) { f = null; }
	if (!f || !f.isopen) return false;
	const hb = f.readbytes(44);
	if (!hb || hb.length < 44) { f.close(); return false; }
	const h = new DataView(Uint8Array.from(hb).buffer);
	const tag = o => String.fromCharCode(h.getUint8(o), h.getUint8(o + 1), h.getUint8(o + 2), h.getUint8(o + 3));
	if (tag(0) !== "RIFF" || tag(8) !== "WAVE" || tag(12) !== "fmt " || h.getUint16(20, true) !== 3 ||
		h.getUint16(34, true) !== 32 || tag(36) !== "data") { f.close(); return false; }
	const ch = h.getUint16(22, true), sr = h.getUint32(24, true);
	const n = Math.floor(h.getUint32(40, true) / (4 * ch));
	const m = new Buffer(BUF);
	m.send("sizeinsamps", n, ch);
	m.send("sr", sr);
	const CH = 8192;
	for (let i = 0; i < n; i += CH) {
		const k = Math.min(CH, n - i);
		const bytes = f.readbytes(k * ch * 4);
		if (!bytes || bytes.length < k * ch * 4) break;
		const fa = new Float32Array(Uint8Array.from(bytes).buffer);
		for (let c = 0; c < ch; c++) {
			const x = new Array(k);
			for (let j = 0; j < k; j++) x[j] = fa[j * ch + c];
			m.poke(c + 1, i, x);
		}
	}
	f.close();
	postload();
	return true;
}

function init() {
	gen("smp", BUF);
	gen("mode", S.mode);
	view("buf", BUF);
	sendPanel();
	apply();
}

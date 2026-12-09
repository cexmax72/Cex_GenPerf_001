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
//   play <0..3>                                    slice e kit: quale fetta suona ogni nota (vedi PLAY)
//   stepnum <n>                                    dal motore, prima di gate: passo del pattern (modo step)
//   rec <0/1> | recsrc <0/1> (ingresso/mix) | recbars <0..2> (1/2/4 battute)
//   replace [percorso] | kit [cartella] | drop <percorso> | droptype <tipo>
//   fname <nome> (da info~) | pos <0..1> | recst <0/1> (dal motore) | init
//   writeto <wav>                                  pannello CDP: buffer nel .wav, nome nel dict <t>_gpsmpname
//   savestate <cartella>                           preset (gp_preset.js): stato nel dict <t>_gpsmpstate; il campione
//                                                  va nella cartella dei campioni del progetto (data/samples/)
//   loadstate <cartella> [wav vecchio]             rilegge stato e campione (wav vecchio: banchi salvati prima di data/samples)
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
	["Slice", "Length", "Attack", "Release"],
	["Sample", "Length", "Attack", "Release"],
	["Position", "Grain", "Density", "Spray"],
	["Position", "Window", "Attack", "Release"]
];
const KEYS = ["A", "B", "C", "D"];
const DEF = [[0, 1, 0.05, 0.3], [0, 1, 0.05, 0.3], [0, 1, 0.05, 0.3], [0.3, 0.3, 0.45, 0.1], [0.2, 0.5, 0.1, 0.4]];
const knobs = DEF.map(a => a.slice());
const NSL = [4, 8, 16, 32], BARS = [1, 2, 4];
// slice e kit: la manopola A sceglie la fetta; play dice come la usano le note
//   0 fixed  ogni nota suona la fetta scelta
//   1 step   il passo k del pattern suona la fetta scelta + k
//   2 note   la nota sposta la fetta (C3 = fetta scelta, un semitono = una fetta)
//   3 random una fetta a caso a ogni nota
const PLAY = ["fixed", "step", "note", "random"];

const S = {
	mode: 0, tune: 0, rev: 0, freeze: 0,
	note: 48, mod: 0, mm: { A: 0, B: 0, C: 0, D: 0, tune: 0, freeze: 0 }, fzOut: -1, vel: 1, dur: 100, stepms: 125,
	nsl: 16, cut: 0, play: 0, step: 0, rnd: 0, recbars: 1, recording: false, trigc: 0, recc: 0,
	sliceStarts: [0, 1], kitStarts: null, fileName: "", dropType: "",
	frames: 1, durms: 1, marksKey: "",
	lastPos: -2, lastRecSt: 0, kitQ: [], kitData: [], kitDir: "",
	fixedName: null,  // nome da mostrare dopo un preset (il buffer arriva da un .wav del banco)
	srcPath: "",      // file da cui arriva il buffer ("" = sconosciuto, kit o registrazione)
	dirty: false      // buffer cambiato dopo la lettura (normalize): al salvataggio va riscritto
};

const clamp = (v, lo, hi) => Math.max(lo, Math.min(hi, v));
const ratioOf = st => Math.pow(2, st / 12);
const base = p => String(p).replace(/[\\/]+$/, "").split(/[\\/]/).pop();
const gen = (...a) => outlet(0, ...a);
const view = (...a) => outlet(3, "view", ...a);

// ---------- dal sequencer ----------
function note(n) { S.note = n; }
function stepnum(n) { S.step = Math.max(0, Math.round(n)); }
function gate(v, ms) {
	if (S.play === 3) S.rnd = Math.random();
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
		case 1: case 2: {   // slice / kit: A = fetta scelta, play = come la usano le note
			const r = regions(), n = r.length - 1;
			const sel = Math.round(A * (n - 1));
			const off = S.play === 1 ? S.step : S.play === 2 ? n48 : 0;
			const idx = S.play === 3 ? Math.min(n - 1, Math.floor(S.rnd * n)) : (((sel + off) % n) + n) % n;
			const en = r[idx] + (r[idx + 1] - r[idx]) * Math.max(0.05, B);
			gen("rs", r[idx]);
			gen("re", en);
			gen("ratio", ratioOf(tn));
			gen("atk", atk); gen("rel", rel);
			marks((S.mode === 2 ? "sample " : "slice ") + (idx + 1) + (S.play ? " · " + PLAY[S.play] : ""), r[idx], en, "sel", r[sel], -1);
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
// motore spento (traccia sul MIDI esterno, gp_midi.js): niente colpi nuovi né grani, uscita a zero
function active(v) { gen("active", v ? 1 : 0); }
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
function play(i) { S.play = clamp(Math.round(i), 0, 3); S.step = 0; apply(); }
function recbars(i) { S.recbars = BARS[clamp(i, 0, 2)]; }
function recsrc(v) { outlet(4, v ? 2 : 1); }
function normalize() {
	outlet(1, "normalize", 0.95);   // picco a -0.4 dB
	S.dirty = true;
	view("reload");
}

// ---------- caricamento ----------
function replace(path) {
	S.kitStarts = null;
	S.fixedName = null;
	S.dirty = false;
	S.srcPath = path === undefined ? "" : String(path);   // dalla finestra di scelta il percorso non arriva
	if (path === undefined) { outlet(1, "replace"); return; }   // finestra di scelta del file
	if (!S.initFile) S.initFile = String(path);   // il primo file (argomento della voce): lo ricarica New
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
	S.srcPath = "";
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
		S.srcPath = "";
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
// Il campione finisce nella cartella dei campioni del progetto (data/samples/) e il preset ne tiene il nome:
//   - file letto da disco e non modificato: copiato così com'è (se c'è già un file uguale si riusa);
//   - kit, registrazione, buffer normalizzato o file di origine sconosciuto: il buffer scritto in un .wav.
// Al recall il campione si rilegge sempre da data/samples/.
const STATE = new Dict(TRACK + "_gpsmpstate");   // riferimento fisso: un dict senza riferimenti può sparire

// pannello CDP (gp_cdpui.js): scrive il buffer in un .wav e il nome del campione nel dict <t>_gpsmpname
const NAME = new Dict(TRACK + "_gpsmpname");
function writeto(path) {
	NAME.set("name", S.fileName || "sample");
	NAME.set("frames", S.frames || 0);
	if (!writeWav(String(path))) NAME.set("frames", 0);
}

function savestate(dir) {
	S.fixedName = S.fileName;
	const file = keepSample(String(dir));
	STATE.set("json", JSON.stringify({
		knobs: knobs.flat(), kit: S.kitStarts || 0, name: S.fileName, file }));
}

const AUDIO = /\.(wav|wave|aif|aiff|flac|mp3|m4a)$/i;
const slash = p => String(p).replace(/\\/g, "/").toLowerCase();
function fsize(path) {
	let f;
	try { f = new File(path, "read"); } catch (e) { return -1; }
	if (!f || !f.isopen) return -1;
	const n = f.eof;
	f.close();
	return n;
}
// nomi dei file nella cartella (minuscoli). Serve Folder: File, se il percorso non esiste, cerca il solo
// nome nel search path di Max e troverebbe un altro file.
function listDir(dir) {
	const s = new Set();
	const f = new Folder(dir);
	f.reset();
	while (!f.end) { if (f.filename) s.add(String(f.filename).toLowerCase()); f.next(); }
	f.close();
	return s;
}
// nome libero nella cartella: se esiste già un file con lo stesso nome e la stessa grandezza è lo stesso campione
function freeName(dir, name, size) {
	const have = listDir(dir);
	const m = name.match(/^(.*?)(\.[^.]*)?$/), stem = m[1], ext = m[2] || "";
	for (let i = 1; i < 1000; i++) {
		const nm = i === 1 ? name : stem + "_" + i + ext;
		if (!have.has(nm.toLowerCase())) return nm;
		if (size >= 0 && fsize(dir + nm) === size) return nm;
	}
	return stem + "_" + Date.now() + ext;
}
function copyFile(src, dst) {
	let a, b;
	try { a = new File(src, "read"); } catch (e) { return false; }
	if (!a || !a.isopen) return false;
	try { b = new File(dst, "write", "WAVE"); } catch (e) { b = null; }
	if (!b || !b.isopen) { a.close(); post("gp_smp: cannot write " + dst + "\n"); return false; }
	const n = a.eof, CH = 65536;
	b.position = 0;
	for (let i = 0; i < n; i += CH) {
		const x = a.readbytes(Math.min(CH, n - i));
		if (!x || !x.length) break;
		b.writebytes(Array.from(x));
	}
	b.eof = b.position;
	a.close();
	b.close();
	return true;
}
// mette il campione in dir e ne restituisce il nome ("" se non ci riesce)
function keepSample(dir) {
	const p = S.srcPath;
	if (p && !S.dirty && AUDIO.test(p)) {
		if (slash(p).startsWith(slash(dir)) && fsize(p) >= 0) return p.slice(dir.length);   // già nella cartella
		const size = fsize(p);
		if (size >= 0) {
			const nm = freeName(dir, base(p), size);
			if ((listDir(dir).has(nm.toLowerCase()) && fsize(dir + nm) === size) || copyFile(p, dir + nm)) { S.srcPath = dir + nm; return nm; }
		}
	}
	// buffer senza file di origine: lo si scrive
	const d = new Date(), z = v => (v < 10 ? "0" : "") + v;
	const when = d.getFullYear() + z(d.getMonth() + 1) + z(d.getDate()) + "_" + z(d.getHours()) + z(d.getMinutes()) + z(d.getSeconds());
	const stem = S.kitStarts ? "kit_" + S.kitDir : S.fileName === "recording" ? "rec_" + when
		: (S.fileName || "sample").replace(AUDIO, "");
	const nm = freeName(dir, stem.replace(/[\\/:*?"<>|]/g, "_") + ".wav", -1);
	if (writeWav(dir + nm)) { S.srcPath = dir + nm; S.dirty = false; return nm; }
	outlet(1, "writewave", dir + nm);   // riserva: scrittura di buffer~
	return nm;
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

function loadstate(dir, legacy) {
	const j = STATE.get("json");
	if (!j) return;
	const s = JSON.parse(String(j));
	if (Array.isArray(s.knobs) && s.knobs.length === 20)
		knobs.forEach((a, m) => a.forEach((_, i) => { a[i] = clamp(+s.knobs[m * 4 + i] || 0, 0, 1); }));
	S.kitStarts = Array.isArray(s.kit) && s.kit.length > 1 ? s.kit.map(Number) : null;
	const path = s.file ? String(dir) + s.file : String(legacy || "");
	if (!path) return;
	S.fileName = S.fixedName = String(s.name || base(path));
	S.srcPath = path;
	S.dirty = false;
	if (readWav(path)) return;
	outlet(1, "replace", path);   // riserva (aiff, flac, mp3...): a lettura completata postload()
}

// legge con File un .wav (PCM 16/24/32 bit o float 32 bit, anche con chunk in più) e lo mette nel buffer:
// buffer~ replace non sa leggere da un percorso di rete. Altri formati: false, e si usa buffer~ replace.
function readWav(path) {
	let f;
	try { f = new File(path, "read"); } catch (e) { f = null; }
	if (!f || !f.isopen) return false;
	const rd = k => { const x = f.readbytes(k); return x && x.length === k ? new DataView(Uint8Array.from(x).buffer) : null; };
	const tag = (v, o) => String.fromCharCode(v.getUint8(o), v.getUint8(o + 1), v.getUint8(o + 2), v.getUint8(o + 3));
	const fail = () => { f.close(); return false; };
	const end = f.eof;
	const r = rd(12);
	if (!r || tag(r, 0) !== "RIFF" || tag(r, 8) !== "WAVE") return fail();
	let fmt = 0, ch = 0, sr = 0, bits = 0, size = -1;
	while (f.position + 8 <= end) {
		const c = rd(8);
		if (!c) break;
		const id = tag(c, 0), len = c.getUint32(4, true);
		if (id === "data") { size = len; break; }
		if (id === "fmt " && len >= 16) {
			const v = rd(len);
			if (!v) return fail();
			fmt = v.getUint16(0, true); ch = v.getUint16(2, true); sr = v.getUint32(4, true); bits = v.getUint16(14, true);
			if (fmt === 0xFFFE && len >= 26) fmt = v.getUint16(24, true);   // WAVE_FORMAT_EXTENSIBLE
			if (len & 1) f.position = f.position + 1;
		} else f.position = f.position + len + (len & 1);
	}
	if (ch < 1 || size < 0 || !((fmt === 3 && bits === 32) || (fmt === 1 && (bits === 16 || bits === 24 || bits === 32))))
		return fail();
	const bps = bits / 8, fr = ch * bps;
	const n = Math.floor(Math.min(size, end - f.position) / fr);
	const get = fmt === 3 ? (v, o) => v.getFloat32(o, true)
		: bits === 16 ? (v, o) => v.getInt16(o, true) / 32768
		: bits === 24 ? (v, o) => (v.getUint8(o) | (v.getUint8(o + 1) << 8) | (v.getInt8(o + 2) << 16)) / 8388608
		: (v, o) => v.getInt32(o, true) / 2147483648;
	const m = new Buffer(BUF);
	m.send("sizeinsamps", n, ch);
	m.send("sr", sr);
	const CH = 8192;
	for (let i = 0; i < n; i += CH) {
		const k = Math.min(CH, n - i);
		const v = rd(k * fr);
		if (!v) break;
		for (let c = 0; c < ch; c++) {
			const x = new Array(k);
			for (let j = 0; j < k; j++) x[j] = get(v, j * fr + c * bps);
			m.poke(c + 1, i, x);
		}
	}
	f.close();
	postload();
	return true;
}

// New (gp_preset.js): manopole di tutte le modalità ai valori iniziali e il campione di partenza
function newstate() {
	knobs.forEach((a, m) => DEF[m].forEach((v, i) => { a[i] = v; }));
	if (S.initFile) replace(S.initFile);
	sendPanel();
	apply();
}

function init() {
	gen("smp", BUF);
	gen("mode", S.mode);
	view("buf", BUF);
	sendPanel();
	apply();
}

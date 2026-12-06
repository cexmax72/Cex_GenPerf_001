// gp_smp.js - Cex_GenPerf_001
// Controllo del sampler gp.smp~ (oggetto [v8] dentro l'abstraction). Traduce i messaggi
// del sequencer e del pannello nei parametri del motore gen~ (code/gp_smp.genexpr),
// carica file e kit, calcola le fette e gestisce la registrazione.
//
// Argomento: numero di traccia (buffer~ <t>_gpsmp, buffer~ temporaneo <t>_gptmp)
//
// Inlet 0:
//   note <n> | gate <vel> <ms> | mod <0..1>        dal sequencer
//   steptime <ms>                                  durata di un 1/16
//   mode <0..5>                                    one-shot, slice, kit, granulare, loop, wavetable
//   ui <A|B|C|D> <0..1>                            le quattro manopole (significato secondo la modalità)
//   tune <semitoni> | modamt <0..1> | rev <0/1> | freeze <0/1>
//   nslices <0..3> (4/8/16/32) | cut <0/1> (uguali/transienti)
//   rec <0/1> | recsrc <0/1> (ingresso/mix) | recbars <0..2> (1/2/4 battute)
//   replace [percorso] | kit [cartella] | drop <percorso> | droptype <tipo>
//   fname <nome> (da info~) | pos <0..1> | recst <0/1> (dal motore) | init
// Inlet 1: bang a lettura completata del buffer~ temporaneo (caricamento del kit)
// Inlet 2: bang a lettura completata del buffer~ principale
// Outlet 0: parametri del gen~   1: buffer~ principale   2: buffer~ temporaneo
// Outlet 3: verso il pannello (label, knob, recbtn, setmode, view ...)
// Outlet 4: selector~ della sorgente da registrare   5: opendialog fold

autowatch = 1;
inlets = 3;
outlets = 6;

const TRACK = jsarguments.length > 1 ? jsarguments[1] : 7;
const BUF = TRACK + "_gpsmp", TMP = TRACK + "_gptmp";
const MODES = ["one-shot", "slice", "kit", "granular", "loop", "wavetable"];
const LABELS = [
	["Start", "Length", "Attack", "Release"],
	["Shift", "Length", "Attack", "Release"],
	["Shift", "Length", "Attack", "Release"],
	["Position", "Grain", "Density", "Spray"],
	["Bars", "Grain", "Density", "Spray"],
	["Position", "Window", "Attack", "Release"]
];
const KEYS = ["A", "B", "C", "D"];
const DEF = [[0, 1, 0.05, 0.3], [0, 1, 0.05, 0.3], [0, 1, 0.05, 0.3], [0.3, 0.3, 0.45, 0.1], [0.4, 0.3, 0.55, 0], [0.2, 0.5, 0.1, 0.4]];
const knobs = DEF.map(a => a.slice());
const NSL = [4, 8, 16, 32], BARS = [1, 2, 4], LOOPBARS = [0.25, 0.5, 1, 2, 4, 8];

const S = {
	mode: 0, tune: 0, modamt: 0.5, rev: 0, freeze: 0,
	note: 60, mod: 0, vel: 1, dur: 100, stepms: 125,
	nsl: 16, cut: 0, recbars: 1, recording: false, trigc: 0, recc: 0,
	sliceStarts: [0, 1], kitStarts: null, fileName: "", dropType: "",
	frames: 1, durms: 1, marksKey: "",
	lastPos: -2, lastRecSt: 0, kitQ: [], kitData: [], kitDir: ""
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
	if (S.mode >= 3) apply();       // granulare, loop e wavetable seguono la mod in continuo
}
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
	const [A, B, C, D] = knobs[S.mode];
	const atk = 1 + C * C * 500, rel = 5 + D * D * 2000;
	const m = S.mod * S.modamt;
	const n60 = Math.round(S.note) - 60;
	const dur = Math.max(1, S.durms), frames = Math.max(1, S.frames);
	gen("vel", S.vel);
	gen("dur", S.dur);
	gen("rev", S.rev);
	switch (S.mode) {
		case 0: {   // one-shot: nota = altezza, mod = punto di partenza
			const st = clamp(A + m * 0.5, 0, 0.99);
			const en = st + (1 - st) * Math.max(0.01, B);
			gen("rs", st);
			gen("re", en);
			gen("ratio", ratioOf(S.note - 60 + S.tune));
			gen("atk", atk); gen("rel", rel);
			marks("", st, en, "start", st, -1, "end", en, -1);
			break;
		}
		case 1: case 2: {   // slice / kit: nota = quale fetta, mod = altezza
			const r = regions(), n = r.length - 1;
			const shift = Math.round(A * (n - 1));
			const idx = (((n60 + shift) % n) + n) % n;
			const en = r[idx] + (r[idx + 1] - r[idx]) * Math.max(0.05, B);
			gen("rs", r[idx]);
			gen("re", en);
			gen("ratio", ratioOf(S.tune + m * 12));
			gen("atk", atk); gen("rel", rel);
			marks((S.mode === 2 ? "sample " : "slice ") + (idx + 1), r[idx], en, "shift", r[shift], -1);
			break;
		}
		case 3: {  // granulare: nota = altezza dei grani, mod = posizione
			const gp = clamp(A + m * 0.5, 0, 1), gs = 10 + B * B * 490;
			const sw = D * 500 / dur;              // spray: fino a +/- 0.5 s
			gen("gpos", gp);
			gen("gsize", gs);
			gen("gdens", 1 + C * C * 99);
			gen("spray", D);
			gen("ratio", ratioOf(S.note - 60 + S.tune));
			gen("atk", 20); gen("rel", 400);
			marks("spray", gp - sw, gp + sw, "grain", gp, gp + gs / dur, "pos", gp, -1);
			break;
		}
		case 4: {  // loop a tempo: nota = punto di partenza a 1/16, mod = spray
			const bars = LOOPBARS[Math.round(A * (LOOPBARS.length - 1))];
			const lo = (((n60 % 16) + 16) % 16) / 16, gs = 20 + B * B * 230;
			const sp = clamp(D * 0.2 + m * 0.3, 0, 1), sw = sp * 500 / dur;
			gen("rs", 0); gen("re", 1);
			gen("loopms", bars * 16 * S.stepms);
			gen("loff", lo);
			gen("gsize", gs);
			gen("gdens", 5 + C * C * 95);
			gen("spray", sp);
			gen("ratio", ratioOf(S.tune));
			gen("atk", 5); gen("rel", 40);
			marks("loop " + barsLabel(bars), 0, 1, "spray", lo - sw, lo + sw, "grain", lo, lo + gs / dur, "start", lo, -1);
			break;
		}
		case 5: {  // wavetable: nota = altezza, mod = posizione nella tavola
			const gp = clamp(A + m * 0.5, 0, 1), wl = Math.round(64 * Math.pow(2, B * 6));
			const wn = Math.min(1, wl / frames), ws = gp * (1 - wn);
			gen("gpos", gp);
			gen("wlen", wl);
			gen("wfreq", 440 * Math.pow(2, (S.note + S.tune - 69) / 12));
			gen("atk", atk); gen("rel", rel);
			marks("window " + wl, ws, ws + wn, "pos", ws, -1);
			break;
		}
	}
}
function barsLabel(b) { return b < 1 ? "1/" + Math.round(1 / b) + " bar" : b + (b === 1 ? " bar" : " bars"); }

// ---------- dal pannello ----------
function sendPanel() {
	LABELS[S.mode].forEach((l, i) => outlet(3, "label", KEYS[i], l));
	knobs[S.mode].forEach((v, i) => outlet(3, "knob", KEYS[i], v));
	view("mode", MODES[S.mode]);
	sendSlicesView();
}

function sendSlicesView() {
	if (S.mode === 1 || S.mode === 2) view("slices", ...regions());
	else view("slices");
}

function mode(m) {
	S.mode = clamp(Math.round(m), 0, 5);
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
function modamt(v) { S.modamt = v; apply(); }
function rev(v) { S.rev = v ? 1 : 0; apply(); }
function freeze(v) {
	S.freeze = v ? 1 : 0;
	gen("freeze", S.freeze);
	view("freeze", S.freeze);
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
	if (path === undefined) { outlet(1, "replace"); return; }   // finestra di scelta del file
	S.fileName = base(path);
	outlet(1, "replace", path);
}
function fname(n) { S.fileName = base(n); }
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

function init() {
	gen("smp", BUF);
	gen("mode", S.mode);
	view("buf", BUF);
	sendPanel();
	apply();
}

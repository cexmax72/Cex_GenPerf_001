// gp_roto.js - Cex_GenPerf_001
// Controller Melbourne Instruments Roto-Control (oggetto [v8]) in MIDI mode, con CC a 7 bit.
// Setup da creare in ROTO-SETUP (vedi README; valori di partenza, cambiabili dalla patch):
//   manopole 1-8 = CC 70..77, pulsanti 1-8 = CC 80..87, canale 16.
//
// Le 8 manopole seguono la traccia selezionata, su quattro pagine (scelte dalla patch):
//   0 rhythm   steps, hits, rotate, prob, div, gate, octave, range
//   1 sound 1  manopole 1-8 del motore della traccia nel pannello Sound (sampler: A B C D Tune)
//   2 sound 2  manopole 9-14 del motore, poi loop e lock
//   3 mod      amount degli slot 1-5 della matrice, sorgente, rate, volume della traccia
// Gli 8 pulsanti selezionano le tracce 1-8; il LED acceso segna la traccia selezionata.
//
// Lo script legge e imposta i controlli della patch per nome (varname): la manopola girata imposta il
// controllo (che manda il valore al motore come un clic del mouse); ogni 40 ms rilegge i controlli della
// pagina e rimanda il CC quando cambiano, così le manopole motorizzate seguono mouse, Launchpad e selezione.
//
// Inlet 0: messaggi dell'outlet 1 di gp_engine.js (usa solo "sel <t>"), più
//          page <0..3>, channel <1..16>, knobcc <n>, btncc <n>, refresh, release
// Inlet 1: byte MIDI grezzi da [midiin]
// Outlet 0: byte MIDI (liste) verso [midiout]
// Outlet 1: messaggi verso gp_engine.js (sel <t>)

autowatch = 1;
inlets = 2;
outlets = 2;

const NK = 8;
const KIND = ["synth", "synth", "synth", "kick", "snare", "hat", "smp", "smp"];
const ECHO_MS = 300;        // dopo un movimento della manopola non le rimandiamo il valore (niente lotta col motore)

let selT = 1, page = 0, chan = 16, knobcc = 70, btncc = 80;
let sentK = new Array(NK).fill(-1), touched = new Array(NK).fill(0);
let sentB = new Array(NK).fill(-1);
let running = false;
const PATCHER = this.patcher;

// nomi dei controlli della patch sulle 8 manopole, per la pagina e la traccia correnti (null = libera)
function knobNames() {
	const t = selT, k = KIND[t - 1];
	let names;
	if (page === 0) names = ["len", "hits", "rot", "prob", "div", "gate", "oct", "range"];
	else if (page === 1 || page === 2) {
		// manopole del pannello Sound: snd<t>_<motore>_<k> (gp_sound.js), sampler: s<t>_A..D, s<t>_tune
		let snd;
		if (k === "smp") snd = ["A", "B", "C", "D", "tune"].map(p => "s" + t + "_" + p);
		else {
			const m = ctl("snd" + t + "_engine");
			const e = m ? Math.round(value(m)) || 0 : 0;
			snd = [];
			for (let j = 1; j <= 14; j++) snd.push("snd" + t + "_" + e + "_" + j);
		}
		if (page === 1) names = snd.slice(0, 8);
		else names = snd.slice(8, 14).concat([null, null, null, null, null, null]).slice(0, 6).concat(["loop", "lock"]);
	} else names = ["m1a", "m2a", "m3a", "m4a", "m5a", "mod", "ratei", "vol" + t];
	while (names.length < NK) names.push(null);
	return names;
}

// ---- lettura e scrittura dei controlli (live.dial, live.numbox, live.tab, live.menu, live.gain~) ----
const infoCache = {};
function ctl(name) {
	if (!name) return null;
	return PATCHER.getnamed(name) || null;
}
function attr(o, a) {
	try { return o.getattr(a); } catch (e) { return null; }
}
function info(name, o) {
	if (infoCache[name]) return infoCache[name];
	const r = attr(o, "_parameter_range");
	const type = +attr(o, "_parameter_type") || 0;           // 0 float, 1 int, 2 enum
	let lo = 0, hi = 1;
	if (type === 2) { lo = 0; hi = Math.max(1, (Array.isArray(r) ? r.length : 2) - 1); }
	else if (Array.isArray(r) && r.length >= 2) { lo = +r[0]; hi = +r[1]; }
	const ex = +attr(o, "_parameter_exponent") || 1;
	const it = { lo, hi, ex, int: type !== 0 };
	infoCache[name] = it;
	return it;
}
function toNorm(it, v) {
	const n = Math.max(0, Math.min(1, (v - it.lo) / (it.hi - it.lo || 1)));
	return it.ex !== 1 ? Math.pow(n, 1 / it.ex) : n;
}
function fromNorm(it, n) {
	const v = it.lo + (it.hi - it.lo) * (it.ex !== 1 ? Math.pow(n, it.ex) : n);
	return it.int ? Math.round(v) : v;
}
function value(o) {
	const v = o.getvalueof();
	return +(Array.isArray(v) ? v[0] : v);
}

// ---- MIDI ----
function cc(num, val) { outlet(0, 0xB0 | (chan - 1), num & 127, val & 127); }

let mb = [];
function msg_int(b) {
	if (inlet !== 1) return;
	if (b >= 0xF8) return;                         // clock e altri realtime: non toccano lo stato
	if (b >= 0x80) { mb = [b]; return; }            // byte di stato
	if (!mb.length) return;
	mb.push(b);
	if (mb.length === 3) {
		const [st, n, v] = mb;
		mb = [st];                                   // running status: tiene lo stato
		if ((st & 0xF0) === 0xB0 && (st & 15) === chan - 1) onCC(n, v);
	}
}
function list() {
	if (inlet !== 1) return;
	const a = arrayfromargs(arguments);
	if (a.length === 3 && (a[0] & 0xF0) === 0xB0 && (a[0] & 15) === chan - 1) onCC(a[1], a[2]);
}

function onCC(n, v) {
	const k = n - knobcc, b = n - btncc;
	if (k >= 0 && k < NK) {
		const name = knobNames()[k], o = ctl(name);
		if (!o) return;
		touched[k] = Date.now();
		sentK[k] = v;
		o.setvalueof(fromNorm(info(name, o), v / 127));
	} else if (b >= 0 && b < NK && v > 0) {
		outlet(1, "sel", b + 1);
	}
}

// ---- feedback verso le manopole e i LED dei pulsanti ----
function tick() {
	const names = knobNames(), now = Date.now();
	for (let k = 0; k < NK; k++) {
		const o = ctl(names[k]);
		const c = o ? Math.round(toNorm(info(names[k], o), value(o)) * 127) : 0;
		if (c !== sentK[k] && now - touched[k] > ECHO_MS) { sentK[k] = c; cc(knobcc + k, c); }
	}
	for (let b = 0; b < NK; b++) {
		const c = b + 1 === selT ? 127 : 0;
		if (c !== sentB[b]) { sentB[b] = c; cc(btncc + b, c); }
	}
}
const task = new Task(tick, this);
task.interval = 40;
function start() { if (!running) { running = true; task.repeat(); } }
start();

function refresh() { sentK.fill(-1); sentB.fill(-1); }
function sel(t) { t = Math.round(t); if (t >= 1 && t <= 8 && t !== selT) { selT = t; refresh(); } }
function anything() {
	if (inlet !== 0) return;
	const a = arrayfromargs(arguments);
	if (messagename === "page") { page = Math.max(0, Math.min(3, Math.round(a[0]))); refresh(); }
	else if (messagename === "channel") { chan = Math.max(1, Math.min(16, Math.round(a[0]))); refresh(); }
	else if (messagename === "knobcc") { knobcc = Math.max(0, Math.min(120, Math.round(a[0]))); refresh(); }
	else if (messagename === "btncc") { btncc = Math.max(0, Math.min(120, Math.round(a[0]))); refresh(); }
	// gli altri messaggi del motore (play, d ..., g ...) non servono
}
function release() {
	for (let b = 0; b < NK; b++) cc(btncc + b, 0);
	sentB.fill(0);
	task.cancel(); running = false;
}
function notifydeleted() { task.cancel(); }

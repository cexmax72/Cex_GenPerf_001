// gp_roto.js - Cex_GenPerf_001
// Controller Melbourne Instruments Roto-Control (oggetto [v8]) in MIDI mode, con CC a 7 bit.
// Setup da importare in ROTO-SETUP: data/roto_setup.json (generato da other/genera_roto_setup.js).
//   4 banchi di controlli (1-8, 9-16, 17-24, 25-32, scelti con le frecce < > del Roto-Control) = 4 pagine;
//   in ogni banco manopole 1-8 = CC 70..77, pulsanti 1-8 = CC 80..87; canale 16 per il banco 1, 15 per il 2,
//   14 per il 3, 13 per il 4 (canale, CC delle manopole e dei pulsanti cambiabili dalla patch).
//
// Le 8 manopole seguono la traccia selezionata, su quattro pagine:
//   0 rhythm   steps, hits, rotate, prob, div, gate, octave, range
//              (traccia in phasing: source, every, slip, prob, offset, gate, octave, -)
//   1 sound 1  manopole 1-8 del motore della traccia nel pannello Sound (sampler: A B C D Tune)
//   2 sound 2  manopole 9-14 del motore, poi loop e lock (synth 1-3 polifonici: chord al posto di lock)
//   3 mod      amount degli slot 1-5 della matrice, sorgente, rate, volume della traccia
// La pagina la sceglie il Roto-Control: lo script la riconosce dal canale del primo CC che arriva dal banco
// e la mostra nella riga Roto-Control della patch. Manda i valori di tutte e 4 le pagine, ognuna sul suo
// canale, così le manopole sono già al posto giusto quando cambi banco con le frecce.
// Gli 8 pulsanti selezionano le tracce 1-8 in ogni banco; il LED acceso segna la traccia selezionata.
//
// Lo script legge e imposta i controlli della patch per nome (varname): la manopola girata imposta il
// controllo (che manda il valore al motore come un clic del mouse); ogni 40 ms rilegge i controlli delle
// pagine e rimanda il CC quando cambiano, così le manopole motorizzate seguono mouse, Launchpad e selezione.
//
// Inlet 0: messaggi dell'outlet 1 di gp_engine.js (usa "sel <t>" e "<t> phase set <0/1>"), più
//          page <0..3>, channel <1..16>, knobcc <n>, btncc <n>, refresh, release
// Inlet 1: byte MIDI grezzi da [midiin]
// Outlet 0: byte MIDI (liste) verso [midiout]
// Outlet 1: messaggi verso gp_engine.js (sel <t>)
// Outlet 2: set <testo> verso il commento della riga Roto-Control: i nomi veri delle 8 manopole della pagina
//           corrente (il display del Roto-Control in modo MIDI mostra solo i nomi fissi del setup, es. Snd 1)

autowatch = 1;
inlets = 2;
outlets = 3;

const NK = 8, NP = 4;
const KIND = ["synth", "synth", "synth", "kick", "snare", "hat", "smp", "smp"];
const POLY = [1, 1, 1, 0, 0, 0, 0, 0];   // tracce polifoniche (come in gp_engine.js): chord al posto di lock
const ECHO_MS = 300;        // dopo un movimento della manopola non le rimandiamo il valore (niente lotta col motore)

const phase = new Array(9).fill(0);   // tracce in phasing
let selT = 1, page = 0, chan = 16, knobcc = 70, btncc = 80;
const grid = () => Array.from({ length: NP }, () => new Array(NK).fill(-1));
let sentK = grid(), touched = grid();
let sentB = grid();
let running = false;
const PATCHER = this.patcher;

// canale MIDI (1..16) del banco p: 16, 15, 14, 13 con il canale di partenza 16
function pageChan(p) { return ((chan - 1 - p + 16) % 16) + 1; }
// pagina del canale (indice 0..15) o -1 se non è uno dei 4 banchi
function chanPage(c) {
	const p = (chan - 1 - c + 16) % 16;
	return p < NP ? p : -1;
}

// nomi dei controlli della patch sulle 8 manopole, per la pagina pg e la traccia correnti (null = libera)
function knobNames(pg) {
	const t = selT, k = KIND[t - 1];
	let names;
	if (pg === 0 && phase[t]) names = ["src", "every", "slip", "prob", "offs", "gate", "oct", null];
	else if (pg === 0) names = ["len", "hits", "rot", "prob", "div", "gate", "oct", "range"];
	else if (pg === 1 || pg === 2) {
		// manopole del pannello Sound: snd<t>_<motore>_<k> (gp_sound.js), sampler: s<t>_A..D, s<t>_tune
		let snd;
		if (k === "smp") snd = ["A", "B", "C", "D", "tune"].map(p => "s" + t + "_" + p);
		else {
			const m = ctl("snd" + t + "_engine");
			const e = m ? Math.round(value(m)) || 0 : 0;
			snd = [];
			for (let j = 1; j <= 14; j++) snd.push("snd" + t + "_" + e + "_" + j);
		}
		if (pg === 1) names = snd.slice(0, 8);
		else names = snd.slice(8, 14).concat([null, null, null, null, null, null]).slice(0, 6)
			.concat(phase[t] ? [null, null] : ["loop", POLY[t - 1] ? "chord" : "lock"]);   // una copia prende le note dall'originale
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
function cc(p, num, val) { outlet(0, 0xB0 | (pageChan(p) - 1), num & 127, val & 127); }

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
		if ((st & 0xF0) === 0xB0) onCC(st & 15, n, v);
	}
}
function list() {
	const a = arrayfromargs(arguments);
	if (inlet === 0 && a[1] === "phase" && a[2] === "set") { phase[a[0]] = a[3] ? 1 : 0; return; }
	if (inlet !== 1) return;
	if (a.length === 3 && (a[0] & 0xF0) === 0xB0) onCC(a[0] & 15, a[1], a[2]);
}

// pagina scelta dal Roto-Control (banco con le frecce): la mostra nella riga Roto-Control della patch
function setPage(p) {
	if (p === page) return;
	page = p;
	const tab = ctl("rotopage");
	if (tab) tab.setvalueof(p);   // il live.tab rimanda "page p", che non cambia più nulla
}

function onCC(c, n, v) {
	const p = chanPage(c);
	if (p < 0) return;
	const k = n - knobcc, b = n - btncc;
	if (k >= 0 && k < NK) {
		setPage(p);
		const name = knobNames(p)[k], o = ctl(name);
		if (!o) return;
		touched[p][k] = Date.now();
		sentK[p][k] = v;
		o.setvalueof(fromNorm(info(name, o), v / 127));
	} else if (b >= 0 && b < NK && v > 0) {
		setPage(p);
		outlet(1, "sel", b + 1);
	}
}

// ---- feedback verso le manopole e i LED dei pulsanti, per tutti e 4 i banchi ----
function tick() {
	const now = Date.now();
	for (let p = 0; p < NP; p++) {
		const names = knobNames(p);
		for (let k = 0; k < NK; k++) {
			const o = ctl(names[k]);
			const c = o ? Math.round(toNorm(info(names[k], o), value(o)) * 127) : 0;
			if (c !== sentK[p][k] && now - touched[p][k] > ECHO_MS) { sentK[p][k] = c; cc(p, knobcc + k, c); }
		}
		for (let b = 0; b < NK; b++) {
			const c = b + 1 === selT ? 127 : 0;
			if (c !== sentB[p][b]) { sentB[p][b] = c; cc(p, btncc + b, c); }
		}
	}
}
// nomi delle 8 manopole della pagina corrente per la traccia selezionata (shortname del controllo)
let lastLabels = "";
const ALIAS = { mod: "Source", ratei: "Rate", loop: "Loop", lock: "Lock", chord: "Chord" };   // controlli senza un nome leggibile
function labels() {
	const names = knobNames(page);
	const s = names.map((nm, k) => {
		const o = ctl(nm);
		let l = o ? attr(o, "_parameter_shortname") : null;
		l = Array.isArray(l) ? l.join(" ") : l;
		return (k + 1) + " " + (o ? ALIAS[nm] || String(l || nm) : "-");
	}).join("  ·  ");
	if (s !== lastLabels) { lastLabels = s; outlet(2, "set", s); }
}
const task = new Task(() => { tick(); labels(); }, this);
task.interval = 40;
function start() { if (!running) { running = true; task.repeat(); } }
start();

function refresh() { sentK = grid(); sentB = grid(); }
function sel(t) { t = Math.round(t); if (t >= 1 && t <= 8 && t !== selT) { selT = t; refresh(); } }
function anything() {
	if (inlet !== 0) return;
	const a = arrayfromargs(arguments);
	if (messagename === "page") page = Math.max(0, Math.min(NP - 1, Math.round(a[0])));
	else if (messagename === "channel") { release(); chan = Math.max(1, Math.min(16, Math.round(a[0]))); refresh(); start(); }
	else if (messagename === "knobcc") { knobcc = Math.max(0, Math.min(120, Math.round(a[0]))); refresh(); }
	else if (messagename === "btncc") { btncc = Math.max(0, Math.min(120, Math.round(a[0]))); refresh(); }
	// gli altri messaggi del motore (play, d ..., g ...) non servono
}
function release() {
	for (let p = 0; p < NP; p++) for (let b = 0; b < NK; b++) cc(p, btncc + b, 0);
	sentB = grid();
	task.cancel(); running = false;
}
function notifydeleted() { task.cancel(); }

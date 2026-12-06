// gp_engine.js - Cex_GenPerf_001
// Sequencer generativo a 8 tracce per l'oggetto [v8] di Max 9.
// Ogni traccia produce tre "segnali": nota (CV pitch), gate e mod (terzo CV).
//
// Ingresso (inlet 0):
//   bang                 un passo di clock (1/16)
//   steptime <ms>        durata in ms di un 1/16 (serve per la lunghezza dei gate)
//   p <t> <param> <v>    imposta un parametro della traccia t (1..8)
//   g root <0..11>       tonica globale
//   g scale <0..8>       scala globale (vedi SCALES)
//   rnd <t>              rimescola ritmo e registro della traccia t
//   sel <t>              seleziona la traccia mostrata nel pannello di dettaglio
//   ps <param> <v>       imposta un parametro della traccia selezionata
//                        (ratei <0..11> = rate della mod come indice di RATES: 1/16 ... 4/1)
//   reset                riporta tutte le tracce al passo 0
//   dump                 rimanda all'interfaccia tutti i valori correnti
//
// Uscite:
//   outlet 0  <t> note <0..127>
//             <t> gate <vel 0..1> <durata ms>
//             <t> mod <0..1>
//   outlet 1  (interfaccia)
//             <t> <param> set <v>        valori di ogni traccia (panoramica)
//             d <param> set <v>          valori della traccia selezionata (pannello di dettaglio)
//             sel <t>                    traccia selezionata
//             g <param> set <v>          root / scala
//             play <pos1..pos8> <hit1..hit8>   passo corrente e colpi, a ogni bang

autowatch = 1;
inlets = 1;
outlets = 2;

const NT = 8;

const SCALES = [
	[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], // 0 cromatica
	[0, 2, 4, 5, 7, 9, 11],                 // 1 maggiore
	[0, 2, 3, 5, 7, 8, 10],                 // 2 minore naturale
	[0, 2, 3, 5, 7, 9, 10],                 // 3 dorica
	[0, 1, 3, 5, 7, 8, 10],                 // 4 frigia
	[0, 2, 4, 7, 9],                        // 5 pentatonica maggiore
	[0, 3, 5, 7, 10],                       // 6 pentatonica minore
	[0, 2, 3, 5, 7, 8, 11],                 // 7 minore armonica
	[0, 2, 4, 6, 8, 10]                     // 8 esatonale
];

// nome: [min, max]
const LIMITS = {
	len:   [1, 32],   // passi del pattern (polimetria: lunghezze diverse per traccia)
	hits:  [0, 32],   // colpi euclidei nel pattern
	rot:   [0, 31],   // rotazione del pattern
	prob:  [0, 100],  // probabilità % che un colpo suoni
	div:   [1, 16],   // divisione del clock (1 = ogni 1/16, 2 = ogni 1/8, ...)
	gate:  [1, 100],  // lunghezza del gate in % del passo
	loop:  [2, 16],   // lunghezza del registro Turing (bit)
	lock:  [0, 100],  // 100 = melodia bloccata in loop, 0 = casuale
	oct:   [0, 9],    // ottava base (nota = 12 * oct + ...)
	range: [0, 24],   // ampiezza melodica in gradi di scala (0 = nota fissa)
	mod:   [0, 4],    // sorgente mod: 0 S&H, 1 random lento, 2 LFO, 3 rampa, 4 inviluppo
	rate:  [1, 64],   // velocità della sorgente mod (in passi)
	mute:  [0, 1],
	solo:  [0, 1]    // se almeno una traccia è in solo, suonano solo le tracce in solo
};
const PARAMS = Object.keys(LIMITS);

// rate della mod a tempo: valori in passi da 1/16 e nomi musicali (1/1 = una battuta)
const RATES = [1, 2, 3, 4, 6, 8, 12, 16, 24, 32, 48, 64];
function rateIndex(v) {
	let best = 0;
	RATES.forEach((r, i) => { if (Math.abs(r - v) < Math.abs(RATES[best] - v)) best = i; });
	return best;
}

// Assegnazione di default: 1-3 synth, 4-6 drum sintetizzate, 7-8 drum sampler
const DEFAULTS = [
	{ len: 16, hits: 5,  rot: 0, prob: 100, div: 1, gate: 60, loop: 8,  lock: 90,  oct: 3, range: 7,  mod: 2, rate: 32, mute: 0, solo: 0 }, // 1 synth basso
	{ len: 13, hits: 5,  rot: 2, prob: 90,  div: 2, gate: 80, loop: 12, lock: 70,  oct: 5, range: 12, mod: 1, rate: 16, mute: 0, solo: 0 }, // 2 synth lead
	{ len: 12, hits: 7,  rot: 0, prob: 70,  div: 1, gate: 25, loop: 16, lock: 50,  oct: 4, range: 10, mod: 0, rate: 8,  mute: 0, solo: 0 }, // 3 synth arpeggio
	{ len: 16, hits: 4,  rot: 0, prob: 100, div: 1, gate: 50, loop: 8,  lock: 100, oct: 3, range: 0,  mod: 0, rate: 8,  mute: 0, solo: 0 }, // 4 kick
	{ len: 16, hits: 2,  rot: 4, prob: 100, div: 1, gate: 50, loop: 8,  lock: 100, oct: 5, range: 0,  mod: 2, rate: 64, mute: 0, solo: 0 }, // 5 snare
	{ len: 16, hits: 11, rot: 0, prob: 85,  div: 1, gate: 30, loop: 8,  lock: 80,  oct: 8, range: 6,  mod: 0, rate: 4,  mute: 0, solo: 0 }, // 6 hihat
	{ len: 12, hits: 5,  rot: 1, prob: 60,  div: 1, gate: 100, loop: 8, lock: 60,  oct: 5, range: 5,  mod: 0, rate: 4,  mute: 0, solo: 0 }, // 7 sampler A
	{ len: 7,  hits: 3,  rot: 0, prob: 80,  div: 2, gate: 100, loop: 8, lock: 90,  oct: 5, range: 3,  mod: 3, rate: 16, mute: 0, solo: 0 }  // 8 sampler B
];

const glob = { root: 0, scale: 2 };
let stepms = 125;   // 120 BPM
let tick = 0;
let tracks = [];

function clamp(v, lo, hi) { return Math.max(lo, Math.min(hi, v)); }

function newTrack(i) {
	return {
		p: Object.assign({}, DEFAULTS[i]),
		step: 0,                                   // passi eseguiti da questa traccia
		reg: Math.floor(Math.random() * 65536),    // registro Turing
		modv: 0,
		lastmod: -1
	};
}

function init() {
	tracks = [];
	for (let i = 0; i < NT; i++) tracks.push(newTrack(i));
	tick = 0;
}
init();

// Colpo euclideo al passo s: distribuzione di Bresenham, equivalente a Bjorklund a meno di rotazione
function isHit(p, s) {
	const k = Math.min(p.hits, p.len);
	if (k <= 0) return false;
	return (((s + p.rot) * k) % p.len) < k;
}

// Avanza il registro Turing e restituisce un valore 0..1
function turing(tr) {
	const L = tr.p.loop;
	const mask = (1 << L) - 1;
	let bit = (tr.reg >> (L - 1)) & 1;
	if (Math.random() * 100 >= tr.p.lock) bit ^= 1;
	tr.reg = ((tr.reg << 1) | bit) & mask;
	const bits = Math.min(L, 8);
	return (tr.reg & ((1 << bits) - 1)) / ((1 << bits) - 1);
}

function noteFor(tr, v) {
	const p = tr.p;
	if (p.range === 0) return clamp(12 * p.oct, 0, 127);   // nota fissa (drum)
	const sc = SCALES[glob.scale];
	const deg = Math.min(Math.floor(v * (p.range + 1)), p.range);
	const n = glob.root + 12 * p.oct + 12 * Math.floor(deg / sc.length) + sc[deg % sc.length];
	return clamp(n, 0, 127);
}

function updateMod(tr, hit) {
	const p = tr.p;
	switch (p.mod) {
		case 0: // sample & hold sui colpi
			if (hit) tr.modv = Math.random();
			break;
		case 1: // random lento (passeggiata casuale)
			tr.modv = clamp(tr.modv + (Math.random() - 0.5) * (2 / p.rate), 0, 1);
			break;
		case 2: { // LFO triangolare, periodo = rate passi
			const ph = (tr.step % p.rate) / p.rate;
			tr.modv = 1 - Math.abs(2 * ph - 1);
			break;
		}
		case 3: // rampa sul pattern
			tr.modv = (tr.step % p.len) / Math.max(1, p.len - 1);
			break;
		case 4: // inviluppo: 1 sul colpo, poi decade
			tr.modv = hit ? 1 : tr.modv * (1 - 1 / p.rate);
			break;
	}
}

function bang() {
	const anySolo = tracks.some(tr => tr.p.solo);
	const pos = new Array(NT).fill(-1);   // -1 = traccia ferma in questo tick (divisore)
	const hits = new Array(NT).fill(0);
	for (let i = 0; i < NT; i++) {
		const tr = tracks[i];
		const p = tr.p;
		if (tick % p.div !== 0) continue;
		const s = tr.step % p.len;
		pos[i] = s;
		const hit = isHit(p, s) && !p.mute && (!anySolo || p.solo) && Math.random() * 100 < p.prob;
		updateMod(tr, hit);
		if (Math.abs(tr.modv - tr.lastmod) > 0.001) {
			outlet(0, i + 1, "mod", tr.modv);
			tr.lastmod = tr.modv;
		}
		if (hit) {
			const v = turing(tr);
			const vel = (s % 4 === 0) ? 1.0 : 0.7;   // accento sui quarti del pattern
			const dur = Math.max(5, stepms * p.div * p.gate / 100);
			outlet(0, i + 1, "note", noteFor(tr, v));
			outlet(0, i + 1, "gate", vel, dur);
			hits[i] = 1;
		}
		tr.step++;
	}
	tick++;
	outlet(1, "play", ...pos, ...hits);
}

let selected = 1;

function sel(t) {
	if (!tracks[t - 1]) return;
	selected = t;
	outlet(1, "sel", t);
	dumpDetail();
}

function ps(name, v) { p(selected, name, v); }

function steptime(ms) { if (ms > 0) stepms = ms; }

function p(t, name, v) {
	if (name === "ratei") { name = "rate"; v = RATES[Math.max(0, Math.min(RATES.length - 1, Math.round(v)))]; }
	const tr = tracks[t - 1];
	if (!tr || !(name in LIMITS)) { post("gp_engine: unknown parameter " + t + " " + name + "\n"); return; }
	const lim = LIMITS[name];
	tr.p[name] = clamp(Math.round(v), lim[0], lim[1]);
	// l'eco aggiorna la panoramica; il pannello di dettaglio solo se la traccia è selezionata
	outlet(1, t, name, "set", tr.p[name]);
	if (t === selected) {
		outlet(1, "d", name, "set", tr.p[name]);
		if (name === "rate") outlet(1, "d", "ratei", "set", rateIndex(tr.p.rate));
	}
}

function g(name, v) {
	if (name === "root") glob.root = clamp(Math.round(v), 0, 11);
	else if (name === "scale") glob.scale = clamp(Math.round(v), 0, SCALES.length - 1);
}

function rnd(t) {
	const tr = tracks[t - 1];
	if (!tr) return;
	tr.p.hits = 1 + Math.floor(Math.random() * Math.max(1, tr.p.len - 1));
	tr.p.rot = Math.floor(Math.random() * tr.p.len);
	tr.reg = Math.floor(Math.random() * 65536);
	dumpTrack(t - 1);
	if (t === selected) dumpDetail();
}

function reset() {
	tick = 0;
	for (const tr of tracks) tr.step = 0;
}

function dumpTrack(i) {
	for (const name of PARAMS) outlet(1, i + 1, name, "set", tracks[i].p[name]);
}

function dumpDetail() {
	for (const name of PARAMS) outlet(1, "d", name, "set", tracks[selected - 1].p[name]);
	outlet(1, "d", "ratei", "set", rateIndex(tracks[selected - 1].p.rate));
}

function dump() {
	for (let i = 0; i < NT; i++) dumpTrack(i);
	outlet(1, "g", "root", "set", glob.root);
	outlet(1, "g", "scale", "set", glob.scale);
	outlet(1, "sel", selected);
	dumpDetail();
}

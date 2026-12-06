// gp_launchpad.js - Cex_GenPerf_001
// Controller Novation Launchpad Mini MK3 per il sequencer (oggetto [v8]).
// Usa la seconda interfaccia USB del Launchpad ("MIDIIN2/MIDIOUT2 (LPMiniMK3 MIDI)" su Windows)
// in modalità Programmer. Riferimento: Launchpad Mini [MK3] Programmer's Reference Manual.
//
// Layout Programmer: pad 8x8 = note 11..88 (riga 1 in basso), colonna destra = CC 19..89,
// riga in alto = CC 91..98, logo = 99. Pad -> Note On (vel 0 al rilascio), tasti -> CC 127/0.
//
// Viste:
//   Pattern  ogni riga = traccia (1 in alto). 8 pad = 8 passi della pagina corrente
//            (colore pieno = colpo, bianco = playhead). Pad = seleziona la traccia.
//   Edit     traccia selezionata: ogni riga = parametro con 8 valori a barra.
// Colonna destra (entrambe le viste): seleziona la traccia (bianco = selezionata),
//   doppio tocco = apre la vista Edit su quella traccia.
//   Tenendo premuto Mute o Solo, la colonna destra fa mute (rosso) o solo (ambra).
// Riga in alto: Play, Reset, Pattern, Edit, Solo, ◄, ► (pagine in Pattern, traccia in Edit), Mute.
//   Solo + Reset = toglie tutti i solo.
//
// Inlet 0: messaggi dell'outlet 1 di gp_engine.js, più "transport <0/1>" e "init"
// Inlet 1: byte MIDI grezzi da [midiin]
// Outlet 0: byte MIDI (liste) verso [midiout]
// Outlet 1: messaggi verso gp_engine.js (sel, p, reset)
// Outlet 2: "transport <0/1>" verso il toggle Play della patch

autowatch = 1;
inlets = 2;
outlets = 3;

const NT = 8;
const HDR = [0xF0, 0x00, 0x20, 0x29, 0x02, 0x0D];

// colori RGB 0..127, come il pannello: viola synth, corallo drum, verde acqua sampler
const KIND = [0, 0, 0, 1, 1, 1, 2, 2];
const KCOL = [[64, 60, 111], [108, 45, 24], [15, 79, 59]];
const WHITE = [127, 127, 127], OFF = [0, 0, 0], RED = [127, 0, 0], AMBER = [120, 80, 8],
	GREEN = [16, 120, 30], GREY = [22, 22, 22];

// vista Edit: [parametro, 8 valori]
const EDIT_ROWS = [
	["len", [4, 6, 8, 10, 12, 16, 24, 32]],
	["hits", [1, 2, 3, 4, 5, 6, 7, 8]],
	["rot", [0, 1, 2, 3, 4, 5, 6, 7]],
	["prob", [12, 25, 37, 50, 62, 75, 87, 100]],
	["div", [1, 2, 3, 4, 6, 8, 12, 16]],
	["oct", [1, 2, 3, 4, 5, 6, 7, 8]],
	["range", [0, 2, 4, 7, 10, 12, 16, 24]],
	["lock", [0, 15, 30, 45, 60, 75, 90, 100]]
];

const T = [];
for (let i = 0; i < NT; i++) T.push({ len: 16, hits: 0, rot: 0, prob: 100, div: 1, oct: 3, range: 0, lock: 100, mute: 0, solo: 0 });
let selT = 1, view = "pat", page = 0, playing = 0;
let holdMute = false, holdSolo = false;       // modificatori tenuti premuti
let lastTap = { t: 0, time: 0 };              // per il doppio tocco sulla colonna destra
const DOUBLE_TAP_MS = 350;
let pos = new Array(NT).fill(-1), flash = new Array(NT).fill(0);
let shown = {};          // indice LED -> "r,g,b" già inviato
let ready = false;

function isHit(p, s) {   // identica a isHit() in gp_engine.js
	const k = Math.min(p.hits, p.len);
	if (k <= 0) return false;
	return (((s + p.rot) * k) % p.len) < k;
}
function scale(c, f) { return [Math.round(c[0] * f), Math.round(c[1] * f), Math.round(c[2] * f)]; }
function tcol(t, f) { return scale(KCOL[KIND[t - 1]], f === undefined ? 1 : f); }
function padIndex(row, col) { return (8 - row) * 10 + col + 1; }   // row 0 = in alto
function sideIndex(row) { return (8 - row) * 10 + 9; }

// ---------- disegno ----------
function frame() {
	const F = {};
	const anySolo = T.some(p => p.solo);
	for (let r = 0; r < NT; r++) {
		const t = r + 1, p = T[r];
		if (view === "pat") {
			const live = !(p.mute || (anySolo && !p.solo));
			const dim = live ? 1 : 0.3;
			for (let c = 0; c < 8; c++) {
				const s = page * 8 + c;
				let col = OFF;
				if (s < p.len) {
					if (s === pos[r] && playing) col = flash[r] ? WHITE : scale(WHITE, 0.25);
					else if (isHit(p, s)) col = tcol(t, (0.35 + 0.65 * p.prob / 100) * dim);
					else col = tcol(t, 0.07 * dim);
				}
				F[padIndex(r, c)] = col;
			}
		} else {
			const [name, vals] = EDIT_ROWS[r];
			const v = T[selT - 1][name];
			let idx = -1;
			for (let c = 0; c < 8; c++) if (vals[c] <= v) idx = c;
			for (let c = 0; c < 8; c++) {
				let col = tcol(selT, 0.08);
				if (c <= idx) col = (c === idx && vals[c] === v) ? WHITE : tcol(selT, 0.9);
				F[padIndex(r, c)] = col;
			}
		}
		// colonna destra: stato mute/solo se il modificatore è tenuto, altrimenti selezione
		const live = !(p.mute || (anySolo && !p.solo));
		if (holdMute) F[sideIndex(r)] = p.mute ? RED : tcol(t, 0.12);
		else if (holdSolo) F[sideIndex(r)] = p.solo ? AMBER : tcol(t, 0.12);
		else F[sideIndex(r)] = t === selT ? WHITE : tcol(t, live ? 0.6 : 0.15);
	}
	// riga in alto
	F[91] = playing ? GREEN : scale(GREEN, 0.15);
	F[92] = GREY;
	F[93] = view === "pat" ? WHITE : GREY;
	F[94] = view === "edit" ? WHITE : GREY;
	F[95] = holdSolo ? AMBER : scale(AMBER, anySolo ? 0.45 : 0.12);   // più acceso se c'è un solo attivo
	F[96] = GREY;
	F[97] = GREY;
	F[98] = holdMute ? RED : scale(RED, T.some(p => p.mute) ? 0.45 : 0.12);
	F[99] = tcol(selT, 1);   // logo: colore della traccia selezionata
	return F;
}

function render(force) {
	if (!ready) return;
	const F = frame();
	const bytes = HDR.concat([0x03]);
	let n = 0;
	for (const k in F) {
		const key = F[k].join(",");
		if (!force && shown[k] === key) continue;
		shown[k] = key;
		bytes.push(0x03, +k, F[k][0], F[k][1], F[k][2]);   // tipo 3 = RGB
		n++;
	}
	if (n === 0) return;
	bytes.push(0xF7);
	outlet(0, bytes);
}

// ---------- comandi ----------
function init() {
	ready = true;
	shown = {};
	outlet(0, HDR.concat([0x0E, 0x01, 0xF7]));   // modalità Programmer
	render(true);
}

// riporta il Launchpad alla configurazione di fabbrica: LED spenti, poi Live mode.
// Arriva da closebang quando la patch si chiude (e dal messaggio "release").
function release() {
	if (!ready) return;
	const off = HDR.concat([0x03]);
	for (let r = 1; r <= 9; r++)
		for (let c = 1; c <= 9; c++) off.push(0x03, r * 10 + c, 0, 0, 0);   // 11..99: griglia, tasti e logo
	off.push(0xF7);
	outlet(0, off);
	outlet(0, HDR.concat([0x0E, 0x00, 0xF7]));   // modalità Live
	ready = false;
	shown = {};
}
function closebang() { release(); }
function notifydeleted() { release(); }

function transport(v) { playing = v ? 1 : 0; render(); }

// "<t> <param> set <v>" dal motore
function list(...a) {
	if (inlet !== 0) return;
	const t = a[0];
	if (!T[t - 1] || a[2] !== "set") return;
	if (a[1] in T[t - 1]) { T[t - 1][a[1]] = a[3]; render(); }
}

function sel(t) { if (T[t - 1]) { selT = t; render(); } }

function play(...a) {
	for (let i = 0; i < NT; i++) {
		if (a[i] >= 0) { pos[i] = a[i]; flash[i] = a[NT + i]; }
		else flash[i] = 0;
	}
	render();
}

// d ..., g ...: ignorati
function anything() {}

// ---------- ingresso MIDI ----------
let status = 0, data = [];
function msg_int(b) {
	if (inlet !== 1) return;
	if (b >= 0xF8) return;                         // real time
	if (b >= 0x80) { status = b; data = []; return; }
	if (status === 0 || status === 0xF0) return;    // SysEx in arrivo: ignorato
	data.push(b);
	if (data.length < 2) return;
	const type = status & 0xF0;
	const [d1, d2] = data;
	data = [];                                      // running status
	if (type === 0x90 && d2 > 0) pad(d1);
	else if (type === 0xB0) { if (d2 > 0) button(d1); else buttonUp(d1); }
}

function pad(note) {
	const row = 8 - Math.floor(note / 10), col = (note % 10) - 1;
	if (row < 0 || row > 7 || col < 0 || col > 7) return;
	if (view === "pat") outlet(1, "sel", row + 1);
	else {
		const [name, vals] = EDIT_ROWS[row];
		outlet(1, "p", selT, name, vals[col]);
	}
}

function side(t) {
	const p = T[t - 1];
	if (holdMute) { outlet(1, "p", t, "mute", p.mute ? 0 : 1); return; }
	if (holdSolo) { outlet(1, "p", t, "solo", p.solo ? 0 : 1); return; }
	const now = Date.now();
	if (lastTap.t === t && now - lastTap.time < DOUBLE_TAP_MS) {   // doppio tocco: vista Edit
		lastTap = { t: 0, time: 0 };
		view = "edit";
		render();
	} else lastTap = { t, time: now };
	outlet(1, "sel", t);
}

function buttonUp(cc) {
	if (cc === 95) { holdSolo = false; render(); }
	else if (cc === 98) { holdMute = false; render(); }
}

function button(cc) {
	if (cc % 10 === 9 && cc < 90) {               // colonna destra
		side(8 - Math.floor(cc / 10) + 1);
		return;
	}
	switch (cc) {
		case 91: outlet(2, "transport", playing ? 0 : 1); break;
		case 92:
			if (holdSolo) T.forEach((p, i) => { if (p.solo) outlet(1, "p", i + 1, "solo", 0); });
			else outlet(1, "reset");
			break;
		case 93: view = "pat"; render(); break;
		case 94: view = "edit"; render(); break;
		case 95: holdSolo = true; holdMute = false; render(); break;
		case 98: holdMute = true; holdSolo = false; render(); break;
		case 96:
			if (view === "pat") { page = Math.max(0, page - 1); render(); }
			else outlet(1, "sel", selT > 1 ? selT - 1 : NT);
			break;
		case 97:
			if (view === "pat") {
				const maxLen = Math.max(...T.map(p => p.len));
				page = Math.min(Math.ceil(maxLen / 8) - 1, page + 1);
				render();
			} else outlet(1, "sel", selT < NT ? selT + 1 : 1);
			break;
	}
}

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
//   Phase    traccia selezionata in phasing (si apre premendo Edit una seconda volta):
//            riga 1 originale (8 tracce; di nuovo sullo stesso pad = phasing spento), riga 2 every,
//            riga 3 slip -4..-1 e +1..+4, righe 4-7 offset 0-31, riga 8 Hold, Resync, Stop at 0.
//   Harmony  accordi da insiemi (si apre premendo Pattern una seconda volta):
//            righe 1-3 insieme Home (24 pad, ambra), righe 4-6 insieme Away (verde), bianco = attuale;
//            riga 7: Open, Mirror, In scale, Twins (insiemi gemelli), poi pad 6-8 = thirds / sets sulle tracce synth 1-3;
//            riga 8: pad 1-4 Home, pad 5-8 Away (acceso = in uso, a metà = arriva alla prossima battuta).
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
	GREEN = [16, 120, 30], TEAL = [8, 110, 70], GREY = [22, 22, 22];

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
for (let i = 0; i < NT; i++) T.push({ len: 16, hits: 0, rot: 0, prob: 100, div: 1, oct: 3, range: 0, lock: 100, mute: 0, solo: 0,
	phase: 0, src: 1, every: 4, slip: 1, offs: 0, hold: 0, stay: 0, sets: 0 });
// vista Harmony: stato dell'armonia (h ... dal motore); NSETS = insiemi di gp_engine.js
const H = { home: 4, away: 16, where: 0, open: 1, flip: 1, fit: 0 }, NSETS = 24;
let pend = -1;
// vista Phase
const EVERY = [1, 2, 3, 4, 6, 8, 12, 16], SLIP = [-4, -3, -2, -1, 1, 2, 3, 4];
const UNUSED = ["len", "hits", "rot", "div", "range", "lock"];   // righe della vista Edit che una copia non usa
function orig(i) { return T[i].phase ? T[T[i].src - 1] : T[i]; }
function isFollowed(t) { return T.some(q => q.phase && q.src === t); }
function canFollow(t, s) { return s !== t && !T[s - 1].phase && !isFollowed(t); }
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
			const o = orig(r), sh = p.phase ? p.offs : 0;   // una copia mostra l'originale spostato
			for (let c = 0; c < 8; c++) {
				const s = page * 8 + c;
				let col = OFF;
				if (s < o.len) {
					if (s === pos[r] && playing) col = flash[r] ? WHITE : scale(WHITE, 0.25);
					else if (isHit(o, s + sh)) col = tcol(t, (0.35 + 0.65 * p.prob / 100) * dim);
					else col = tcol(t, 0.07 * dim);
				}
				F[padIndex(r, c)] = col;
			}
		} else if (view === "phase") {
			for (let c = 0; c < 8; c++) F[padIndex(r, c)] = phaseColor(r, c);
		} else if (view === "harm") {
			for (let c = 0; c < 8; c++) F[padIndex(r, c)] = harmColor(r, c);
		} else if (T[selT - 1].phase && UNUSED.includes(EDIT_ROWS[r][0])) {
			for (let c = 0; c < 8; c++) F[padIndex(r, c)] = OFF;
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
	F[93] = view === "pat" ? WHITE : view === "harm" ? AMBER : GREY;
	F[94] = view === "edit" ? WHITE : view === "phase" ? AMBER : GREY;
	F[95] = holdSolo ? AMBER : scale(AMBER, anySolo ? 0.45 : 0.12);   // più acceso se c'è un solo attivo
	F[96] = GREY;
	F[97] = GREY;
	F[98] = holdMute ? RED : scale(RED, T.some(p => p.mute) ? 0.45 : 0.12);
	F[99] = tcol(selT, 1);   // logo: colore della traccia selezionata
	return F;
}

const TWINS = [[12, 13], [20, 21], [22, 23]];   // come in gp_engine.js
// colore del pad nella vista Harmony
function harmColor(r, c) {
	if (r < 6) {
		const i = (r % 3) * 8 + c, up = r < 3, col = up ? AMBER : TEAL;
		if (i >= NSETS) return OFF;
		return i === (up ? H.home : H.away) ? WHITE : scale(col, 0.14);
	}
	if (r === 6) {
		if (c < 3) return scale(AMBER, [H.open, H.flip, H.fit][c] ? 1 : 0.12);
		if (c === 3) return scale(TEAL, TWINS.some(p => p.includes(H.home) && p.includes(H.away)) && H.home !== H.away ? 1 : 0.12);
		if (c < 5) return OFF;
		const p = T[c - 5];
		return p.phase ? OFF : p.sets ? tcol(c - 4, 1) : tcol(c - 4, 0.12);
	}
	const v = c < 4 ? 0 : 1, col = v ? TEAL : AMBER;
	return scale(col, H.where === v ? 1 : pend === v ? 0.5 : 0.12);
}
function harmPad(r, c) {
	if (r < 6) {
		const i = (r % 3) * 8 + c;
		if (i < NSETS) outlet(1, "h", r < 3 ? "home" : "away", i);
	} else if (r === 7) outlet(1, "h", "where", c < 4 ? 0 : 1);
	else if (c < 3) { const n = ["open", "flip", "fit"][c]; outlet(1, "h", n, H[n] ? 0 : 1); }
	else if (c === 3) outlet(1, "h", "twin", 1);
	else if (c > 4 && !T[c - 5].phase) outlet(1, "p", c - 4, "sets", T[c - 5].sets ? 0 : 1);
}

// colore del pad nella vista Phase
function phaseColor(r, c) {
	const p = T[selT - 1], on = p.phase, low = scale(AMBER, 0.12);
	if (r === 0) {   // originale
		if (on && p.src === c + 1) return WHITE;
		return canFollow(selT, c + 1) ? tcol(c + 1, 0.35) : OFF;
	}
	if (!on) return OFF;
	if (r === 1) return EVERY[c] === p.every ? WHITE : EVERY[c] < p.every ? scale(AMBER, 0.7) : low;
	if (r === 2) return SLIP[c] === p.slip ? WHITE : c < 4 ? scale(RED, 0.12) : scale(GREEN, 0.25);
	if (r < 7) {
		const o = (r - 3) * 8 + c;
		return o >= orig(selT - 1).len ? OFF : o === p.offs ? WHITE : o === 0 ? scale(AMBER, 0.6) : low;
	}
	return c === 0 ? (p.hold ? AMBER : low) : c === 1 ? GREY : c === 2 ? (p.stay ? AMBER : low) : OFF;
}
function phasePad(r, c) {
	const p = T[selT - 1];
	const send = (n, v) => outlet(1, "p", selT, n, v);
	if (r === 0) {
		if (p.phase && p.src === c + 1) send("phase", 0);
		else if (canFollow(selT, c + 1)) { send("src", c + 1); if (!p.phase) send("phase", 1); }
		return;
	}
	if (!p.phase) return;
	if (r === 1) send("every", EVERY[c]);
	else if (r === 2) send("slip", SLIP[c]);
	else if (r < 7) { const o = (r - 3) * 8 + c; if (o < orig(selT - 1).len) send("offs", o); }
	else if (c === 0) send("hold", p.hold ? 0 : 1);
	else if (c === 1) send("resync", 1);
	else if (c === 2) send("stay", p.stay ? 0 : 1);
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

// h <param> set <v>, hpend <-1|0|1>
function h(name, s, v) { if (s === "set" && name in H) { H[name] = v; if (view === "harm") render(); } }
// d ..., g ...: ignorati
function anything() {
	if (messagename === "hpend") { pend = arrayfromargs(arguments)[0]; if (view === "harm") render(); }
}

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
	else if (view === "phase") phasePad(row, col);
	else if (view === "harm") harmPad(row, col);
	else {
		const [name, vals] = EDIT_ROWS[row];
		if (T[selT - 1].phase && UNUSED.includes(name)) return;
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
		case 93: view = view === "pat" ? "harm" : "pat"; render(); break;
		case 94: view = view === "edit" ? "phase" : "edit"; render(); break;
		case 95: holdSolo = true; holdMute = false; render(); break;
		case 98: holdMute = true; holdSolo = false; render(); break;
		case 96:
			if (view === "pat") { page = Math.max(0, page - 1); render(); }
			else outlet(1, "sel", selT > 1 ? selT - 1 : NT);
			break;
		case 97:
			if (view === "pat") {
				const maxLen = Math.max(...T.map((p, i) => orig(i).len));
				page = Math.min(Math.ceil(maxLen / 8) - 1, page + 1);
				render();
			} else outlet(1, "sel", selT < NT ? selT + 1 : 1);
			break;
	}
}

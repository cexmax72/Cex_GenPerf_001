// gp_ring.js - Cex_GenPerf_001
// Pannello di dettaglio per l'oggetto [v8ui], in due viste (messaggio "view ring|mod" dalla patch):
//   ring  cerchio euclideo grande della traccia selezionata, con playhead, e nome della traccia;
//         in phasing due cerchi: fuori l'originale, dentro la copia, e una linea fra i due inizi
//   mod   anteprima della sorgente di modulazione (terzo CV), sopra la matrice del pannello Modulation
//
// Ingresso: i messaggi dell'outlet 1 di gp_engine.js
//   <t> <param> set <v>  |  d <param> set <v>  |  sel <t>  |  play <pos1..8> <hit1..8>  |  seq <16 valori>  |  seqpos <0..15>
//   più   view ring|mod
// Vista mod con la sorgente steps: 16 barre da disegnare col mouse (clic e trascinamento).
// Outlet 0: modseq <passo> <valore> verso gp_engine.js

autowatch = 1;
inlets = 1;
outlets = 1;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

// ---- condiviso con gp_overview.js ----
const NAMES = ["Bass synth", "Lead synth", "Poly synth", "Kick", "Snare", "Hihat", "Sampler A", "Sampler B"];
const KIND = [0, 0, 0, 1, 1, 1, 2, 2];   // 0 synth, 1 drum sintetizzate, 2 drum sampler
const COLORS = [[0.498, 0.467, 0.867], [0.847, 0.353, 0.188], [0.114, 0.620, 0.459]];
function isHit(p, s) {   // identica a isHit() in gp_engine.js
	const k = Math.min(p.hits, p.len);
	if (k <= 0) return false;
	return (((s + p.rot) * k) % p.len) < k;
}
function rgba(t, a) { const c = COLORS[KIND[t - 1]]; return [c[0], c[1], c[2], a]; }
// --------------------------------------

const MOD_NAMES = ["S&H", "slow random", "LFO", "ramp", "envelope", "steps"];
const NSEQ = 16;
let seqv = new Array(NSEQ).fill(0), seqpos = -1;
// rate a tempo, come RATES in gp_engine.js (passi da 1/16 -> nome musicale)
const RATES = [1, 2, 3, 4, 6, 8, 12, 16, 24, 32, 48, 64];
const RATE_NAMES = ["1/16", "1/8", "3/16", "1/4", "3/8", "1/2", "3/4", "1/1", "3/2", "2/1", "3/1", "4/1"];
function rateName(v) {
	const i = RATES.indexOf(v);
	return i >= 0 ? RATE_NAMES[i] : v + "/16";
}

let selected = 1;
const P = { len: 16, hits: 0, rot: 0, prob: 100, mod: 0, rate: 8, mute: 0, solo: 0, phase: 0, src: 1, offs: 0, sets: 0 };
const PC = ["C", "C#", "D", "Eb", "E", "F", "F#", "G", "Ab", "A", "Bb", "B"];
const chords = Array.from({ length: 8 }, () => "");   // ultimo accordo da insieme di ogni traccia
let away = 0;
// pattern di tutte le tracce: serve l'originale della traccia in phasing
const T = Array.from({ length: 8 }, () => ({ len: 16, hits: 0, rot: 0 }));
const AMBER = [0.94, 0.64, 0.11, 1];
function patLen() { return P.phase ? T[P.src - 1].len : P.len; }
function patHit(s) { return P.phase ? isHit(T[P.src - 1], s + P.offs) : isHit(P, s); }
let pos = 0, flash = 0;
let view = "ring";

function paint() {
	const g = mgraphics;
	const [w, h] = mgraphics.size;
	g.set_source_rgba(0.13, 0.13, 0.14, 1);
	g.rectangle(0, 0, w, h);
	g.fill();
	g.select_font_face("Arial");
	if (view === "mod") paintMod(w, h); else paintRing(w, h);
}

function paintRing(w, h) {
	const g = mgraphics;
	const t = selected;
	if (P.phase) { paintPhase(w, h); return; }
	// cerchio euclideo: tutta l'altezza meno la riga del nome
	const ch = h - 30;
	const cx = w / 2, cy = Math.min(w, ch) / 2 + 2;
	const R = Math.min(w, ch) / 2 - 16;
	const dh = Math.max(6, R * 0.085), dn = Math.max(3, R * 0.04);   // punti: colpo, passo vuoto
	g.set_source_rgba(1, 1, 1, 0.12);
	g.set_line_width(1);
	g.arc(cx, cy, R, 0, 2 * Math.PI);
	g.stroke();
	for (let s = 0; s < P.len; s++) {
		const a = -Math.PI / 2 + 2 * Math.PI * s / P.len;
		const x = cx + R * Math.cos(a), y = cy + R * Math.sin(a);
		const hit = isHit(P, s);
		if (s === pos && flash) g.set_source_rgba(1, 1, 1, 1);
		else if (hit) g.set_source_rgba(...rgba(t, (0.35 + 0.65 * P.prob / 100) * (P.mute ? 0.4 : 1)));
		else g.set_source_rgba(0.45, 0.45, 0.45, 1);
		g.arc(x, y, hit ? dh : dn, 0, 2 * Math.PI);
		g.fill();
		if (s === pos) {   // playhead
			g.set_source_rgba(1, 1, 1, 0.8);
			g.set_line_width(2);
			g.arc(x, y, dh + 4, 0, 2 * Math.PI);
			g.stroke();
		}
	}
	g.set_source_rgba(0.95, 0.95, 0.95, 1);
	g.set_font_size(30);
	centered(P.hits + "/" + P.len, cx, cy);
	g.set_source_rgba(0.6, 0.6, 0.6, 1);
	g.set_font_size(12);
	centered("rot " + P.rot + "  ·  " + P.prob + "%", cx, cy + 26);
	if (P.sets && chords[t - 1]) {   // note dell'accordo, nel colore di Home o Away
		if (away) g.set_source_rgba(0.18, 0.71, 0.54, 1); else g.set_source_rgba(...AMBER);
		g.set_font_size(13);
		centered(chords[t - 1], cx, cy + 46);
	}

	trackName(h, "");
}

// nome della traccia, in fondo
function trackName(h, extra) {
	const g = mgraphics, t = selected;
	const ny = h - 12;
	g.set_source_rgba(...rgba(t, 1));
	g.rectangle_rounded(10, ny - 12, 6, 16, 2, 2);
	g.fill();
	g.set_source_rgba(0.95, 0.95, 0.95, 1);
	g.set_font_size(13);
	g.move_to(22, ny + 1);
	g.show_text(t + " " + NAMES[t - 1] + (P.mute ? "  (mute)" : "") + (P.solo ? "  (solo)" : "") + extra);
}

// phasing: originale fuori, copia dentro; la linea unisce il passo 1 dell'originale al suo posto nella copia
function paintPhase(w, h) {
	const g = mgraphics, so = T[P.src - 1], L = so.len;
	const ch = h - 30, cx = w / 2, cy = Math.min(w, ch) / 2 + 2;
	const R1 = Math.min(w, ch) / 2 - 12, R2 = R1 * 0.72;
	const big = L > 20 ? 4.5 : 6.5;
	for (const [r, copy] of [[R1, 0], [R2, 1]]) {
		g.set_source_rgba(1, 1, 1, 0.12);
		g.set_line_width(1);
		g.arc(cx, cy, r, 0, 2 * Math.PI);
		g.stroke();
		for (let s = 0; s < L; s++) {
			const a = -Math.PI / 2 + 2 * Math.PI * s / L, hit = isHit(so, copy ? s + P.offs : s);
			if (hit && s === pos) g.set_source_rgba(1, 1, 1, 1);
			else if (hit && copy) g.set_source_rgba(AMBER[0], AMBER[1], AMBER[2], P.mute ? 0.4 : 1);
			else if (hit) g.set_source_rgba(...rgba(P.src, 1));
			else g.set_source_rgba(0.45, 0.45, 0.45, 1);
			g.arc(cx + r * Math.cos(a), cy + r * Math.sin(a), hit ? big : (s === pos ? 3.5 : 2), 0, 2 * Math.PI);
			g.fill();
		}
	}
	const a = -Math.PI / 2 - 2 * Math.PI * P.offs / L;
	g.set_source_rgba(...AMBER);
	g.set_line_width(2);
	g.move_to(cx, cy - R1 + 8);
	g.line_to(cx + (R2 + 6) * Math.cos(a), cy + (R2 + 6) * Math.sin(a));
	g.stroke();
	g.set_source_rgba(0.95, 0.95, 0.95, 1);
	g.set_font_size(26);
	centered(P.offs ? "+" + P.offs : "0", cx, cy - 2);
	g.set_source_rgba(0.6, 0.6, 0.6, 1);
	g.set_font_size(11);
	centered(P.offs ? "of " + L + " steps" : "unison", cx, cy + 18);
	trackName(h, "  follows " + P.src);
}

// anteprima della modulazione: 64 passi, con sorgente e rate sotto
function paintMod(w, h) {
	const g = mgraphics;
	const t = selected;
	const my0 = 4, mh = h - my0 - 18;
	if (mh > 10) {
		g.set_source_rgba(1, 1, 1, 0.05);
		g.rectangle_rounded(2, my0, w - 4, mh, 4, 4);
		g.fill();
		if (P.mod === 5) { paintSeq(w, h); return; }
		g.set_source_rgba(...rgba(t, 1));
		g.set_line_width(1.5);
		const N = 64;
		for (let i = 0; i <= N; i++) {
			const x = 6 + (w - 12) * i / N;
			const y = my0 + mh - 3 - (mh - 6) * modShape(i);
			if (i === 0) g.move_to(x, y); else g.line_to(x, y);
		}
		g.stroke();
		g.set_source_rgba(0.6, 0.6, 0.6, 1);
		g.set_font_size(10);
		g.move_to(4, h - 5);
		g.show_text("mod: " + MOD_NAMES[P.mod] + "  ·  rate " + rateName(P.rate));
	}
}

// sorgente steps: 16 barre (geometria condivisa con il mouse)
function seqGeom(w, h) { const my0 = 4, mh = h - my0 - 18; return { x0: 6, bw: (w - 12) / NSEQ, y0: my0 + 3, bh: mh - 6 }; }
function paintSeq(w, h) {
	const g = mgraphics, t = selected;
	const { x0, bw, y0, bh } = seqGeom(w, h);
	for (let k = 0; k < NSEQ; k++) {
		const x = x0 + k * bw, v = seqv[k];
		g.set_source_rgba(1, 1, 1, k % 4 === 0 ? 0.1 : 0.05);
		g.rectangle(x + 1, y0, bw - 2, bh);
		g.fill();
		g.set_source_rgba(...rgba(t, k === seqpos ? 1 : 0.7));
		g.rectangle(x + 1, y0 + bh * (1 - v), bw - 2, Math.max(1, bh * v));
		g.fill();
		if (k === seqpos) { g.set_source_rgba(1, 1, 1, 0.9); g.rectangle(x + 1, y0 + bh + 1, bw - 2, 2); g.fill(); }
	}
	g.set_source_rgba(0.6, 0.6, 0.6, 1);
	g.set_font_size(10);
	g.move_to(4, h - 5);
	g.show_text("mod: steps  ·  16 steps in " + rateName(P.rate) + "  ·  click / drag to draw");
}
function seqAt(x, y) {
	const [w, h] = mgraphics.size;
	const { x0, bw, y0, bh } = seqGeom(w, h);
	const k = Math.floor((x - x0) / bw);
	if (k < 0 || k >= NSEQ) return;
	const v = Math.max(0, Math.min(1, 1 - (y - y0) / bh));
	const q = Math.round(v * 100) / 100;
	if (seqv[k] === q) return;
	seqv[k] = q;
	outlet(0, "modseq", k, q);
	mgraphics.redraw();
}
function onclick(x, y) { if (view === "mod" && P.mod === 5) seqAt(x, y); }
function ondrag(x, y, but) { if (but && view === "mod" && P.mod === 5) seqAt(x, y); }
function seq(...v) { if (v.length === NSEQ) { seqv = v.map(Number); mgraphics.redraw(); } }
function seqpos_(k) { seqpos = Math.round(k); if (view === "mod" && P.mod === 5) mgraphics.redraw(); }

// pseudo-casuale deterministico, per un'anteprima stabile
function prand(n) { const x = Math.sin(n * 12.9898 + selected * 78.233) * 43758.5453; return x - Math.floor(x); }

// forma indicativa della sorgente mod al passo i (0..1)
function modShape(i) {
	const r = Math.max(1, P.rate);
	switch (P.mod) {
		case 0: { // S&H: nuovo valore a ogni colpo
			let last = 0;
			for (let s = 0; s <= i; s++) if (patHit(s % patLen())) last = s;
			return prand(last);
		}
		case 1: { // random lento: interpolazione fra punti ogni r passi
			const k = Math.floor(i / r), f = (i % r) / r;
			return prand(k) * (1 - f) + prand(k + 1) * f;
		}
		case 2: { const ph = (i % r) / r; return 1 - Math.abs(2 * ph - 1); }
		case 3: return (i % patLen()) / Math.max(1, patLen() - 1);
		case 5: return seqv[Math.floor(i * NSEQ / r) % NSEQ];
		case 4: { // inviluppo: salta a 1 sui colpi, decade
			let v = 0;
			for (let s = 0; s <= i; s++) v = patHit(s % patLen()) ? 1 : v * (1 - 1 / r);
			return v;
		}
	}
	return 0;
}

function centered(txt, x, y) {
	const m = mgraphics.text_measure(txt);
	mgraphics.move_to(x - m[0] / 2, y + m[1] / 4);
	mgraphics.show_text(txt);
}

// "d <param> set <v>"
function d(name, s, v) {
	if (s !== "set" || !(name in P)) return;
	P[name] = v;
	mgraphics.redraw();
}

function sel(t) { selected = t; mgraphics.redraw(); }
function view_(v) { view = v === "mod" ? "mod" : "ring"; mgraphics.redraw(); }

function play(...a) {
	const i = selected - 1;
	if (a[i] >= 0) { pos = a[i]; flash = a[8 + i]; mgraphics.redraw(); }
}

function onresize() { mgraphics.redraw(); }

// "<t> <param> set <v>": pattern delle altre tracce
function list(...a) {
	const q = T[a[0] - 1];
	if (!q || a[2] !== "set" || !(a[1] in q)) return;
	q[a[1]] = a[3];
	if (P.phase && P.src === a[0]) mgraphics.redraw();
}
// messaggi destinati ad altri: ignorati
function anything() {
	if (messagename === "view") view_(arrayfromargs(arguments)[0]);
	else if (messagename === "hchord") {
		const [t, ...n] = arrayfromargs(arguments);
		chords[t - 1] = [...new Set(n.map(x => PC[x % 12]))].join(" ");
		if (t === selected && view === "ring") mgraphics.redraw();
	} else if (messagename === "h") {
		const [n, , v] = arrayfromargs(arguments);
		if (n === "where") { away = v; mgraphics.redraw(); }
	} else if (messagename === "seqpos") seqpos_(arrayfromargs(arguments)[0]);
}

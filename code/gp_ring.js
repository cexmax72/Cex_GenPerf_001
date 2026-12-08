// gp_ring.js - Cex_GenPerf_001
// Pannello di dettaglio per l'oggetto [v8ui], in due viste (messaggio "view ring|mod" dalla patch):
//   ring  cerchio euclideo grande della traccia selezionata, con playhead, e nome della traccia
//   mod   anteprima della sorgente di modulazione (terzo CV), sopra la matrice del pannello Modulation
//
// Ingresso: i messaggi dell'outlet 1 di gp_engine.js
//   d <param> set <v>  |  sel <t>  |  play <pos1..8> <hit1..8>  |  seq <16 valori>  |  seqpos <0..15>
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
const P = { len: 16, hits: 0, rot: 0, prob: 100, mod: 0, rate: 8, mute: 0, solo: 0 };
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

	// nome della traccia, in fondo
	const ny = h - 12;
	g.set_source_rgba(...rgba(t, 1));
	g.rectangle_rounded(10, ny - 12, 6, 16, 2, 2);
	g.fill();
	g.set_source_rgba(0.95, 0.95, 0.95, 1);
	g.set_font_size(13);
	g.move_to(22, ny + 1);
	g.show_text(t + " " + NAMES[t - 1] + (P.mute ? "  (mute)" : "") + (P.solo ? "  (solo)" : ""));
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
			for (let s = 0; s <= i; s++) if (isHit(P, s % P.len)) last = s;
			return prand(last);
		}
		case 1: { // random lento: interpolazione fra punti ogni r passi
			const k = Math.floor(i / r), f = (i % r) / r;
			return prand(k) * (1 - f) + prand(k + 1) * f;
		}
		case 2: { const ph = (i % r) / r; return 1 - Math.abs(2 * ph - 1); }
		case 3: return (i % P.len) / Math.max(1, P.len - 1);
		case 5: return seqv[Math.floor(i * NSEQ / r) % NSEQ];
		case 4: { // inviluppo: salta a 1 sui colpi, decade
			let v = 0;
			for (let s = 0; s <= i; s++) v = isHit(P, s % P.len) ? 1 : v * (1 - 1 / r);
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

// messaggi destinati ad altri: ignorati
function list() {}
function anything() {
	if (messagename === "view") view_(arrayfromargs(arguments)[0]);
	else if (messagename === "seqpos") seqpos_(arrayfromargs(arguments)[0]);
}

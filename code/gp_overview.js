// gp_overview.js - Cex_GenPerf_001
// Panoramica delle 8 tracce per l'oggetto [v8ui]: una riga per traccia con
// colore del tipo di voce, nome, cerchio euclideo, step (intensità = probabilità),
// playhead e pulsanti P (phasing), M (mute), S (solo, anche su più tracce) e R (rnd).
// Una traccia in phasing mostra il pattern dell'originale spostato, con l'originale in piccolo sopra.
//
// Ingresso: i messaggi dell'outlet 1 di gp_engine.js
//   <t> <param> set <v>  |  h where set <0|1>  |  sel <t>  |  play <pos1..8> <hit1..8>
// Uscita (verso gp_engine.js):
//   sel <t>  |  p <t> phase <0/1>  |  p <t> mute <0/1>  |  p <t> solo <0/1>  |  rnd <t>

autowatch = 1;
inlets = 1;
outlets = 1;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

// ---- condiviso con gp_ring.js ----
const NAMES = ["Bass synth", "Lead synth", "Poly synth", "Kick", "Snare", "Hihat", "Sampler A", "Sampler B"];
const KIND = [0, 0, 0, 1, 1, 1, 2, 2];   // 0 synth, 1 drum sintetizzate, 2 drum sampler
const COLORS = [[0.498, 0.467, 0.867], [0.847, 0.353, 0.188], [0.114, 0.620, 0.459]];
function isHit(p, s) {   // identica a isHit() in gp_engine.js
	const k = Math.min(p.hits, p.len);
	if (k <= 0) return false;
	return (((s + p.rot) * k) % p.len) < k;
}
function rgba(t, a) { const c = COLORS[KIND[t - 1]]; return [c[0], c[1], c[2], a]; }
// ----------------------------------

const NT = 8;
const T = [];
for (let i = 0; i < NT; i++) T.push({ len: 16, hits: 0, rot: 0, prob: 100, mute: 0, solo: 0, phase: 0, src: 1, offs: 0, sets: 0 });
const AMBER = [0.94, 0.64, 0.11], TEAL = [0.18, 0.71, 0.54];
let away = 0;   // armonia: 0 Home, 1 Away
// originale di una copia (o la traccia stessa) e tracce seguite da altre
function orig(i) { return T[i].phase ? T[T[i].src - 1] : T[i]; }
function isFollowed(i) { return T.some(q => q.phase && q.src === i + 1); }
let selected = 1;
let pos = new Array(NT).fill(0);
let flash = new Array(NT).fill(0);

// layout (ricalcolato in paint)
let L = {};
function layout() {
	const [w, h] = mgraphics.size;
	const rowH = h / NT;
	L = { w, h, rowH, nameX: 12, ringX: 150, stepX0: 172, stepX1: w - 140, pX: w - 118, mX: w - 90, sX: w - 62, rX: w - 34, btnW: 24 };
}

function paint() {
	layout();
	const g = mgraphics;
	g.set_source_rgba(0.13, 0.13, 0.14, 1);
	g.rectangle(0, 0, L.w, L.h);
	g.fill();
	g.select_font_face("Arial");
	const anySolo = T.some(p => p.solo);

	for (let i = 0; i < NT; i++) {
		const t = i + 1, p = T[i];
		const y = i * L.rowH, cy = y + L.rowH / 2;
		// attenuata se in mute, o se altre tracce sono in solo e questa no
		const dim = (p.mute || (anySolo && !p.solo)) ? 0.4 : 1;
		const o = orig(i), sh0 = p.phase ? p.offs : 0;   // pattern da mostrare e sfasamento

		if (t === selected) {
			g.set_source_rgba(1, 1, 1, 0.09);
			g.rectangle(0, y, L.w, L.rowH);
			g.fill();
		}
		g.set_source_rgba(1, 1, 1, 0.06);              // separatore
		g.rectangle(0, y + L.rowH - 1, L.w, 1);
		g.fill();
		g.set_source_rgba(...rgba(t, dim));            // banda colorata
		g.rectangle(0, y + 2, 5, L.rowH - 4);
		g.fill();

		// nome e riassunto
		g.set_source_rgba(0.92, 0.92, 0.92, dim);
		g.set_font_size(12);
		g.move_to(L.nameX, cy - 2);
		g.show_text(t + " " + NAMES[i]);
		g.set_font_size(10);
		if (o.sets && KIND[i] === 0) {   // accordi da insiemi: insieme in uso
			g.set_source_rgba(...(away ? TEAL : AMBER), dim);
			g.move_to(L.ringX - 46, cy - 2);
			g.show_text(away ? "away" : "home");
		}
		g.set_source_rgba(0.6, 0.6, 0.6, dim);
		g.move_to(L.nameX, cy + 11);
		if (p.phase) {
			g.set_source_rgba(...AMBER, dim);
			g.show_text("follows " + p.src + " · +" + p.offs + "/" + o.len + " · " + p.prob + "%");
		} else g.show_text(p.hits + "/" + p.len + "  rot " + p.rot + "  ·  " + p.prob + "%");

		// mini cerchio euclideo
		const r = Math.min(L.rowH * 0.36, 13);
		for (let s = 0; s < o.len; s++) {
			const a = -Math.PI / 2 + 2 * Math.PI * s / o.len;
			const x = L.ringX + r * Math.cos(a), yy = cy + r * Math.sin(a);
			if (isHit(o, s + sh0)) { g.set_source_rgba(...rgba(t, dim)); g.arc(x, yy, 2.4, 0, 2 * Math.PI); }
			else { g.set_source_rgba(0.45, 0.45, 0.45, dim); g.arc(x, yy, 1.2, 0, 2 * Math.PI); }
			g.fill();
		}

		// step
		const sw = (L.stepX1 - L.stepX0) / o.len;
		const sh = p.phase ? 11 : Math.min(16, L.rowH - 10);
		const sy = p.phase ? cy - 2 : cy - sh / 2;
		for (let s = 0; s < o.len; s++) {
			const x = L.stepX0 + s * sw;
			const cur = s === pos[i];
			if (p.phase) {   // l'originale, sopra
				if (isHit(o, s)) g.set_source_rgba(...rgba(p.src, 0.5 * dim)); else g.set_source_rgba(1, 1, 1, 0.05);
				g.rectangle(x + 1, cy - 9, Math.max(1, sw - 2), 5);
				g.fill();
			}
			if (cur && flash[i]) g.set_source_rgba(1, 1, 1, 0.95);
			else if (isHit(o, s + sh0)) g.set_source_rgba(...rgba(t, (0.3 + 0.7 * p.prob / 100) * dim));
			else g.set_source_rgba(1, 1, 1, cur ? 0.25 : 0.08);
			g.rectangle_rounded(x + 1, sy, Math.max(1, sw - 2), sh, 3, 3);
			g.fill();
		}

		// pulsanti P (spento se la traccia è seguita da un'altra), M, S e R (spento sulle copie)
		button(L.pX, cy, "P", p.phase ? [...AMBER, 1] : null, isFollowed(i));
		button(L.mX, cy, "M", p.mute ? [0.94, 0.62, 0.15, 1] : null);
		button(L.sX, cy, "S", p.solo ? [0.98, 0.84, 0.25, 1] : null);
		button(L.rX, cy, "R", null, p.phase);
	}
}

function button(x, cy, label, on, off) {
	const g = mgraphics;
	const h = 18;
	if (on) { g.set_source_rgba(...on); g.rectangle_rounded(x, cy - h / 2, L.btnW, h, 4, 4); g.fill(); }
	g.set_source_rgba(1, 1, 1, off ? 0.12 : 0.35);
	g.set_line_width(1);
	g.rectangle_rounded(x + 0.5, cy - h / 2 + 0.5, L.btnW - 1, h - 1, 4, 4);
	g.stroke();
	g.set_source_rgba(on ? 0.1 : 0.85, on ? 0.1 : 0.85, on ? 0.1 : 0.85, off ? 0.25 : 1);
	g.set_font_size(11);
	g.move_to(x + L.btnW / 2 - 4, cy + 4);
	g.show_text(label);
}

function onclick(x, y) {
	layout();
	const t = Math.floor(y / L.rowH) + 1;
	if (t < 1 || t > NT) return;
	if (x >= L.pX && x < L.pX + L.btnW) {
		outlet(0, "sel", t);
		if (!isFollowed(t - 1)) outlet(0, "p", t, "phase", T[t - 1].phase ? 0 : 1);
	} else if (x >= L.mX && x < L.mX + L.btnW) outlet(0, "p", t, "mute", T[t - 1].mute ? 0 : 1);
	else if (x >= L.sX && x < L.sX + L.btnW) outlet(0, "p", t, "solo", T[t - 1].solo ? 0 : 1);
	else if (x >= L.rX && x < L.rX + L.btnW) outlet(0, "rnd", t);
	else outlet(0, "sel", t);
}

// "<t> <param> set <v>"
function list(...a) {
	const t = a[0];
	if (!T[t - 1] || a[2] !== "set") return;
	if (a[1] in T[t - 1]) { T[t - 1][a[1]] = a[3]; mgraphics.redraw(); }
}

// h where set <0|1>
function h(name, s, v) { if (name === "where" && s === "set") { away = v; mgraphics.redraw(); } }

function sel(t) { selected = t; mgraphics.redraw(); }

function play(...a) {
	for (let i = 0; i < NT; i++) {
		if (a[i] >= 0) { pos[i] = a[i]; flash[i] = a[NT + i]; }
		else flash[i] = 0;
	}
	mgraphics.redraw();
}

function onresize() { mgraphics.redraw(); }

// messaggi destinati ad altri (d ..., g ...): ignorati
function anything() {}

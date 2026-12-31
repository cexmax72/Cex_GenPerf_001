// gp_harmony.js - Cex_GenPerf_001
// Fascia Harmony (oggetto [v8ui]): accordi da insiemi di note, un insieme "casa" (Home) e uno "lontano" (Away).
// Vale per tutte le tracce synth con chord su "sets" (scheda thirds / sets del modulo Rhythm).
//
// Ingresso: i messaggi dell'outlet 1 di gp_engine.js
//   h <param> set <v>  |  hleft <battute>  |  hpend <-1|0|1>  |  hchord <t> <n1> ...  |  play ...  |  <t> sets set <0|1>
// Uscita (verso gp_engine.js): h <param> <v>
//
// Mouse: frecce < > = insieme precedente / successivo; trascinare in verticale il nome = scorrere gli insiemi;
//   Home / Away = cambio alla prossima battuta; - + = battute (0 = off, cambio solo a mano); Open, Mirror, In scale;
//   Twins = Away con gli stessi intervalli di Home ma forma diversa (di nuovo = un'altra coppia).

autowatch = 1;
inlets = 1;
outlets = 1;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

// stessa tabella di gp_engine.js
const SETS = [[0, 1, 2], [0, 1, 3], [0, 1, 4], [0, 1, 5], [0, 1, 6], [0, 2, 4], [0, 2, 5], [0, 2, 6], [0, 2, 7], [0, 3, 6],
	[0, 3, 7], [0, 4, 8], [0, 1, 3, 7], [0, 1, 4, 6], [0, 1, 4, 8], [0, 1, 6, 7], [0, 2, 4, 7], [0, 2, 5, 7], [0, 2, 6, 8], [0, 3, 6, 9],
	[0, 1, 3, 4, 8], [0, 3, 4, 5, 8], [0, 1, 4, 5, 7], [0, 1, 2, 5, 8]];
const AMBER = [0.94, 0.64, 0.11], TEAL = [0.18, 0.71, 0.54], GREY = [0.6, 0.6, 0.6], CELL = [0.29, 0.29, 0.31];
const H = { home: 4, away: 16, where: 0, hb: 2, ab: 2, open: 1, flip: 1, fit: 0 };
const useSets = new Array(8).fill(0);
let left = 0, pend = -1;
let live = [], liveT = 0;      // ultimo accordo suonato (classi di altezza) e quando
let zones = [], dragging = null;

const setName = i => "(" + SETS[i].join("") + ")";

// contrasto fra i due insiemi: distanza fra i loro intervalli (0 = stessi intervalli, 1 = nessuno in comune)
function intervals(i) {
	const v = [0, 0, 0, 0, 0, 0], s = SETS[i];
	let n = 0;
	for (let a = 0; a < s.length; a++) for (let b = a + 1; b < s.length; b++) { const d = s[b] - s[a]; v[Math.min(d, 12 - d) - 1]++; n++; }
	return v.map(x => x / n);
}
function contrast() {
	const a = intervals(H.home), b = intervals(H.away);
	return a.reduce((t, x, k) => t + Math.abs(x - b[k]), 0) / 2;
}

// ---- disegno ----
function rect(x, y, w, h, c, a) {
	mgraphics.set_source_rgba(c[0], c[1], c[2], a === undefined ? 1 : a);
	mgraphics.rectangle_rounded(x, y, w, h, 4, 4);
	mgraphics.fill();
}
function txt(s, x, y, px, c, mid) {
	const g = mgraphics;
	g.set_font_size(px);
	g.set_source_rgba(c[0], c[1], c[2], 1);
	g.move_to(mid ? x - g.text_measure(s)[0] / 2 : x, y);
	g.show_text(s);
}
const LIGHT = [0.87, 0.87, 0.87], DARK = [0.08, 0.08, 0.08];
function cell(x, y, w, h, label, px, on, c, act, drag) {
	rect(x, y, w, h, on ? c : CELL);
	txt(label, x + w / 2, y + h / 2 + px * 0.36, px, on ? DARK : LIGHT, true);
	zones.push({ x, y, w, h, act, drag });
}
// l'insieme come poligono sulle 12 note; quello in uso mostra le note che suonano
function clock(cx, cy, r, i, c, on) {
	const g = mgraphics;
	const sounding = on && live.length > 0;
	const pts = sounding ? live : SETS[i];
	const at = p => { const a = -Math.PI / 2 + p * Math.PI / 6; return [cx + r * Math.cos(a), cy + r * Math.sin(a)]; };
	g.set_source_rgba(1, 1, 1, 0.15);
	g.set_line_width(1);
	g.arc(cx, cy, r, 0, 2 * Math.PI);
	g.stroke();
	for (let p = 0; p < 12; p++) { const [x, y] = at(p); g.set_source_rgba(0.45, 0.45, 0.45, 1); g.arc(x, y, 1.4, 0, 2 * Math.PI); g.fill(); }
	for (let pass = 0; pass < 2; pass++) {
		pts.forEach((p, k) => { const [x, y] = at(p); if (k) g.line_to(x, y); else g.move_to(x, y); });
		g.close_path();
		g.set_source_rgba(c[0], c[1], c[2], pass ? (on ? 1 : 0.5) : (on ? 0.35 : 0.12));
		if (pass) { g.set_line_width(1.5); g.stroke(); } else g.fill();
	}
	const hot = sounding && Date.now() - liveT < 150;
	for (const p of pts) {
		const [x, y] = at(p);
		if (hot) g.set_source_rgba(1, 1, 1, 1); else g.set_source_rgba(c[0], c[1], c[2], on ? 1 : 0.5);
		g.arc(x, y, 3, 0, 2 * Math.PI);
		g.fill();
	}
}
function setBox(x, name, title, c, on) {
	txt(title, x, 17, 11, on ? c : GREY);
	cell(x, 24, 18, 20, "<", 11, false, c, () => send(name, (H[name] + SETS.length - 1) % SETS.length));
	cell(x + 20, 24, 60, 20, setName(H[name]), 12, on, c, null, name);
	cell(x + 82, 24, 18, 20, ">", 11, false, c, () => send(name, (H[name] + 1) % SETS.length));
}
function barsBox(x, name, title) {
	txt(title, x, 13, 10, GREY, true);
	cell(x - 30, 22, 18, 20, "-", 12, false, CELL, () => send(name, Math.max(0, H[name] - 1)));
	txt(H[name] ? String(H[name]) : "off", x, 36, 12, LIGHT, true);
	cell(x + 12, 22, 18, 20, "+", 12, false, CELL, () => send(name, Math.min(16, H[name] + 1)));
}
function status() {
	if (!useSets.some(v => v)) return "set chord to sets";
	if (pend >= 0) return (pend ? "away" : "home") + " at next bar";
	if (!left) return "manual";
	return (H.where ? "home" : "away") + " in " + left + (left > 1 ? " bars" : " bar");
}

function paint() {
	const [w, h] = mgraphics.size;
	const away = !!H.where;
	zones = [];
	mgraphics.select_font_face("Arial");
	rect(0, 0, w, h, [0.19, 0.19, 0.2]);
	txt("Harmony", 11, 19, 12, LIGHT);
	txt(status(), 11, 41, 11, !useSets.some(v => v) ? GREY : away ? TEAL : AMBER);

	clock(170, h / 2, 22, H.home, AMBER, !away);
	setBox(206, "home", "Home set", AMBER, !away);
	cell(326, 11, 93, 36, "Home", 14, !away || pend === 0, pend === 1 || pend === 0 && away ? AMBER.map(v => v * 0.6) : AMBER, () => send("where", 0));
	cell(423, 11, 93, 36, "Away", 14, away || pend === 1, pend === 0 || pend === 1 && !away ? TEAL.map(v => v * 0.6) : TEAL, () => send("where", 1));
	clock(552, h / 2, 22, H.away, TEAL, away);
	setBox(588, "away", "Away set", TEAL, away);

	barsBox(745, "hb", "home bars");
	barsBox(822, "ab", "away bars");
	[["Open", "open"], ["Mirror", "flip"], ["In scale", "fit"]].forEach(([l, n], k) =>
		cell(876 + k * 56, 19, 53, 20, l, 11, !!H[n], AMBER, () => send(n, H[n] ? 0 : 1)));
	const q = contrast(), twins = q < 0.02 && H.home !== H.away;
	cell(1044, 19, 53, 20, "Twins", 11, twins, TEAL, () => send("twin", 1));
	txt("Contrast between the sets", 1110, 17, 10, GREY);
	rect(1110, 26, 160, 8, CELL);
	if (q > 0.02) rect(1110, 26, Math.max(8, 160 * q), 8, AMBER);
	if (twins) txt("same intervals", 1280, 34, 11, TEAL);
	else txt((q < 0.34 ? "soft" : q < 0.67 ? "medium" : "strong") + "  " + Math.round(q * 100) + "%", 1280, 34, 11, LIGHT);
}

// ---- mouse ----
function send(name, v) { outlet(0, "h", name, v); }
function onclick(x, y) {
	dragging = null;
	const z = zones.find(q => x >= q.x && x < q.x + q.w && y >= q.y && y < q.y + q.h);
	if (!z) return;
	if (z.drag) dragging = { name: z.drag, y, v: H[z.drag] };
	else z.act();
}
function ondrag(x, y, but) {
	if (!dragging) return;
	if (!but) { dragging = null; return; }
	const v = Math.max(0, Math.min(SETS.length - 1, dragging.v + Math.round((dragging.y - y) / 8)));
	if (v !== H[dragging.name]) send(dragging.name, v);
}

// ---- messaggi del motore ----
function h(name, s, v) {
	if (s !== "set" || !(name in H)) return;
	H[name] = v;
	if (name === "where" || name === "home" || name === "away") live = [];
	mgraphics.redraw();
}
function hleft(n) { left = n; mgraphics.redraw(); }
function hpend_(v) { pend = v; mgraphics.redraw(); }
function hchord(t, ...n) {
	live = [...new Set(n.map(x => x % 12))].sort((a, b) => a - b);
	liveT = Date.now();
	mgraphics.redraw();
	off.schedule(170);
}
const off = new Task(() => mgraphics.redraw());   // spegne il bianco delle note
function list(...a) {   // <t> sets set <v>
	if (a[1] !== "sets" || a[2] !== "set" || !(a[0] >= 1 && a[0] <= 8)) return;
	useSets[a[0] - 1] = a[3];
	mgraphics.redraw();
}
function onresize() { mgraphics.redraw(); }
function anything() { if (messagename === "hpend") hpend_(arrayfromargs(arguments)[0]); }   // gli altri: ignorati

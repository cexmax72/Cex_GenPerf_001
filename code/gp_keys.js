// gp_keys.js - Cex_GenPerf_001
// Tastiera di un'ottava per l'oggetto [v8ui]: le note accese sono la scala su cui il motore
// quantizza la melodia di tutte le tracce. Un clic accende o spegne una nota.
//
// Ingresso:  <root> <12 x 0/1>        (da gp_engine.js: g keys ..., C = indice 0; anche con il selettore keys)
// Uscita:    g key <0..11>            verso gp_engine.js

autowatch = 1;
inlets = 1;
outlets = 1;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

const NAMES = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"];
const WHITE = [0, 2, 4, 5, 7, 9, 11];
const BLACK = [[1, 0], [3, 1], [6, 3], [8, 4], [10, 5]];   // nota, tasto bianco a sinistra
const ON = [0.95, 0.66, 0.12];                              // giallo dell'interfaccia (tab attivi)

let root = 0;
let mask = new Array(12).fill(1);

function geom() {
	const [w, h] = mgraphics.size;
	const ww = w / 7;
	return { w, h, ww, bw: ww * 0.62, bh: h * 0.6 };
}

function paint() {
	const g = mgraphics;
	const { w, h, ww, bw, bh } = geom();
	g.set_source_rgba(0.13, 0.13, 0.14, 1);
	g.rectangle(0, 0, w, h);
	g.fill();
	g.select_font_face("Arial");
	g.set_font_size(9);
	// bianchi
	WHITE.forEach((n, i) => {
		const x = i * ww;
		if (mask[n]) g.set_source_rgba(ON[0], ON[1], ON[2], 1);
		else g.set_source_rgba(0.82, 0.82, 0.82, 1);
		g.rectangle(x + 1, 0, ww - 2, h - 1);
		g.fill();
		g.set_source_rgba(0.15, 0.15, 0.15, 1);
		g.move_to(x + ww / 2 - 4, h - 5);
		g.show_text(NAMES[n]);
		if (n === root) dot(x + ww / 2, h - 18, [0.15, 0.15, 0.15]);
	});
	// neri
	for (const [n, left] of BLACK) {
		const x = (left + 1) * ww - bw / 2;
		if (mask[n]) g.set_source_rgba(ON[0] * 0.8, ON[1] * 0.8, ON[2] * 0.8, 1);
		else g.set_source_rgba(0.2, 0.2, 0.22, 1);
		g.rectangle(x, 0, bw, bh);
		g.fill();
		if (n === root) dot(x + bw / 2, bh - 8, [0.95, 0.95, 0.95]);
	}
}

// pallino sulla tonica
function dot(x, y, c) {
	const g = mgraphics;
	g.set_source_rgba(c[0], c[1], c[2], 1);
	g.arc(x, y, 3, 0, 2 * Math.PI);
	g.fill();
}

function onclick(x, y) {
	const { ww, bw, bh } = geom();
	let n = -1;
	if (y < bh) {
		for (const [b, left] of BLACK) {
			const bx = (left + 1) * ww - bw / 2;
			if (x >= bx && x < bx + bw) { n = b; break; }
		}
	}
	if (n < 0) n = WHITE[Math.max(0, Math.min(6, Math.floor(x / ww)))];
	outlet(0, "g", "key", n);
}

function keys(r, ...m) {
	root = r;
	if (m.length === 12) mask = m.map(v => (v ? 1 : 0));
	mgraphics.redraw();
}
// dalla patch arriva senza il selettore (route root scale keys lo toglie)
function list(r, ...m) { keys(r, ...m); }

function onresize() { mgraphics.redraw(); }

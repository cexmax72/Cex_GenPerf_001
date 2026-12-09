// gp_smpview.js - Cex_GenPerf_001
// Vista del sampler per [v8ui]: forma d'onda del buffer, fette, fetta in riproduzione,
// testina di lettura, modalità, nome del file, stato di freeze e registrazione.
//
// Ingresso (messaggi "view ..." di gp_smp.js, senza "view"):
//   buf <nome>  reload  slices <s0 s1 ... 1>  pos <0..1|-1>
//   marks <etichetta> <da> <a> ...   (a < 0 = linea singola; regioni e linee dei parametri)
//   rec <0/1>  freeze <0/1>  mode <nome>  file <nome>

autowatch = 1;
inlets = 1;
outlets = 0;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

const GREEN = [0.114, 0.620, 0.459];   // verde acqua, come i sampler nel pannello
const GREY = [0.42, 0.42, 0.42];
let COL = GREEN;
let bufName = "", peaks = [], cuts = [], mk = [], ppos = -1, recOn = 0, frz = 0, modeName = "", fileName = "";
const recTask = new Task(() => reload(), this);
recTask.interval = 250;

function buf(n) { bufName = String(n); reload(); }

// massimo assoluto su NP blocchi; paint() li adatta alla larghezza
const NP = 1024;
function reload() {
	peaks = [];
	if (bufName) {
		const b = new Buffer(bufName);
		const N = b.framecount();
		if (N > 0) {
			const x = b.peek(1, 0, N);
			const step = N / NP;
			for (let c = 0; c < NP; c++) {
				let m = 0;
				const a = Math.floor(c * step), e = Math.min(N, Math.floor((c + 1) * step) + 1);
				for (let i = a; i < e; i += Math.max(1, Math.floor((e - a) / 64))) m = Math.max(m, Math.abs(x[i]));
				peaks.push(m);
			}
		}
	}
	mgraphics.redraw();
}

function slices(...s) { cuts = s; mgraphics.redraw(); }
function marks(...m) {
	mk = [];
	for (let i = 0; i + 2 < m.length; i += 3) mk.push([String(m[i]), m[i + 1], m[i + 2]]);
	mgraphics.redraw();
}
function pos(p) { ppos = p; mgraphics.redraw(); }
function rec(v) {
	recOn = v ? 1 : 0;
	if (recOn) recTask.repeat(); else recTask.cancel();
	mgraphics.redraw();
}
function freeze(v) { frz = v ? 1 : 0; mgraphics.redraw(); }
// motore spento (traccia sul MIDI esterno): forma d'onda in grigio
function dim(v) { COL = v ? GREY : GREEN; mgraphics.redraw(); }
function mode(n) { modeName = String(n); mgraphics.redraw(); }
function file(...n) { fileName = n.join(" "); mgraphics.redraw(); }

function paint() {
	const g = mgraphics;
	const [w, h] = g.size;
	g.set_source_rgba(0.1, 0.1, 0.11, 1);
	g.rectangle_rounded(0, 0, w, h, 6, 6);
	g.fill();
	const top = 16, bh = h - top - 4, mid = top + bh / 2;

	// regioni dei parametri (sotto la forma d'onda)
	const c01 = v => Math.max(0, Math.min(1, v));
	const regs = mk.filter(m => m[2] >= 0);
	regs.forEach((m, i) => {
		const x0 = c01(m[1]) * w, x1 = c01(m[2]) * w;
		g.set_source_rgba(1, 1, 1, i === regs.length - 1 ? 0.13 : 0.06);
		g.rectangle(x0, top, Math.max(1, x1 - x0), bh);
		g.fill();
	});
	// forma d'onda
	g.set_source_rgba(COL[0], COL[1], COL[2], recOn ? 0.5 : 0.9);
	if (peaks.length) {
		for (let c = 0; c < w; c++) {
			const p = peaks[Math.min(peaks.length - 1, Math.floor(c * peaks.length / w))];
			const a = Math.max(0.5, p * bh / 2);
			g.rectangle(c, mid - a, 1, a * 2);
		}
	}
	g.fill();
	// fette
	g.set_source_rgba(1, 1, 1, 0.35);
	g.set_line_width(1);
	for (let i = 1; i < cuts.length - 1; i++) {
		const x = Math.round(cuts[i] * w) + 0.5;
		g.move_to(x, top);
		g.line_to(x, top + bh);
	}
	g.stroke();
	// bordi ed etichette delle regioni, linee dei parametri
	g.set_font_size(9);
	let ly = top + bh - 3;
	for (const [lab, a, b] of mk) {
		const x0 = c01(a) * w;
		if (b >= 0) {
			const x1 = c01(b) * w;
			g.set_source_rgba(1, 1, 1, 0.45);
			g.set_line_width(1);
			g.move_to(x0 + 0.5, top); g.line_to(x0 + 0.5, top + bh);
			g.move_to(x1 - 0.5, top); g.line_to(x1 - 0.5, top + bh);
			g.stroke();
			if (lab) { g.set_source_rgba(1, 1, 1, 0.8); g.move_to(Math.min(x0 + 3, w - 50), ly); g.show_text(lab); ly -= 10; }
		} else {
			g.set_source_rgba(0.98, 0.75, 0.3, 1);
			g.set_line_width(1.5);
			g.move_to(x0, top); g.line_to(x0, top + bh);
			g.stroke();
			g.move_to(Math.min(x0 + 3, w - 30), top + 9);
			g.show_text(lab);
		}
	}
	// testina
	if (ppos >= 0) {
		g.set_source_rgba(frz ? 0.55 : 1, frz ? 0.8 : 1, 1, 0.95);
		g.set_line_width(frz ? 3 : 1.5);
		const x = ppos * w;
		g.move_to(x, top);
		g.line_to(x, top + bh);
		g.stroke();
	}
	// testo: modalità e file
	g.select_font_face("Arial");
	g.set_font_size(10);
	g.set_source_rgba(COL[0], COL[1], COL[2], 1);
	g.move_to(6, 12);
	g.show_text(modeName.toUpperCase());
	g.set_source_rgba(0.75, 0.75, 0.75, 1);
	const fw = g.text_measure(fileName)[0];
	g.move_to(Math.max(90, w - fw - 6), 12);
	g.show_text(fileName);
	// stati
	let bx = 80;
	if (frz) { badge(g, bx, "FREEZE", [0.55, 0.8, 1]); bx += 52; }
	if (recOn) badge(g, bx, "REC", [0.89, 0.29, 0.29]);
}

function badge(g, x, t, c) {
	const tw = g.text_measure(t)[0] + 8;
	g.set_source_rgba(c[0], c[1], c[2], 1);
	g.rectangle_rounded(x, 2, tw, 12, 3, 3);
	g.fill();
	g.set_source_rgba(0.1, 0.1, 0.11, 1);
	g.move_to(x + 4, 11.5);
	g.show_text(t);
}

function onresize() { mgraphics.redraw(); }
function list() {}
function anything() {}

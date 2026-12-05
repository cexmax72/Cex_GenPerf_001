// genera_patch.js - Cex_GenPerf_001
// Genera la patch principale e le abstraction delle voci in ../patchers.
// Uso:  node genera_patch.js
// ATTENZIONE: sovrascrive i file .maxpat elencati in fondo. Se modifichi una patch
// a mano in Max, non rilanciare lo script (o porta le modifiche qui).
'use strict';
const fs = require('fs');
const path = require('path');

const OUTDIR = path.resolve(__dirname, '..', 'patchers');

// ---------- inlet/outlet degli oggetti usati ----------
function io(text) {
	const w = text.trim().split(/\s+/);
	const c = w[0];
	const nargs = w.length - 1;
	const S = 'signal';
	const tab = {
		'route': [2, nargs + 1],
		'v8': [1, 2],
		'metro': [2, 1], 'loadbang': [1, 1], 'prepend': [1, 1], 'mtof': [1, 1],
		't': [1, nargs], 'trigger': [1, nargs],
		'pack': [Math.max(1, nargs), 1], 'unpack': [1, Math.max(1, nargs)],
		'delay': [2, 1], 'f': [2, 1], '*': [2, 1], 'scale': [6, 1],
		'buffer~': [1, 2], 'patcherargs': [1, 2],
		'sig~': [1, 1, [S]], 'line~': [2, 2, [S, 'bang']], 'saw~': [2, 1, [S]], 'rect~': [3, 1, [S]],
		'cycle~': [2, 1, [S]], 'lores~': [3, 1, [S]], '*~': [2, 1, [S]], 'noise~': [1, 1, [S]],
		'svf~': [3, 4, [S, S, S, S]], 'tanh~': [1, 1, [S]], 'groove~': [3, 2, [S, S]], 'send~': [1, 0],
		'gp.synth~': [1, 1, [S]], 'gp.kick~': [1, 1, [S]], 'gp.snare~': [1, 1, [S]], 'gp.hat~': [1, 1, [S]],
		'gp.sampler~': [1, 1, [S]], 'gp.cv~': [1, 0]
	};
	if (c === 'expr') {
		let n = 1;
		for (const m of text.matchAll(/\$[fi](\d+)/g)) n = Math.max(n, +m[1]);
		return [n, 1, ['']];
	}
	const r = tab[c];
	if (!r) throw new Error('oggetto sconosciuto nel generatore: ' + c);
	const types = r[2] || new Array(r[1]).fill('');
	return [r[0], r[1], types];
}

// ---------- costruttore di patcher ----------
class Patcher {
	constructor(rect, opts = {}) {
		this.rect = rect; this.opts = opts;
		this.boxes = []; this.lines = []; this.n = 0;
	}
	add(box, pres) {
		box.id = 'obj-' + (++this.n);
		if (pres) { box.presentation = 1; box.presentation_rect = pres; }
		this.boxes.push({ box });
		return box.id;
	}
	obj(text, x, y, pres) {
		const [ni, no, types] = io(text);
		return this.add({ maxclass: 'newobj', text, numinlets: ni, numoutlets: no, outlettype: types,
			patching_rect: [x, y, Math.max(40, text.length * 7 + 12), 22] }, pres);
	}
	msg(text, x, y, pres) {
		return this.add({ maxclass: 'message', text, numinlets: 2, numoutlets: 1, outlettype: [''],
			patching_rect: [x, y, Math.max(30, text.length * 7 + 14), 22] }, pres);
	}
	comment(text, x, y, w = 200, pres, extra = {}) {
		return this.add(Object.assign({ maxclass: 'comment', text, numinlets: 1, numoutlets: 0,
			patching_rect: [x, y, w, 20] }, extra), pres);
	}
	num(x, y, min, max, pres) {
		const b = { maxclass: 'number', numinlets: 1, numoutlets: 2, outlettype: ['', 'bang'],
			parameter_enable: 0, patching_rect: [x, y, 45, 22] };
		if (min !== undefined) b.minimum = min;
		if (max !== undefined) b.maximum = max;
		return this.add(b, pres);
	}
	flonum(x, y, min, max, pres) {
		return this.add({ maxclass: 'flonum', numinlets: 1, numoutlets: 2, outlettype: ['', 'bang'],
			parameter_enable: 0, format: 6, minimum: min, maximum: max, patching_rect: [x, y, 50, 22] }, pres);
	}
	toggle(x, y, pres) {
		return this.add({ maxclass: 'toggle', numinlets: 1, numoutlets: 1, outlettype: ['int'],
			parameter_enable: 0, patching_rect: [x, y, 24, 24] }, pres);
	}
	button(x, y, pres) {
		return this.add({ maxclass: 'button', numinlets: 1, numoutlets: 1, outlettype: ['bang'],
			parameter_enable: 0, patching_rect: [x, y, 24, 24] }, pres);
	}
	inlet(x, y, comment) {
		return this.add({ maxclass: 'inlet', numinlets: 0, numoutlets: 1, outlettype: [''],
			comment: comment || '', patching_rect: [x, y, 30, 30] });
	}
	outlet(x, y, comment) {
		return this.add({ maxclass: 'outlet', numinlets: 1, numoutlets: 0,
			comment: comment || '', patching_rect: [x, y, 30, 30] });
	}
	ezdac(x, y, pres) {
		return this.add({ maxclass: 'ezdac~', numinlets: 2, numoutlets: 0, patching_rect: [x, y, 45, 45] }, pres);
	}
	link(a, ao, b, bi) {
		this.lines.push({ patchline: { source: [a, ao], destination: [b, bi] } });
	}
	toJSON() {
		const p = {
			fileversion: 1,
			appversion: { major: 9, minor: 0, revision: 0, architecture: 'x64', modernui: 1 },
			classnamespace: 'box',
			rect: this.rect,
			default_fontsize: 12.0,
			gridsize: [15.0, 15.0],
			boxes: this.boxes,
			lines: this.lines
		};
		if (this.opts.presentation) p.openinpresentation = 1;
		return { patcher: p };
	}
	save(name) {
		const f = path.join(OUTDIR, name);
		fs.writeFileSync(f, JSON.stringify(this.toJSON(), null, '\t') + '\n', 'utf8');
		console.log('scritto', f);
	}
}

// ---------- voci (abstraction) ----------
// Tutte le voci ricevono i messaggi del motore senza il numero di traccia:
//   note <n>   |   gate <vel> <ms>   |   mod <0..1>

function header(P, title, desc) {
	P.comment(title, 20, 10, 400, undefined, { fontsize: 16.0 });
	P.comment(desc, 20, 32, 600);
}

function synth() {
	const P = new Patcher([120, 120, 760, 520]);
	header(P, 'gp.synth~', 'Voce synth: saw + sub quadra, filtro lores~ con cutoff dalla mod, inviluppo dal gate.');
	const inl = P.inlet(20, 60, 'note / gate / mod');
	const rt = P.obj('route note gate mod', 20, 100);
	P.link(inl, 0, rt, 0);
	// pitch con glide
	const mt = P.obj('mtof', 20, 140);
	const gl = P.msg('$1 30', 20, 170);
	const ln = P.obj('line~', 20, 200);
	const saw = P.obj('saw~', 20, 240);
	const half = P.obj('*~ 0.5', 100, 240);
	const sub = P.obj('rect~', 100, 270);
	P.link(rt, 0, mt, 0); P.link(mt, 0, gl, 0); P.link(gl, 0, ln, 0);
	P.link(ln, 0, saw, 0); P.link(ln, 0, half, 0); P.link(half, 0, sub, 0);
	// filtro
	const lp = P.obj('lores~ 1200 0.6', 20, 310);
	P.link(saw, 0, lp, 0); P.link(sub, 0, lp, 0);
	const sc = P.obj('scale 0. 1. 200. 6000.', 300, 140);
	const cm = P.msg('$1 20', 300, 170);
	const cl = P.obj('line~', 300, 200);
	P.link(rt, 2, sc, 0); P.link(sc, 0, cm, 0); P.link(cm, 0, cl, 0); P.link(cl, 0, lp, 1);
	// inviluppo: attacco 5 ms, tiene per la durata del gate, rilascio 200 ms
	const env = P.msg('$1 5 $1 $2 0 200', 160, 140);
	const el = P.obj('line~', 160, 200);
	P.link(rt, 1, env, 0); P.link(env, 0, el, 0);
	const vca = P.obj('*~', 20, 350);
	const lvl = P.obj('*~ 0.4', 20, 380);
	const out = P.outlet(20, 420, 'audio');
	P.link(lp, 0, vca, 0); P.link(el, 0, vca, 1); P.link(vca, 0, lvl, 0); P.link(lvl, 0, out, 0);
	P.comment('mod = cutoff 200..6000 Hz', 300, 230, 200);
	return P;
}

function kick() {
	const P = new Patcher([140, 140, 700, 520]);
	header(P, 'gp.kick~', 'Kick sintetizzato: sinusoide con inviluppo di pitch, saturazione tanh~. mod = decay.');
	const inl = P.inlet(20, 60, 'note / gate / mod');
	const rt = P.obj('route note gate mod', 20, 100);
	P.link(inl, 0, rt, 0);
	const mt = P.obj('mtof', 20, 140);
	const base = P.obj('sig~', 20, 170);
	P.link(rt, 0, mt, 0); P.link(mt, 0, base, 0);
	const up = P.obj('unpack f f', 160, 140);
	const tr = P.obj('t b f', 160, 170);
	const penv = P.msg('4, 1 40', 160, 210);
	const pl = P.obj('line~', 160, 240);
	P.link(rt, 1, up, 0); P.link(up, 0, tr, 0); P.link(tr, 0, penv, 0); P.link(penv, 0, pl, 0);
	const fm = P.obj('*~', 160, 280);
	P.link(pl, 0, fm, 0); P.link(base, 0, fm, 1);
	const osc = P.obj('cycle~', 160, 310);
	P.link(fm, 0, osc, 0);
	const pk = P.obj('pack f 300.', 300, 210);
	const aenv = P.msg('$1, 0 $2', 300, 240);
	const al = P.obj('line~', 300, 270);
	P.link(tr, 1, pk, 0); P.link(pk, 0, aenv, 0); P.link(aenv, 0, al, 0);
	const sc = P.obj('scale 0. 1. 120. 900.', 420, 140);
	P.link(rt, 2, sc, 0); P.link(sc, 0, pk, 1);
	const vca = P.obj('*~', 160, 350);
	const drv = P.obj('*~ 1.5', 160, 380);
	const sat = P.obj('tanh~', 160, 410);
	const lvl = P.obj('*~ 0.7', 160, 440);
	const out = P.outlet(160, 480, 'audio');
	P.link(osc, 0, vca, 0); P.link(al, 0, vca, 1); P.link(vca, 0, drv, 0);
	P.link(drv, 0, sat, 0); P.link(sat, 0, lvl, 0); P.link(lvl, 0, out, 0);
	return P;
}

function snare() {
	const P = new Patcher([160, 160, 700, 520]);
	header(P, 'gp.snare~', 'Snare sintetizzato: tono (cycle~) + rumore passa-alto (svf~). mod = decay del rumore.');
	const inl = P.inlet(20, 60, 'note / gate / mod');
	const rt = P.obj('route note gate mod', 20, 100);
	P.link(inl, 0, rt, 0);
	const mt = P.obj('mtof', 20, 140);
	const osc = P.obj('cycle~', 20, 170);
	P.link(rt, 0, mt, 0); P.link(mt, 0, osc, 0);
	const up = P.obj('unpack f f', 160, 140);
	const tr = P.obj('t f f', 160, 170);
	P.link(rt, 1, up, 0); P.link(up, 0, tr, 0);
	const tenv = P.msg('$1, 0 80', 160, 210);
	const tl = P.obj('line~', 160, 240);
	P.link(tr, 0, tenv, 0); P.link(tenv, 0, tl, 0);
	const tv = P.obj('*~', 20, 280);
	P.link(osc, 0, tv, 0); P.link(tl, 0, tv, 1);
	const pk = P.obj('pack f 180.', 300, 210);
	const nenv = P.msg('$1, 0 $2', 300, 240);
	const nl = P.obj('line~', 300, 270);
	P.link(tr, 1, pk, 0); P.link(pk, 0, nenv, 0); P.link(nenv, 0, nl, 0);
	const sc = P.obj('scale 0. 1. 80. 400.', 420, 140);
	P.link(rt, 2, sc, 0); P.link(sc, 0, pk, 1);
	const nz = P.obj('noise~', 440, 270);
	const hp = P.obj('svf~ 1800 0.4', 440, 300);
	const nv = P.obj('*~', 300, 340);
	P.link(nz, 0, hp, 0); P.link(hp, 1, nv, 0); P.link(nl, 0, nv, 1);
	const lvl = P.obj('*~ 0.5', 160, 380);
	const out = P.outlet(160, 420, 'audio');
	P.link(tv, 0, lvl, 0); P.link(nv, 0, lvl, 0); P.link(lvl, 0, out, 0);
	return P;
}

function hat() {
	const P = new Patcher([180, 180, 700, 480]);
	header(P, 'gp.hat~', 'Hihat sintetizzato: rumore passa-alto. note = cutoff, mod = decay (chiuso/aperto).');
	const inl = P.inlet(20, 60, 'note / gate / mod');
	const rt = P.obj('route note gate mod', 20, 100);
	P.link(inl, 0, rt, 0);
	const nsc = P.obj('scale 0 127 2000. 10000.', 20, 140);
	P.link(rt, 0, nsc, 0);
	const nz = P.obj('noise~', 20, 180);
	const hp = P.obj('svf~ 8000 0.5', 20, 210);
	P.link(nz, 0, hp, 0); P.link(nsc, 0, hp, 1);
	const up = P.obj('unpack f f', 200, 140);
	const pk = P.obj('pack f 60.', 200, 170);
	const env = P.msg('$1, 0 $2', 200, 200);
	const el = P.obj('line~', 200, 230);
	P.link(rt, 1, up, 0); P.link(up, 0, pk, 0); P.link(pk, 0, env, 0); P.link(env, 0, el, 0);
	const sc = P.obj('scale 0. 1. 20. 300.', 360, 140);
	P.link(rt, 2, sc, 0); P.link(sc, 0, pk, 1);
	const vca = P.obj('*~', 20, 270);
	const lvl = P.obj('*~ 0.4', 20, 300);
	const out = P.outlet(20, 340, 'audio');
	P.link(hp, 1, vca, 0); P.link(el, 0, vca, 1); P.link(vca, 0, lvl, 0); P.link(lvl, 0, out, 0);
	return P;
}

function sampler() {
	const P = new Patcher([200, 200, 760, 520]);
	header(P, 'gp.sampler~ <file>', 'Drum sampler: groove~ su buffer~ locale. note = pitch (60 = originale), mod = punto di partenza (0..300 ms).');
	P.comment('Ogni altro messaggio va al buffer~: "replace" apre la scelta del file, "replace nome.wav" lo carica.', 20, 50, 650);
	const inl = P.inlet(20, 80, 'note / gate / mod / replace');
	const rt = P.obj('route note gate mod', 20, 120);
	P.link(inl, 0, rt, 0);
	const buf = P.obj('buffer~ #0buf', 480, 200);
	// file iniziale: argomento dell'abstraction, oppure snare.aiff se la patch è aperta da sola
	const pa = P.obj('patcherargs snare.aiff', 480, 140);
	const rep = P.obj('prepend replace', 480, 170);
	P.link(pa, 0, rep, 0); P.link(rep, 0, buf, 0);
	P.link(rt, 3, buf, 0);
	const ex = P.obj('expr exp(($f1-60.)*0.057762265)', 20, 160);
	const rate = P.obj('sig~ 1.', 20, 190);
	P.link(rt, 0, ex, 0); P.link(ex, 0, rate, 0);
	const tr = P.obj('t l b', 250, 160);
	const start = P.obj('f', 250, 200);
	const ofs = P.obj('* 300.', 340, 160);
	P.link(rt, 1, tr, 0); P.link(tr, 1, start, 0);
	P.link(rt, 2, ofs, 0); P.link(ofs, 0, start, 1);
	const gr = P.obj('groove~ #0buf 1', 20, 240);
	P.link(rate, 0, gr, 0); P.link(start, 0, gr, 0);
	const env = P.msg('$1 1 $1 $2 0 250', 160, 240);
	const el = P.obj('line~', 160, 270);
	P.link(tr, 0, env, 0); P.link(env, 0, el, 0);
	const vca = P.obj('*~', 20, 310);
	const lvl = P.obj('*~ 0.8', 20, 340);
	const out = P.outlet(20, 380, 'audio');
	P.link(gr, 0, vca, 0); P.link(el, 0, vca, 1); P.link(vca, 0, lvl, 0); P.link(lvl, 0, out, 0);
	return P;
}

function cv() {
	const P = new Patcher([220, 220, 700, 440]);
	header(P, 'gp.cv~ <traccia>', 'Converte nota/gate/mod in segnali CV: send~ gp.cv.<t>.pitch / .gate / .mod');
	P.comment('pitch = (nota - 36) / 120  ->  0.1 per ottava (1 V/oct su interfaccia DC-coupled tipo ES-8 a +/-10 V)', 20, 50, 640);
	const inl = P.inlet(20, 80, 'note / gate / mod');
	const rt = P.obj('route note gate mod', 20, 120);
	P.link(inl, 0, rt, 0);
	const ex = P.obj('expr ($f1-36.)/120.', 20, 160);
	const ps = P.obj('sig~', 20, 190);
	const pse = P.obj('send~ gp.cv.#1.pitch', 20, 220);
	P.link(rt, 0, ex, 0); P.link(ex, 0, ps, 0); P.link(ps, 0, pse, 0);
	const up = P.obj('unpack f f', 200, 160);
	const tb = P.obj('t b b', 200, 190);
	const dl = P.obj('delay', 200, 230);
	const on = P.msg('1', 260, 230);
	const off = P.msg('0', 200, 260);
	const gs = P.obj('sig~', 230, 290);
	const gse = P.obj('send~ gp.cv.#1.gate', 230, 320);
	P.link(rt, 1, up, 0); P.link(up, 1, dl, 1); P.link(up, 0, tb, 0);
	P.link(tb, 1, on, 0); P.link(tb, 0, dl, 0); P.link(dl, 0, off, 0);
	P.link(on, 0, gs, 0); P.link(off, 0, gs, 0); P.link(gs, 0, gse, 0);
	const ms = P.obj('sig~', 420, 160);
	const mse = P.obj('send~ gp.cv.#1.mod', 420, 190);
	P.link(rt, 2, ms, 0); P.link(ms, 0, mse, 0);
	return P;
}

// ---------- patch principale ----------
const TRACKS = [
	['1 synth basso', 'gp.synth~'],
	['2 synth lead', 'gp.synth~'],
	['3 synth arp', 'gp.synth~'],
	['4 kick', 'gp.kick~'],
	['5 snare', 'gp.snare~'],
	['6 hihat', 'gp.hat~'],
	['7 sampler A', 'gp.sampler~ snare.aiff'],
	['8 sampler B', 'gp.sampler~ cym.aiff']
];
const PARAMS = [
	['len', 1, 32], ['hits', 0, 32], ['rot', 0, 31], ['prob', 0, 100], ['div', 1, 16], ['gate', 1, 100],
	['loop', 2, 16], ['lock', 0, 100], ['oct', 0, 9], ['range', 0, 24], ['mod', 0, 4], ['rate', 1, 64], ['mute', 0, 1]
];

function main() {
	const P = new Patcher([60, 60, 1280, 780], { presentation: true });
	P.comment('Cex_GenPerf_001', 20, 10, 400, [10, 8, 300, 29], { fontsize: 20.0 });
	P.comment('Sequencer generativo: 8 tracce x (pitch CV + gate + mod CV)', 20, 38, 450, [10, 36, 450, 20]);

	// trasporto
	const play = P.toggle(20, 90, [10, 70, 24, 24]);
	P.comment('Play', 20, 68, 40, [36, 72, 40, 20]);
	const tempo = P.num(60, 90, 20, 300, [80, 70, 50, 22]);
	P.comment('BPM', 112, 90, 40, [132, 72, 40, 20]);
	const reset = P.msg('reset', 160, 90, [175, 70, 45, 22]);
	const dump = P.msg('dump', 220, 90);
	const ex = P.obj('expr 15000./$f1', 60, 125);
	const metro = P.obj('metro 125', 20, 160);
	const st = P.obj('prepend steptime', 160, 160);
	P.link(play, 0, metro, 0); P.link(tempo, 0, ex, 0); P.link(ex, 0, metro, 1); P.link(ex, 0, st, 0);

	// tonalità
	P.comment('Root', 20, 195, 40, [240, 72, 40, 20]);
	const root = P.num(20, 215, 0, 11, [278, 70, 40, 22]);
	const rootm = P.msg('g root $1', 20, 245);
	P.comment('Scala', 120, 195, 40, [330, 72, 45, 20]);
	const scale = P.num(120, 215, 0, 8, [372, 70, 40, 22]);
	const scalem = P.msg('g scale $1', 120, 245);
	P.comment('scale: 0 crom, 1 magg, 2 min, 3 dor, 4 frig, 5 penta M, 6 penta m, 7 min arm, 8 esaton.',
		220, 215, 330, [420, 64, 360, 34]);
	P.link(root, 0, rootm, 0); P.link(scale, 0, scalem, 0);

	// motore
	const eng = P.obj('v8 gp_engine.js', 20, 290);
	for (const m of [metro, st, reset, dump, rootm, scalem]) P.link(m, 0, eng, 0);

	// inizializzazione
	const lb = P.obj('loadbang', 300, 20);
	const lbt = P.obj('t b b b', 300, 50);
	const bpm = P.msg('120', 380, 80);
	const mvol = P.msg('0.5', 420, 80);
	P.link(lb, 0, lbt, 0); P.link(lbt, 2, bpm, 0); P.link(lbt, 0, dump, 0);
	P.link(bpm, 0, tempo, 0);

	// eventi -> voci + CV
	const rev = P.obj('route 1 2 3 4 5 6 7 8', 20, 340);
	P.link(eng, 0, rev, 0);
	const master = P.obj('*~ 0.5', 20, 600);
	const mfl = P.flonum(120, 580, 0, 1, [1010, 70, 50, 22]);
	P.comment('Master', 120, 560, 60, [1010, 48, 60, 20]);
	P.link(lbt, 1, mvol, 0); P.link(mvol, 0, mfl, 0); P.link(mfl, 0, master, 1);
	const dac = P.ezdac(20, 640, [950, 55, 45, 45]);
	P.comment('Audio on/off', 70, 652, 100);
	P.link(master, 0, dac, 0); P.link(master, 0, dac, 1);

	const leds = [];
	TRACKS.forEach(([label, voice], i) => {
		const x = 20 + i * 150;
		const v = P.obj(voice, x, 400);
		P.link(rev, i, v, 0);
		const g = P.obj('*~ 0.25', x, 430);
		P.link(v, 0, g, 0); P.link(g, 0, master, 0);
		const c = P.obj('gp.cv~ ' + (i + 1), x, 470);
		P.link(rev, i, c, 0);
		const rg = P.obj('route gate', x, 500);
		P.link(rev, i, rg, 0);
		const led = P.button(x, 530, [890, 125 + i * 30, 22, 22]);
		P.link(rg, 0, led, 0);
		leds.push(led);
		if (voice.startsWith('gp.sampler~')) {
			const rp = P.msg('replace', x + 80, 370, [920, 125 + i * 30, 60, 22]);
			P.link(rp, 0, v, 0);
		}
	});
	P.comment('sampler: "replace" sceglie il file', 1100, 370, 220, [985, 125 + 6 * 30, 220, 20]);

	// griglia parametri (patching: sotto; presentation: tabella)
	const urt = P.obj('route 1 2 3 4 5 6 7 8 g', 20, 700);
	P.link(eng, 1, urt, 0);
	const grt = P.obj('route root scale', 300, 700);
	P.link(urt, 8, grt, 0);
	P.link(grt, 0, root, 0); P.link(grt, 1, scale, 0);

	const gx = 20, gy = 780, colw = 75, rowh = 70, px0 = 120, pcol = 55, py0 = 125;
	PARAMS.forEach(([name], c) => {
		P.comment(name, gx + 90 + c * colw, gy - 25, 60, [px0 + c * pcol, py0 - 24, 50, 20]);
	});
	P.comment('rnd', gx, gy - 25, 40, [px0 + PARAMS.length * pcol, py0 - 24, 40, 20]);
	P.comment('gate (led)', gx + 90 + PARAMS.length * colw + 10, gy - 25, 80, [880, py0 - 24, 40, 20]);

	TRACKS.forEach(([label], i) => {
		const t = i + 1;
		const y = gy + i * rowh;
		P.comment(label, gx, y, 90, [10, py0 + i * 30, 100, 20]);
		const rnd = P.msg('rnd ' + t, gx, y + 25, [px0 + PARAMS.length * pcol, py0 + i * 30, 45, 22]);
		P.link(rnd, 0, eng, 0);
		const prt = P.obj('route ' + PARAMS.map(p => p[0]).join(' '), gx + 90 + PARAMS.length * colw + 10, y);
		P.link(urt, i, prt, 0);
		PARAMS.forEach(([name, lo, hi], c) => {
			const x = gx + 90 + c * colw;
			const pres = [px0 + c * pcol, py0 + i * 30, 45, 22];
			const ui = name === 'mute' ? P.toggle(x, y, [pres[0] + 10, pres[1], 22, 22]) : P.num(x, y, lo, hi, pres);
			const m = P.msg('p ' + t + ' ' + name + ' $1', x, y + 30);
			P.link(ui, 0, m, 0); P.link(m, 0, eng, 0);
			P.link(prt, c, ui, 0);
		});
	});

	P.comment('mod: 0 S&H, 1 random lento, 2 LFO, 3 rampa, 4 inviluppo  |  gate in % del passo  |  lock 100 = melodia in loop',
		gx, gy + 8 * rowh + 10, 700, [10, py0 + 8 * 30 + 8, 760, 20]);
	P.comment('CV: [receive~ gp.cv.<t>.pitch|gate|mod]  ->  [dac~ N] su interfaccia DC-coupled', gx, gy + 8 * rowh + 35, 600,
		[10, py0 + 8 * 30 + 30, 600, 20]);
	return P;
}

synth().save('gp.synth~.maxpat');
kick().save('gp.kick~.maxpat');
snare().save('gp.snare~.maxpat');
hat().save('gp.hat~.maxpat');
sampler().save('gp.sampler~.maxpat');
cv().save('gp.cv~.maxpat');
main().save('Cex_GenPerf_001.maxpat');

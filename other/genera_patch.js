// genera_patch.js - Cex_GenPerf_001
// Genera la patch principale e le abstraction delle voci in ../patchers.
// Uso:  node genera_patch.js
// ATTENZIONE: sovrascrive i file .maxpat elencati in fondo. Se modifichi una patch
// a mano in Max, non rilanciare lo script (o porta le modifiche qui).
'use strict';
const fs = require('fs');
const path = require('path');

const OUTDIR = path.resolve(__dirname, '..', 'patchers');
const { SOUNDS, KIND } = require('./gp_sounds_def.js');

// ---------- inlet/outlet degli oggetti usati ----------
function io(text) {
	const w = text.trim().split(/\s+/);
	const c = w[0];
	const nargs = w.length - 1;
	const S = 'signal';
	const tab = {
		'route': [2, nargs + 1],
		'v8': [1, 2],
		'metro': [2, 1], 'loadbang': [1, 1], 'closebang': [1, 1], 'prepend': [1, 1], 'mtof': [1, 1],
		't': [1, nargs], 'trigger': [1, nargs],
		'pack': [Math.max(1, nargs), 1], 'unpack': [1, Math.max(1, nargs)],
		'delay': [2, 1], 'f': [2, 1], '*': [2, 1], '+': [2, 1], 'scale': [6, 1],
		'buffer~': [1, 2], 'midiin': [1, 1], 'midiout': [1, 0], 'info~': [1, 10], 'zl.slice': [2, 2], 'clip': [3, 1], 'patcherargs': [1, 2],
		'sig~': [1, 1, [S]], 'line~': [2, 2, [S, 'bang']], 'saw~': [2, 1, [S]], 'rect~': [3, 1, [S]],
		'cycle~': [2, 1, [S]], 'lores~': [3, 1, [S]], '*~': [2, 1, [S]], 'noise~': [1, 1, [S]],
		'svf~': [3, 4, [S, S, S, S]], 'tanh~': [1, 1, [S]], 'groove~': [3, 2, [S, S]], 'send~': [1, 0],
		'gp.synth~': [1, 1, [S]], 'gp.poly~': [1, 1, [S]], 'gp.kick~': [1, 1, [S]], 'gp.snare~': [1, 1, [S]], 'gp.hat~': [1, 1, [S]],
		'gp.smp~': [1, 2, [S, '']], 'gp.cv~': [1, 0],
		'gen~': [1, 3, [S, S, S]], 'snapshot~': [2, 1], 'selector~': [3, 1, [S]], 'adc~': [1, 1, [S]],
		'receive~': [1, 1, [S]], 'opendialog': [1, 2],
		'mc.gen~': [1, 1, ['multichannelsignal']], 'mc.mixdown~': [2, 1, ['multichannelsignal']],
		'play~': [1, 2, [S, 'bang']], 'key': [0, 4], 'node.script': [1, 2],
		'counter': [5, 4], 'pak': [Math.max(1, nargs), 1], 'sel': [1, nargs + 1], 'thispatcher': [1, 2], 'dac~': [1, 0], '>': [2, 1], 'maximum': [2, 1],
		'gate': [2, 1], 'rtin': [1, 1], 'midiinfo': [2, 1], '==': [2, 1]
	};
	if (c === 'gen~') return text.includes('gp_smp') ? [1, 3, [S, S, S]] : [1, 1, [S]];
	if (c === 'expr') {
		let n = 1;
		for (const m of text.matchAll(/\$[fi](\d+)/g)) n = Math.max(n, +m[1]);
		return [n, 1, ['']];
	}
	if (c === 'v8' && text.includes('gp_launchpad')) return [2, 3, ['', '', '']];
	if (c === 'v8' && text.includes('gp_roto')) return [2, 3, ['', '', '']];
	if (c === 'v8' && text.includes('gp_sound')) return [1, 2, ['', '']];
	if (c === 'v8' && text.includes('gp_phase')) return [1, 1, ['']];
	if (c === 'v8' && text.includes('gp_poly')) return [1, 2, ['', '']];
	if (c === 'v8' && text.includes('gp_midi')) return [2, 7, new Array(7).fill('')];
	if (c === 'v8' && text.includes('gp_smp')) return [3, 6, new Array(6).fill('')];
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
	v8ui(file, outs, rect, pres) {
		return this.add({ maxclass: 'v8ui', filename: file, numinlets: 1, numoutlets: outs,
			outlettype: new Array(outs).fill(''), parameter_enable: 0, patching_rect: rect,
			textfile: { filename: file, flags: 0, embed: 0, autowatch: 1 } }, pres);
	}
	// live.dial: type 1 = intero, 0 = float. init = valore iniziale (facoltativo)
	// unit = parameter_unitstyle (2 ms, 3 Hz, 4 dB, 7 semitoni), exp = parameter_exponent, hidden = nascosto in esecuzione
	dial(name, short, min, max, x, y, pres, opts = {}) {
		const type = opts.float ? 0 : 1;
		const valueof = { parameter_longname: name, parameter_shortname: short, parameter_type: type,
			parameter_mmin: min, parameter_mmax: max, parameter_unitstyle: opts.unit !== undefined ? opts.unit : (opts.float ? 1 : 0),
			parameter_modmode: 0 };
		if (opts.exp) valueof.parameter_exponent = opts.exp;
		if (opts.init !== undefined) { valueof.parameter_initial_enable = 1; valueof.parameter_initial = [opts.init]; }
		if (opts.enum) { valueof.parameter_type = 2; valueof.parameter_enum = opts.enum; valueof.parameter_mmax = opts.enum.length - 1; valueof.parameter_unitstyle = 9; }
		const b = { maxclass: 'live.dial', numinlets: 1, numoutlets: 2, outlettype: ['', 'float'],
			parameter_enable: 1, patching_rect: [x, y, 44, 48], varname: name,
			saved_attribute_attributes: { valueof } };
		if (opts.color) { b.activedialcolor = opts.color; b.activeneedlecolor = opts.color; }
		if (opts.hidden) b.hidden = 1;
		return this.add(b, pres);
	}
	// live.gain~ orizzontale (mono o stereo), in dB
	gain(name, short, x, y, pres, init = -6, ch = 1) {
		const sig = new Array(ch).fill('signal');
		return this.add({ maxclass: 'live.gain~', numinlets: ch, numoutlets: ch + 3, outlettype: sig.concat(['', 'float', 'list']),
			channels: ch, orientation: 1, showname: 0, shownumber: 1, parameter_enable: 1,
			patching_rect: [x, y, 100, 20], varname: name,
			saved_attribute_attributes: { valueof: { parameter_longname: name, parameter_shortname: short, parameter_type: 0,
				parameter_mmin: -70, parameter_mmax: 6, parameter_initial_enable: 1, parameter_initial: [init],
				parameter_unitstyle: 4, parameter_modmode: 0 } } }, pres);
	}
	// umenu (voci riempite da messaggi clear / append)
	umenu(x, y, pres) {
		return this.add({ maxclass: 'umenu', numinlets: 1, numoutlets: 3, outlettype: ['int', '', ''],
			parameter_enable: 0, items: [], patching_rect: [x, y, 130, 22] }, pres);
	}
	// live.numbox intero (unit 5 = %)
	numbox(name, short, min, max, x, y, pres, unit = 5) {
		return this.add({ maxclass: 'live.numbox', numinlets: 1, numoutlets: 2, outlettype: ['', 'float'],
			parameter_enable: 1, patching_rect: [x, y, 50, 15], varname: name,
			saved_attribute_attributes: { valueof: { parameter_longname: name, parameter_shortname: short, parameter_type: 1,
				parameter_mmin: min, parameter_mmax: max, parameter_initial_enable: 1, parameter_initial: [0],
				parameter_unitstyle: unit, parameter_modmode: 0 } } }, pres);
	}
	// live.menu
	menu(name, items, x, y, pres, init = 0) {
		return this.add({ maxclass: 'live.menu', numinlets: 1, numoutlets: 3, outlettype: ['', '', 'float'],
			parameter_enable: 1, patching_rect: [x, y, 50, 15], varname: name,
			saved_attribute_attributes: { valueof: { parameter_enum: items, parameter_longname: name, parameter_shortname: name,
				parameter_type: 2, parameter_mmax: items.length - 1, parameter_initial_enable: 1, parameter_initial: [init],
				parameter_unitstyle: 9, parameter_modmode: 0 } } }, pres);
	}
	tab(name, items, rect, pres, init) {
		const valueof = { parameter_enum: items, parameter_longname: name,
			parameter_shortname: name, parameter_type: 2, parameter_mmax: items.length - 1,
			parameter_unitstyle: 9, parameter_modmode: 0 };
		if (init !== undefined) { valueof.parameter_initial_enable = 1; valueof.parameter_initial = [init]; }
		return this.add({ maxclass: 'live.tab', numinlets: 1, numoutlets: 3, outlettype: ['', '', 'float'],
			parameter_enable: 1, num_lines_patching: 1, num_lines_presentation: 1, patching_rect: rect, varname: name,
			saved_attribute_attributes: { valueof } }, pres);
	}
	// live.text in modalità toggle
	ltext(name, label, rect, pres, color) {
		const b = { maxclass: 'live.text', numinlets: 1, numoutlets: 2, outlettype: ['', ''],
			parameter_enable: 1, mode: 1, text: label, texton: label, patching_rect: rect, varname: name,
			saved_attribute_attributes: { valueof: { parameter_enum: ['val1', 'val2'], parameter_longname: name,
				parameter_shortname: name, parameter_type: 2, parameter_mmax: 1, parameter_modmode: 0 } } };
		if (color) b.activebgoncolor = color;
		return this.add(b, pres);
	}
	// live.text in modalità bottone (senza parametro): un clic = un bang dall'uscita 0
	lbutton(name, label, rect, pres) {
		return this.add({ maxclass: 'live.text', numinlets: 1, numoutlets: 2, outlettype: ['', ''],
			parameter_enable: 0, mode: 0, text: label, texton: label, patching_rect: rect, varname: name }, pres);
	}
	// tooltip mostrato al passaggio del mouse (attributo hint della box)
	hint(id, text) {
		const b = this.boxes.find(x => x.box.id === id);
		if (b) b.box.hint = text;
		return id;
	}
	// riquadro di sfondo (layer background) per raggruppare un modulo in presentazione
	panel(rect, pres) {
		return this.add({ maxclass: 'panel', numinlets: 1, numoutlets: 0, background: 1, border: 0, rounded: 8,
			bgcolor: [0.19, 0.19, 0.2, 1], patching_rect: rect }, pres);
	}
	name(id, varname) {
		const b = this.boxes.find(x => x.box.id === id);
		if (b) b.box.varname = varname;
		return id;
	}
	hide(id) {
		const b = this.boxes.find(x => x.box.id === id);
		if (b) b.box.hidden = 1;
		return id;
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

// scrive in code/gp_engine.js, tra // <SOUNDS> e // </SOUNDS>, le destinazioni della matrice per motore
function writeEngineTable() {
	const f = path.resolve(__dirname, '..', 'code', 'gp_engine.js');
	let src = fs.readFileSync(f, 'utf8');
	const dests = {};
	for (const k of Object.keys(SOUNDS)) dests[k] = SOUNDS[k].engines.map(e => e.params.map(p => [e.id + '_' + p[0], p[1]]));
	const engDefault = KIND.map((k, i) => (SOUNDS[k] ? SOUNDS[k].defaults[SOUNDS[k].tracks.indexOf(i + 1)] : 0));
	const block = '// <SOUNDS> generato da other/genera_patch.js (tabella other/gp_sounds_def.js): non modificare a mano\n' +
		'const SOUND_DESTS = ' + JSON.stringify(dests) + ';\n' +
		'const ENG_DEFAULT = ' + JSON.stringify(engDefault) + ';\n// </SOUNDS>';
	if (!/\/\/ <SOUNDS>[\s\S]*?\/\/ <\/SOUNDS>/.test(src)) throw new Error('marcatori <SOUNDS> mancanti in gp_engine.js');
	src = src.replace(/\/\/ <SOUNDS>[\s\S]*?\/\/ <\/SOUNDS>/, block);
	fs.writeFileSync(f, src);
	console.log('scritto', f, '(tabella dei motori)');
}

// ---------- voci (abstraction) ----------
// Tutte le voci ricevono i messaggi del motore senza il numero di traccia:
//   note <n>   |   gate <vel> <ms>   |   mod <0..1>

function header(P, title, desc) {
	P.comment(title, 20, 10, 400, undefined, { fontsize: 16.0 });
	P.comment(desc, 20, 32, 600);
}

// Voci synth e drum: il suono sta in un gen~ (code/gp_<voce>.genexpr) con più motori ("engine").
// "gate <vel> <ms>" diventa vel + glen (durata del gate) + trig (contatore: ogni cambio è una nota);
// note e mod passano come parametri, e tutto il resto (engine, parametri del pannello Sound,
// amount m_* della matrice) va dritto al gen~.
function voice(name, title, desc) {
	const P = new Patcher([140, 140, 700, 420]);
	header(P, title, desc);
	const inl = P.inlet(20, 60, 'note / gate / mod / engine / sound parameters / m_*');
	const rt = P.obj('route note gate mod', 20, 100);
	P.link(inl, 0, rt, 0);
	const gen = P.obj('gen~ ' + name, 20, 300);
	const pn = P.obj('prepend note', 20, 140);
	P.link(rt, 0, pn, 0); P.link(pn, 0, gen, 0);
	const tb = P.obj('t b l', 160, 140);
	const up = P.obj('unpack f f', 220, 170);
	const pv = P.obj('prepend vel', 220, 200);
	const pg = P.obj('prepend glen', 300, 200);
	const cnt = P.obj('counter 1000000', 160, 200);
	const pt = P.obj('prepend trig', 160, 240);
	P.link(rt, 1, tb, 0); P.link(tb, 1, up, 0); P.link(up, 0, pv, 0); P.link(pv, 0, gen, 0);
	P.link(up, 1, pg, 0); P.link(pg, 0, gen, 0);
	P.link(tb, 0, cnt, 0); P.link(cnt, 0, pt, 0); P.link(pt, 0, gen, 0);
	const pm = P.obj('prepend mod', 380, 140);
	P.link(rt, 2, pm, 0); P.link(pm, 0, gen, 0);
	P.link(rt, 3, gen, 0);
	P.comment('engines and parameters: other/gp_sounds_def.js, DSP in code/' + name + '.genexpr', 380, 240, 320);
	const out = P.outlet(20, 360, 'audio');
	P.link(gen, 0, out, 0);
	return P;
}

// Voce polifonica (MC): 8 copie del synth mono gp_synth in un mc.gen~. gp_poly.js assegna ogni nota
// (note / notes / gate) a una voce con "setvalue <voce> ..."; il resto (engine, parametri, m_*, mod)
// va a tutte le voci. Le voci sono sommate in mono (mc.mixdown~ 1) e scalate per lasciare margine agli accordi.
const NPOLY = 8;
function polyVoice() {
	const P = new Patcher([140, 140, 700, 420]);
	header(P, 'gp.poly~', 'Polyphonic synth (MC): ' + NPOLY + ' voices of gen~ gp_synth (engines VA, FM, Pluck, Macro, FM6) in mc.gen~, voice allocation in gp_poly.js. Argument mono: single notes always on voice 1 (glide), chords on free voices.');
	const inl = P.inlet(20, 60, 'note / notes / gate / mod / engine / sound parameters / m_*');
	const al = P.obj('v8 gp_poly.js #1', 20, 120);
	P.link(inl, 0, al, 0);
	const gen = P.obj('mc.gen~ gp_synth @chans ' + NPOLY, 20, 180);
	P.link(al, 0, gen, 0);
	const mix = P.obj('mc.mixdown~ 1', 20, 230);
	P.link(gen, 0, mix, 0);
	const g = P.obj('*~ 0.5', 20, 280);
	P.link(mix, 0, g, 0);
	P.link(al, 1, g, 1);   // guadagno da gp_poly.js al caricamento: 1 (mono) o 0.5
	P.comment('setvalue <voice> note / vel / glen / trig = one note per voice; other messages go to every voice', 200, 120, 420);
	const out = P.outlet(20, 340, 'audio');
	P.link(g, 0, out, 0);
	return P;
}

// Espande i marcatori del codice gen~ delle voci con motori (tabella other/gp_sounds_def.js):
//   //@macro NOME ... //@endmacro  definisce un blocco, @NOME lo inserisce
//   @PARAMS   Param di tutti i motori e i loro amount m_<id>_<nome>
//   @EFF id   x_<nome> = valore effettivo con la matrice (lin: + escursione, oct: x 2^3, st: +-24, int: arrotondato)
function expandGen(name, code) {
	const kind = Object.keys(SOUNDS).find(k => SOUNDS[k].voice === name);
	if (!kind) return code;
	const macros = {};
	code = code.replace(/\/\/@macro (\w+)\n([\s\S]*?)\/\/@endmacro\n/g, (m, n, body) => { macros[n] = body; return ''; });
	const num = v => (Number.isInteger(v) ? v.toFixed(1) : String(v));
	const lines = [];
	for (const e of SOUNDS[kind].engines) {
		lines.push('// ' + e.label);
		for (const [n, , lo, hi, init] of e.params) {
			lines.push(`Param ${e.id}_${n}(${num(init)}, min=${num(lo)}, max=${num(hi)});`);
			lines.push(`Param m_${e.id}_${n}(0);`);
		}
	}
	code = code.replace(/^@PARAMS$/m, lines.join('\n'));
	code = code.replace(/^(\t*)@EFF (\w+)$/mg, (m, ind, id) => {
		const e = SOUNDS[kind].engines.find(x => x.id === id);
		if (!e) throw new Error('motore sconosciuto in ' + name + ': ' + id);
		return e.params.map(([n, , lo, hi, , , sc]) => {
			const P = e.id + '_' + n, M = 'm_' + P;
			let x;
			if (sc === 'oct') x = `${P} * pow(2, ${M} * mod * 3)`;
			else if (sc === 'st') x = `${P} + ${M} * mod * 24`;
			else if (sc === 'int') x = `floor(${P} + ${M} * mod * ${num(hi - lo)} + 0.5)`;
			else x = `${P} + ${M} * mod * ${num(hi - lo)}`;
			return `${ind}x_${n} = clamp(${x}, ${num(lo)}, ${num(hi)});`;
		}).join('\n');
	});
	code = code.replace(/^(\t*)@(\w+)$/mg, (m, ind, n) => {
		if (!macros[n]) throw new Error('macro sconosciuta in ' + name + ': ' + n);
		return macros[n].replace(/\n$/, '').split('\n').map(l => l ? ind + l : l).join('\n');
	});
	return code;
}

// motori gen~: il codice sta in code/<nome>.genexpr, il file in patchers/<nome>.gendsp
function gendsp(name, nout) {
	const code = expandGen(name, fs.readFileSync(path.resolve(__dirname, '..', 'code', name + '.genexpr'), 'utf8'));
	const boxes = [
		{ box: { id: 'obj-1', maxclass: 'codebox', code, fontface: 0, fontname: '<Monospaced>', fontsize: 12.0,
			numinlets: 1, numoutlets: nout, outlettype: new Array(nout).fill(''), patching_rect: [20, 60, 760, 640] } },
		{ box: { id: 'obj-2', maxclass: 'newobj', text: 'in 1', numinlets: 0, numoutlets: 1, outlettype: [''],
			patching_rect: [20, 20, 30, 22] } }
	];
	const lines = [{ patchline: { source: ['obj-2', 0], destination: ['obj-1', 0] } }];
	for (let o = 0; o < nout; o++) {
		boxes.push({ box: { id: 'obj-' + (3 + o), maxclass: 'newobj', text: 'out ' + (o + 1), numinlets: 1, numoutlets: 0,
			patching_rect: [20 + o * 120, 720, 40, 22] } });
		lines.push({ patchline: { source: ['obj-1', o], destination: ['obj-' + (3 + o), 0] } });
	}
	const p = { patcher: { fileversion: 1, appversion: { major: 9, minor: 0, revision: 0, architecture: 'x64', modernui: 1 },
		classnamespace: 'dsp.gen', rect: [100, 100, 820, 800], default_fontsize: 12.0, gridsize: [15.0, 15.0], boxes, lines } };
	const out = path.join(OUTDIR, name + '.gendsp');
	fs.writeFileSync(out, JSON.stringify(p, null, '\t') + '\n', 'utf8');
	console.log('scritto', out);
}

function smp() {
	const P = new Patcher([200, 200, 900, 600]);
	header(P, 'gp.smp~ <track> <file>', 'Sampler: one-shot, slice, kit, granular, wavetable, freeze and recording. Engine gen~ gp_smp, control v8 gp_smp.js.');
	P.comment('Messages: see the header of code/gp_smp.js. Buffers: <track>_gpsmp (shared with the main patch), <track>_gptmp for kits.', 20, 50, 700);
	const inl = P.inlet(20, 80, 'note / gate / mod / panel');
	const ctl = P.obj('v8 gp_smp.js #1', 20, 160);
	P.link(inl, 0, ctl, 0);
	const lb = P.obj('loadbang', 200, 80);
	const ini = P.msg('init', 200, 110);
	P.link(lb, 0, ini, 0); P.link(ini, 0, ctl, 0);
	// file iniziale: secondo argomento, oppure snare.aiff se la patch è aperta da sola
	const pa = P.obj('patcherargs 0 snare.aiff', 300, 80);
	const sl = P.obj('zl.slice 1', 300, 110);
	const rep = P.obj('prepend replace', 300, 135);
	P.link(pa, 0, sl, 0); P.link(sl, 1, rep, 0); P.link(rep, 0, ctl, 0);
	// motore
	const eng = P.obj('gen~ gp_smp', 20, 300);
	P.link(ctl, 0, eng, 0);
	const buf = P.obj('buffer~ #1_gpsmp', 200, 230);
	P.link(ctl, 1, buf, 0);
	const bt = P.obj('t b b', 200, 260);
	const inf = P.obj('info~ #1_gpsmp', 260, 290);
	const fn = P.obj('prepend fname', 400, 320);
	P.link(buf, 1, bt, 0); P.link(bt, 1, inf, 0); P.link(inf, 7, fn, 0); P.link(fn, 0, ctl, 0); P.link(bt, 0, ctl, 2);
	const tmp = P.obj('buffer~ #1_gptmp', 380, 230);
	P.link(ctl, 2, tmp, 0); P.link(tmp, 1, ctl, 1);
	const od = P.obj('opendialog fold', 560, 230);
	const pk = P.obj('prepend kit', 560, 260);
	P.link(ctl, 5, od, 0); P.link(od, 0, pk, 0); P.link(pk, 0, ctl, 0);
	// sorgente da registrare: ingresso 1 della scheda audio o mix delle tracce
	const adc = P.obj('adc~ 1', 20, 200);
	const mix = P.obj('receive~ gp_mix', 80, 200);
	const sel = P.obj('selector~ 2 1', 20, 250);
	P.link(adc, 0, sel, 1); P.link(mix, 0, sel, 2); P.link(ctl, 4, sel, 0); P.link(sel, 0, eng, 0);
	// stato verso il controllo
	const sn1 = P.obj('snapshot~ 33', 160, 360);
	const pp = P.obj('prepend pos', 160, 390);
	const sn2 = P.obj('snapshot~ 50', 300, 360);
	const pr = P.obj('prepend recst', 300, 390);
	P.link(eng, 1, sn1, 0); P.link(sn1, 0, pp, 0); P.link(pp, 0, ctl, 0);
	P.link(eng, 2, sn2, 0); P.link(sn2, 0, pr, 0); P.link(pr, 0, ctl, 0);
	const lvl = P.obj('*~ 0.8', 20, 420);
	const out = P.outlet(20, 460, 'audio');
	const ui = P.outlet(460, 460, 'to the panel');
	P.link(eng, 0, lvl, 0); P.link(lvl, 0, out, 0); P.link(ctl, 3, ui, 0);
	return P;
}

// CV per Expert Sleepers ES-8 / ES-9 (uscite DC, +/-10 V: 1.0 in Max = 10 V):
//   pitch (nota - 36) / 120 -> 0.1 = 1 V/ottava, C2 (nota 36) = 0 V
//   gate  0.5 = 5 V, con 2 ms a 0 fra due note attaccate (retrigger)
//   mod   0..1 -> 0..0.5 = 0..5 V
// pout / gout / mout <0..16>: uscita della scheda (0 = spenta). Il segnale va anche su send~ <t>_gpcv_*.
function cv() {
	const P = new Patcher([220, 220, 820, 520]);
	header(P, 'gp.cv~ <track>', 'CV for a DC-coupled interface (ES-8/ES-9): pitch 1 V/oct, gate 5 V, mod 0-5 V, on selectable outputs.');
	P.comment('pitch = (note - 36) / 120 = 0.1 per octave. Also sent to send~ <t>_gpcv_pitch / _gate / _mod', 20, 50, 700);
	const inl = P.inlet(20, 80, 'note / gate / mod / pout gout mout <0..16>');
	const rt = P.obj('route note gate mod pout gout mout', 20, 120);
	P.link(inl, 0, rt, 0);
	// pitch
	const ex = P.obj('expr ($f1-36.)/120.', 20, 160);
	const ps = P.obj('sig~', 20, 190);
	P.link(rt, 0, ex, 0); P.link(ex, 0, ps, 0);
	// gate: 0 per 2 ms (retrigger), poi 0.5 per la durata della nota
	const up = P.obj('unpack f f', 200, 160);
	const tb = P.obj('t b b b', 200, 190);
	const zero = P.msg('0', 300, 220);
	const don = P.obj('delay 2', 250, 220);
	const on = P.msg('0.5', 250, 250);
	const doff = P.obj('delay', 200, 250);
	const off = P.msg('0', 200, 280);
	const gs = P.obj('sig~', 230, 310);
	P.link(rt, 1, up, 0); P.link(up, 1, doff, 1); P.link(up, 0, tb, 0);
	P.link(tb, 2, zero, 0); P.link(tb, 1, don, 0); P.link(tb, 0, doff, 0);
	P.link(don, 0, on, 0); P.link(doff, 0, off, 0);
	P.link(zero, 0, gs, 0); P.link(on, 0, gs, 0); P.link(off, 0, gs, 0);
	// mod
	const mh = P.obj('* 0.5', 420, 160);
	const ms = P.obj('sig~', 420, 190);
	P.link(rt, 2, mh, 0); P.link(mh, 0, ms, 0);
	// uscite: send~ per uso esterno + dac~ sull'uscita scelta (0 = spenta)
	[['pitch', ps, 3], ['gate', gs, 4], ['mod', ms, 5]].forEach(([nm, sig, ro], i) => {
		const x = 20 + i * 220;
		const se = P.obj('send~ #1_gpcv_' + nm, x, 360);
		P.link(sig, 0, se, 0);
		const vca = P.obj('*~ 0', x, 400);
		P.link(sig, 0, vca, 0);
		const ti = P.obj('t i i', x + 100, 340);
		const on1 = P.obj('> 0', x + 140, 370);
		const mx = P.obj('maximum 1', x + 100, 430);
		const st = P.obj('prepend set', x + 100, 460);
		const dac = P.obj('dac~ 1', x, 490);
		P.link(rt, ro, ti, 0); P.link(ti, 1, on1, 0); P.link(on1, 0, vca, 1);
		P.link(ti, 0, mx, 0); P.link(mx, 0, st, 0); P.link(st, 0, dac, 0);
		P.link(vca, 0, dac, 0);
	});
	return P;
}

// ---------- patch principale ----------
const TRACKS = [
	['1 bass synth', 'gp.poly~ mono'],
	['2 lead synth', 'gp.poly~ mono'],
	['3 poly synth', 'gp.poly~'],
	['4 kick', 'gp.kick~'],
	['5 snare', 'gp.snare~'],
	['6 hihat', 'gp.hat~'],
	['7 sampler A', 'gp.smp~ 7 snare.aiff'],
	['8 sampler B', 'gp.smp~ 8 cym.aiff']
];

// pannello di dettaglio: [parametro, etichetta, min, max]
const GROUPS = [
	['Rhythm', [['len', 'steps', 1, 32], ['hits', 'hits', 0, 32], ['rot', 'rotate', 0, 31],
		['prob', 'prob %', 0, 100], ['div', 'div', 1, 16], ['gate', 'gate %', 1, 100]]],
	['Melody', [['oct', 'octave', 0, 9], ['range', 'range', 0, 24], ['loop', 'loop', 2, 16], ['lock', 'lock', 0, 100], ['chord', 'chord', 1, 4],
		['arp', 'arp', 0, 6, { enum: ['off', 'up', 'down', 'up/dn', 'rand', 'up x2', 'u/d x2'] }]]]
];
// valori della traccia selezionata che il motore manda al pannello (d <nome> ...); m1d..m5a = matrice di modulazione
const DETAIL = ['len', 'hits', 'rot', 'prob', 'div', 'gate', 'oct', 'range', 'loop', 'lock', 'chord', 'arp', 'mod', 'ratei',
	'm1d', 'm2d', 'm3d', 'm4d', 'm5d', 'm1a', 'm2a', 'm3a', 'm4a', 'm5a',
	'src', 'every', 'slip', 'offs', 'hold', 'stay', 'sets'];
// phasing: stesso posto di steps, hits, rotate e div [nome, etichetta, min, max, colonna, riga]
const PHASE_DIALS = [['src', 'source', 1, 8, 0, 0], ['every', 'every', 1, 16, 1, 0], ['slip', 'slip', -4, 4, 2, 0], ['offs', 'offset', 0, 31, 0, 1]];
const NOTE_NAMES = ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B'];
const SCALE_NAMES = ['chrom', 'major', 'minor', 'dorian', 'phryg', 'pent M', 'pent m', 'harm', 'whole', 'custom'];
const MOD_NAMES = ['S&H', 'random', 'LFO', 'ramp', 'env', 'steps'];
// rate della mod a tempo (stesso ordine di RATES in gp_engine.js): 1/16 ... 4 battute
const RATE_NAMES = ['1/16', '1/8', '3/16', '1/4', '3/8', '1/2', '3/4', '1/1', '3/2', '2/1', '3/1', '4/1'];
const GREY = [0.6, 0.6, 0.6, 1];

const SMP_MODES = ['one-shot', 'slice', 'kit', 'grain', 'wave'];
const AMBER = [0.94, 0.64, 0.11, 1];
const TEAL = [0.114, 0.62, 0.459, 1];
const CORAL = [0.847, 0.353, 0.188, 1];

// tooltip dei controlli (inglese, come tutta la UI)
const HINTS = {
	len: 'Steps: pattern length, 1-32 steps of 1/16',
	hits: 'Hits: euclidean hits spread evenly over the steps',
	rot: 'Rotate: shifts the pattern by N steps',
	prob: 'Probability that each hit plays (%)',
	div: 'Clock divider: 1 = every 1/16, 2 = every 1/8, 4 = every 1/4 ...',
	gate: 'Gate length in % of the step',
	oct: 'Base octave of the melody (4 = C3)',
	range: 'Melodic range in scale degrees (0 = fixed note)',
	loop: 'Length of the melodic phrase in notes (bits of the Turing register)',
	lock: '100 = the phrase repeats, lower = it slowly mutates, 0 = random',
	chord: 'Chord: notes per hit, stacked in thirds of the scale or taken from a set, see thirds / sets (1 = single note). Synth tracks 1-3 only',
	sets: 'Chord built from thirds of the scale, or from the Home / Away sets of the Harmony strip. Synth tracks 1-3 only',
	harmony: 'Harmony: chords from note sets, in semitones above the melody note · < > or drag the name = choose the set · Home / Away = change at the next bar · - + = bars before the automatic change (off = by hand) · Open = wide voicing · Mirror = every other chord upside down · In scale = notes moved to the scale · Twins = Away with the same intervals as Home in another shape',
	lpinit: 'Launchpad Mini MK3 (port MIDIIN2/MIDIOUT2): press init after reconnecting it',
	arp: 'Arpeggiator (synth tracks 1-3): each hit plays the next note of the chord instead of the whole chord, a new chord at every turn · up, down, up/dn, rand, up x2 and u/d x2 (two octaves)',
	src: 'Phasing: the track to follow. This track plays its hits and notes with its own sound, octave, gate, probability and modulation',
	every: 'Phasing: cycles of the original between two slips',
	slip: 'Phasing: steps moved at every slip (+ = ahead, - = behind, 0 = no movement)',
	offs: 'Phasing: current offset in steps (0 = unison)',
	hold: 'Hold: keep the current offset',
	resync: 'Resync: back to unison now',
	stay: 'Stop at 0: hold when the copy comes back to unison',
	A: 'Start (one-shot) · Slice: which slice or kit sample plays, see Play (slice, kit) · Position (grain, wave)',
	B: 'Length (one-shot, slice, kit) · Grain size 10-500 ms (grain) · Window 64-4096 samples (wave)',
	C: 'Attack · Density 1-100 grains/s (grain)',
	D: 'Release · Spray, random position (grain)',
	smptune: 'Transpose the sample in semitones',
	mod: 'Modulation source of the selected track (3rd CV): S&H on the hits, slow random, LFO, ramp over the pattern, envelope on the hits, steps (16 values you draw, one cycle = rate)',
	modview: 'Preview of the modulation source · with steps: click or drag to draw the 16 values',
	ratei: 'Rate of the modulation source, in time (1/1 = one bar)',
	slotd: 'Destination of this modulation slot',
	slota: 'Amount of this slot: -100..100 % of the destination range',
	master: 'Master volume (dB, stereo)',
	vol: 'Track volume (dB)',
	pout: 'Pitch CV output of the track (1 V/oct, ES-8/ES-9): off or interface output 1-16',
	gout: 'Gate CV output of the track (5 V): off or interface output 1-16',
	mout: 'Mod CV output of the track (0-5 V): off or interface output 1-16',
	midisw: 'INT = internal sound of the track · MIDI = internal sound off, notes to the MIDI out port on the channel at the right (red = no MIDI out port chosen)',
	midich: 'MIDI out channel of the track, remembered when the track is on INT: notes with the gate length, mod as CC 1. Choosing a channel switches the track to MIDI',
	midiall: 'Switch all the tracks to the internal sound or to MIDI (each on its own channel)',
	cvbtn: 'CV outputs of the track: shows the menus P (pitch 1 V/oct), G (gate 5 V) and M (mod 0-5 V), also on send~ <t>_gpcv_pitch|gate|mod, in place of INT / MIDI. The letters are the outputs in use. CV works both with INT and with MIDI',
	clockmode: 'Clock: Int = internal tempo (BPM); Ext = follow the MIDI clock of the "in" port (Start, Stop, tempo from Live, Bitwig…)',
	clockin: 'MIDI input port of the external clock (used with Clock Ext)',
	midiout: 'MIDI output port for the notes of the tracks (tracks switched to MIDI)',
	keys: 'Notes of the scale: click a key to add or remove it (dot = root)',
	root: 'Root note of the scale',
	scale: 'Scale preset: lights the keys from the root (custom = edited on the keyboard)',
	engine: 'Engine of the selected track: each engine keeps its own settings',
	rotopage: 'Roto-Control page, chosen with the arrows < > on the Roto-Control (banks 1-8 .. 25-32): rhythm = steps..range, sound 1 = sound knobs 1-8, sound 2 = sound knobs 9-14 + loop, lock, mod = matrix amounts, source, rate, volume',
	fxtype: 'FX of the selected track, after the voice: LP ladder, HP, BP and notch filters, crush (bits and sample rate), fold, wrap and drive (ideas from PreenFM2) · delay, reverb, comb+ and comb- with tempo sync',
	fxa: 'FX Amount: cutoff of the filters · bits of crush · input gain of fold, wrap and drive · delay time 10-2000 ms (Sync free) · reverb decay 0.25-20 s · comb frequency 20-2560 Hz',
	fxb: 'FX Shape: resonance of the filters · sample-rate reduction of crush · offset (asymmetry) of fold, wrap and drive · feedback of delay and comb · size of the reverb',
	fxc: 'Damp: darker repeats (delay) or tail (reverb) · Sweep: depth of the comb sweep, up to +-1.5 octaves (0 = still)',
	fxsync: 'Tempo sync, on the BPM or on the MIDI clock (Clock Ext): delay time, reverb pre-delay, period of the comb sweep. T = triplet, . = dotted. free = Time knob (delay), no pre-delay (reverb), slow sweep of 5 s (comb)',
	fxmix: 'FX Mix: 0 = dry voice, 1 = only the effect',
	rotolabels: 'Knobs 1-8 of the Roto-Control on the current page for the selected track (the Roto-Control display shows fixed names such as Snd 1)',
	rotoch: 'MIDI channel of bank 1 of the Roto-Control setup (banks 2, 3, 4 = this channel -1, -2, -3)',
	rotokcc: 'CC of knob 1 (knobs 1-8 = this CC .. +7)',
	kit: 'Kit: load a folder of samples as a kit (one sample per slice). You can also drop a file or a folder on the waveform',
	norm: 'Normalize the sample (peak -0.4 dB)',
	slices: 'Slice and kit modes: number of slices',
	cut: 'Slices of equal length or cut on the transients',
	play: 'Slice and kit modes: which slice each note plays · fixed = the one chosen with the Slice knob · step = step k of the pattern plays slice + k · note = the note moves the slice (C3 = chosen slice) · random = any slice',
	bars: 'Length of the recording (Rec)',
	browse: 'Sample browser: pick a file, hear the preview, load it into this sampler (arrows, Enter, type to filter)',
	browser: 'Sample browser: click = select and preview · double-click / Load / Enter = load into the sampler · arrows = move, open, up · type = filter · Esc = close · alt+click on a Library folder = remove it',
	cdp: 'CDP: process the sample of this sampler with a CDP8 recipe (spectral, waveset, rhythm, grain, scale, hybrid, space)',
	cdppanel: 'CDP panel: pick a group and a recipe, set the knobs (drag), choose a variant, Render · A / B = hear original / result · Keep = load the result into the sampler · Discard = delete it · double-click a recipe = Render',
	preset: 'New (click twice within 2 s) = start again from scratch, saved presets are kept · Presets: click = recall · Store, then a slot (or shift+click) = save sequencer, sounds, samplers, volumes and BPM · alt+click = delete',
	rotobcc: 'CC of button 1 (buttons 1-8 = this CC .. +7, they select tracks 1-8)'
};
const CV_OUTS = n => ['off'].concat(Array.from({ length: 16 }, (_, i) => String(i + 1))).map(v => n + ' ' + v);
const MIDI_CHANS = Array.from({ length: 16 }, (_, i) => 'ch ' + (i + 1));

// Layout B: tre moduli sotto la panoramica, come le pagine del Roto-Control: Rhythm, Sound, Modulation.
const MOD_Y = 362, MOD_H = 268, MOD_W = 450;
const RX = 10, SX = 470, MX = 930;            // x dei tre moduli
// modulo Sound. Segue la traccia selezionata (1-6):
// per ogni traccia un menu Engine e, per ogni motore, le sue manopole (al massimo 14, 7 per riga).
// Sono tutti sovrapposti: gp_sound.js mostra il menu e le manopole della traccia e del motore correnti,
// oppure il pannello del sampler (tracce 7-8), che sta nello stesso modulo.
// Nomi: snd<t>_engine, snd<t>_<motore>_<k> (k = 1..14): li usano anche gp_sound.js e gp_roto.js.
const VIOLET = [0.498, 0.467, 0.867, 1];
function soundPanel(P, voices, eng) {
	const X = SX + 8, Y = MOD_Y + 28;
	const snd = P.obj('v8 gp_sound.js', 1700, 300);
	P.link(eng, 1, snd, 0);
	const sr = P.obj('route 1 2 3 4 5 6', 1700, 330);
	P.link(snd, 1, sr, 0);
	P.link(snd, 0, eng, 0);
	const lbs = P.obj('loadbang', 1860, 240);
	const ini = P.msg('init', 1860, 270);
	P.link(lbs, 0, ini, 0); P.link(ini, 0, snd, 0);
	let px = 1700, py = 380;
	Object.keys(SOUNDS).forEach(kind => {
		const def = SOUNDS[kind];
		const col = kind === 'synth' ? VIOLET : CORAL;
		def.tracks.forEach((t, ti) => {
			const v = voices[t - 1];
			P.link(sr, t - 1, v, 0);
			const tab = P.hint(P.tab('snd' + t + '_engine', def.engines.map(e => e.label), [px, py, 230, 20], [X, Y, 434, 20],
				def.defaults[ti]), HINTS.engine);
			if (t !== 1) P.hide(tab);
			const pe = P.obj('prepend engine', px, py + 25);
			const ps = P.obj('prepend engsel ' + t, px + 120, py + 25);
			P.link(tab, 0, pe, 0); P.link(pe, 0, v, 0); P.link(tab, 0, ps, 0); P.link(ps, 0, snd, 0);
			py += 55;
			def.engines.forEach((e, ei) => {
				e.params.forEach(([n, label, lo, hi, init, unit, sc, hint], j) => {
					const k = j + 1;
					const x = X + (j % 7) * 62, y = Y + 28 + Math.floor(j / 7) * 58;
					const isEnum = Array.isArray(unit);
					const opts = { float: !isEnum && unit !== 7 && unit !== 0, init, color: col,
						hidden: !(t === 1 && ei === def.defaults[ti]) };
					if (isEnum) { opts.enum = unit; opts.init = init - lo; }
					else { opts.unit = unit; if (sc === 'oct' && lo > 0) opts.exp = 2; if (sc === 'oct' && lo === 0) opts.exp = 3; }
					const dl = P.hint(P.dial('snd' + t + '_' + ei + '_' + k, label, isEnum ? 0 : lo, isEnum ? unit.length - 1 : hi,
						px + (j % 7) * 60, py + Math.floor(j / 7) * 60, [x, y, 44, 48], opts), hint);
					// enum: la manopola dà l'indice, il gen~ vuole il valore (min + indice)
					const pp = P.obj('prepend ' + e.id + '_' + n, px + (j % 7) * 60, py + Math.floor(j / 7) * 60 + 52);
					if (isEnum && lo !== 0) {
						const add = P.obj('+ ' + lo, px + (j % 7) * 60 + 30, py + Math.floor(j / 7) * 60 + 30);
						P.link(dl, 0, add, 0); P.link(add, 0, pp, 0);
					} else P.link(dl, 0, pp, 0);
					P.link(pp, 0, v, 0);
				});
				py += Math.ceil(e.params.length / 7) * 60 + 30;
			});
			py += 20;
		});
	});
	return snd;
}

// Slot FX di una traccia: gen~ gp_fx (code/gp_fx.genexpr) e i controlli fx<t>_type|a|b|mix in fondo
// al modulo Sound, uno strato per traccia (gp_sound.js mostra quello della traccia selezionata)
const FX_TYPES = ['off', 'LP ladder', 'HP', 'BP', 'notch', 'crush', 'fold', 'wrap', 'drive', 'delay', 'reverb', 'comb+', 'comb-'];
// divisioni del sync (stesso ordine in gp_fx.genexpr): T = terzina, . = puntato
const FX_SYNC = ['free', '1/64', '1/32', '1/16T', '1/16', '1/8T', '1/16.', '1/8', '1/4T', '1/8.', '1/4', '1/4.', '1/2', '1/1', '2/1', '4/1'];
function fxSlot(P, i, x, st) {
	const t = i + 1, n = 'fx' + t + '_', X = SX + 8, Y = MOD_Y + 208;
	const gen = P.obj('gen~ gp_fx', x, 415);
	const first = P.boxes.length;
	P.name(P.comment('FX', x, 1000, 30, [X, Y + 14, 26, 20]), n + 'label');
	const ty = P.hint(P.menu(n + 'type', FX_TYPES, x, 1030, [X + 26, Y + 15, 96, 18], 0), HINTS.fxtype);
	const ctl = [[ty, 'type']];
	[['a', 'Amount', 0.5, HINTS.fxa], ['b', 'Shape', 0, HINTS.fxb], ['mix', 'Mix', 1, HINTS.fxmix]].forEach(([k, lab, init, h], j) => {
		const d = P.hint(P.dial(n + k, lab, 0, 1, x + j * 50, 1060, [X + 140 + j * 54, Y, 44, 48], { float: true, init, color: TEAL }), h);
		ctl.push([d, k === 'mix' ? 'fxmix' : k]);
	});
	// effetti a tempo: quarta manopola e divisione (gp_sound.js li mostra solo con delay, reverb e comb)
	ctl.push([P.hint(P.dial(n + 'c', 'Damp', 0, 1, x, 1500, [X + 302, Y, 44, 48], { float: true, init: 0, color: TEAL }), HINTS.fxc), 'fxc']);
	P.name(P.comment('Sync', x + 50, 1500, 40, [X + 352, Y - 3, 60, 18], { textcolor: GREY, fontsize: 10.0 }), n + 'synclab');
	const sy = P.hint(P.menu(n + 'sync', FX_SYNC, x + 50, 1525, [X + 354, Y + 15, 80, 18], 0), HINTS.fxsync);
	ctl.push([sy, 'fxsync']);
	const sms = P.obj('prepend stepms', x, 1560);   // durata di 1/16: BPM interno o misurato dal MIDI clock
	P.link(st, 0, sms, 0); P.link(sms, 0, gen, 0);
	const sel = P.msg('fxsel ' + t, x, 1590);       // aggiorna nomi e controlli visibili
	P.link(ty, 0, sel, 0); P.link(sy, 0, sel, 0);
	fxSel.push(sel);
	ctl.forEach(([o, m], j) => { const pp = P.obj('prepend ' + m, x + j * 35 - (j > 3 ? 140 : 0), (j > 3 ? 1540 : 1120) + j * 22); P.link(o, 0, pp, 0); P.link(pp, 0, gen, 0); });
	for (const b of P.boxes.slice(first)) if (b.box.presentation) b.box.hidden = 1;
	return gen;
}

function samplerPanel(P, i, label, v, st, lb, eng) {
	const t = i + 1, k = i - 6, x0 = SX + 8, y0 = MOD_Y + 28;
	const first = P.boxes.length;
	const px = 20 + k * 720, py = 820;      // posizione nella vista di patching
	const n = 's' + t + '_';
	P.link(st, 0, v, 0);                   // durata del passo (loop a tempo, registrazione)
	P.name(P.comment(label, px, py, 90, [x0, y0 + 1, 80, 20]), n + 'label');
	const mode = P.tab(n + 'mode', SMP_MODES, [px, py + 25, 355, 20], [x0 + 80, y0, 355, 20], 0);
	const pm = P.obj('prepend mode', px, py + 50);
	P.link(mode, 0, pm, 0); P.link(pm, 0, v, 0);
	// vista della forma d'onda con dropfile sopra (file = carica, cartella = kit)
	const vw = P.name(P.v8ui('gp_smpview.js', 0, [px, py + 80, 435, 72], [x0, y0 + 44, 435, 54]), n + 'view');
	const drop = P.add({ maxclass: 'dropfile', numinlets: 1, numoutlets: 2, outlettype: ['', ''],
		patching_rect: [px + 440, py + 80, 100, 72], varname: n + 'drop' }, [x0, y0 + 44, 435, 54]);
	const dp = P.obj('prepend drop', px + 440, py + 160);
	const dt = P.obj('prepend droptype', px + 540, py + 160);
	P.link(drop, 0, dp, 0); P.link(drop, 1, dt, 0); P.link(dp, 0, v, 0); P.link(dt, 0, v, 0);
	// manopole: 4 che cambiano significato con la modalità, intonazione
	const knobs = [];
	['A', 'B', 'C', 'D'].forEach((key, j) => {
		const d = P.dial(n + key, key, 0, 1, px + j * 60, py + 190, [x0 + j * 50, y0 + 100, 44, 48], { float: true, color: TEAL });
		P.hint(d, HINTS[key]);
		const pp = P.obj('prepend ui ' + key, px + j * 60, py + 245);
		P.link(d, 0, pp, 0); P.link(pp, 0, v, 0);
		knobs.push(d);
	});
	const tune = P.hint(P.dial(n + 'tune', 'Tune', -24, 24, px + 240, py + 190, [x0 + 200, y0 + 100, 44, 48]), HINTS.smptune);
	const ptune = P.obj('prepend tune', px + 240, py + 245);
	P.link(tune, 0, ptune, 0); P.link(ptune, 0, v, 0);
	// rev, freeze, rec, sorgente
	const rev = P.ltext(n + 'rev', 'Rev', [px + 380, py + 190, 62, 18], [x0 + 305, y0 + 102, 62, 18]);
	const frz = P.ltext(n + 'freeze', 'Freeze', [px + 450, py + 190, 63, 18], [x0 + 372, y0 + 102, 63, 18], [0.55, 0.8, 1, 1]);
	const rec = P.ltext(n + 'rec', 'Rec', [px + 380, py + 215, 62, 18], [x0 + 305, y0 + 124, 62, 18], [0.89, 0.29, 0.29, 1]);
	const src = P.tab(n + 'source', ['in', 'mix'], [px + 450, py + 215, 63, 18], [x0 + 372, y0 + 124, 63, 18], 0);
	for (const [o, m] of [[rev, 'rev'], [frz, 'freeze'], [rec, 'rec'], [src, 'recsrc']]) {
		const pp = P.obj('prepend ' + m, px + 380 + ['rev', 'freeze', 'rec', 'recsrc'].indexOf(m) * 90, py + 300);
		P.link(o, 0, pp, 0); P.link(pp, 0, v, 0);
	}
	// fette, taglio, battute da registrare, carica file / kit
	const nsl = P.hint(P.tab(n + 'slices', ['4', '8', '16', '32'], [px, py + 330, 120, 18], [x0, y0 + 152, 76, 18], 2), HINTS.slices);
	const cut = P.hint(P.tab(n + 'cut', ['equal', 'transient'], [px + 130, py + 330, 110, 18], [x0 + 80, y0 + 152, 92, 18], 0), HINTS.cut);
	const ply = P.hint(P.tab(n + 'play', ['fixed', 'step', 'note', 'random'], [px + 130, py + 390, 160, 18], [x0 + 176, y0 + 152, 162, 18], 0), HINTS.play);
	const bars = P.hint(P.tab(n + 'bars', ['1 bar', '2 bar', '4 bar'], [px + 250, py + 330, 100, 18], [x0 + 342, y0 + 152, 93, 18], 0), HINTS.bars);
	for (const [o, m, j] of [[nsl, 'nslices', 0], [cut, 'cut', 1], [bars, 'recbars', 2], [ply, 'play', 3]]) {
		const pp = P.obj('prepend ' + m, px + j * 130, py + 360);
		P.link(o, 0, pp, 0); P.link(pp, 0, v, 0);
	}
	// barra degli strumenti sopra la forma d'onda: Load, Kit | Norm, CDP (bottoni uguali, bang -> messaggio)
	const TB = [['browse', 'Load', 'browse', 0], ['kit', 'Kit', 'kit', 48], ['norm', 'Norm', 'normalize', 109], ['cdp', 'CDP', 'cdp', 157]];
	const tb = {};
	TB.forEach(([nm, lab, msg, dx], j) => {
		const b = P.hint(P.lbutton(n + nm, lab, [px + 380 + j * 60, py + 300, 50, 18], [x0 + 234 + dx, y0 + 23, 44, 18]), HINTS[nm]);
		const tr = P.obj('t b', px + 380 + j * 60, py + 322);
		const m = P.msg(msg, px + 380 + j * 60, py + 344);
		P.link(b, 0, tr, 0); P.link(tr, 0, m, 0);
		tb[nm] = m;
	});
	const po = P.obj('prepend browse ' + t, px + 380, py + 370);
	P.link(tb.browse, 0, po, 0);
	const pc = P.obj('prepend cdp ' + t, px + 560, py + 370);
	P.link(tb.cdp, 0, pc, 0);
	const kt = tb.kit, nm = tb.norm;
	// all'apertura è selezionata la traccia 1: il pannello parte nascosto (lo mostra gp_sound.js)
	for (const b of P.boxes.slice(first)) if (b.box.presentation) b.box.hidden = 1;
	P.link(kt, 0, v, 0); P.link(nm, 0, v, 0);
	// ritorno dal sampler: etichette e valori delle manopole, rec, modalità, vista
	const rt = P.obj('route label knob recbtn setmode view dests', px, py + 400);
	P.link(v, 1, rt, 0);
	const rl = P.obj('route A B C D', px, py + 430);
	const rk = P.obj('route A B C D', px + 200, py + 430);
	P.link(rt, 0, rl, 0); P.link(rt, 1, rk, 0);
	knobs.forEach((d, j) => {
		const pl = P.obj('prepend _parameter_shortname', px + j * 50, py + 460 + j * 25);
		const ps = P.obj('prepend set', px + 250 + j * 70, py + 460);
		P.link(rl, j, pl, 0); P.link(pl, 0, d, 0); P.link(rk, j, ps, 0); P.link(ps, 0, d, 0);
	});
	const prb = P.obj('prepend set', px + 400, py + 430);
	const pmo = P.obj('prepend set', px + 480, py + 430);
	P.link(rt, 2, prb, 0); P.link(prb, 0, rec, 0); P.link(rt, 3, pmo, 0); P.link(pmo, 0, mode, 0);
	P.link(rt, 4, vw, 0);
	// nomi delle manopole nella modalità corrente: il motore li usa nei menu della matrice
	const dl = P.obj('prepend dlabels ' + t, px + 560, py + 430);
	P.link(rt, 5, dl, 0); P.link(dl, 0, eng, 0);
	return [po, pc];   // "browse <t>" e "cdp <t>" verso browser e pannello CDP (creati dopo, in main)
}

// Browser dei campioni (v8ui gp_browse.js): sopra il pannello del sampler (aggiunto dopo, quindi davanti),
// nascosto finché non si preme browse. Preview: buffer~ gp_prev -> play~ -> volume -> master.
function sampleBrowser(P, opens, rev, master) {
	const x = 1700, y = 820;
	const br = P.hint(P.name(P.hide(P.v8ui('gp_browse.js', 5, [x, y, 435, 238], [SX + 8, MOD_Y + 24, 435, 238])), 'smpbrowser'), HINTS.browser);
	for (const o of opens) P.link(o, 0, br, 0);
	const buf = P.obj('buffer~ gp_prev', x, y + 260);
	const ply = P.obj('play~ gp_prev', x + 140, y + 260);
	const amp = P.obj('*~ 0.5', x + 140, y + 290);
	const dn = P.obj('prepend done', x + 260, y + 290);
	const od = P.obj('opendialog fold', x + 300, y + 260);
	const af = P.obj('prepend addfolder', x + 300, y + 320);
	const ky = P.obj('key', x, y + 330);
	const pk = P.obj('prepend kbd', x, y + 360);
	P.link(br, 0, buf, 0); P.link(buf, 1, br, 0);
	P.link(br, 1, ply, 0); P.link(ply, 0, amp, 0); P.link(ply, 1, dn, 0); P.link(dn, 0, br, 0);
	P.link(br, 4, amp, 1); P.link(amp, 0, master, 0); P.link(amp, 0, master, 1);
	P.link(br, 2, rev, 0);
	P.link(br, 3, od, 0); P.link(od, 0, af, 0); P.link(af, 0, br, 0);
	P.link(ky, 0, pk, 0); P.link(pk, 0, br, 0);
}

// Pannello CDP (v8ui gp_cdpui.js, varname smpcdp) e motore (node.script gp_cdp.js): stesso posto del browser.
// Preview: buffer~ gp_cdpprev -> play~ -> master.
function cdpPanel(P, opens, rev, master, eng) {
	const x = 2200, y = 820;
	const ui = P.hint(P.name(P.hide(P.v8ui('gp_cdpui.js', 5, [x, y, 435, 238], [SX + 8, MOD_Y + 24, 435, 238])), 'smpcdp'), HINTS.cdppanel);
	for (const o of opens) P.link(o, 0, ui, 0);
	const ns = P.obj('node.script gp_cdp.js @autostart 1', x, y + 260);
	const buf = P.obj('buffer~ gp_cdpprev', x + 260, y + 260);
	const ply = P.obj('play~ gp_cdpprev', x + 260, y + 290);
	const amp = P.obj('*~ 0.5', x + 260, y + 320);
	P.link(ui, 0, ns, 0); P.link(ns, 0, ui, 0);
	P.link(ui, 1, rev, 0);
	P.link(ui, 2, eng, 0);
	P.link(ui, 3, buf, 0); P.link(buf, 1, ui, 0);
	P.link(ui, 4, ply, 0); P.link(ply, 0, amp, 0); P.link(amp, 0, master, 0); P.link(amp, 0, master, 1);
}

const fxSel = [];     // messaggi fxsel <t> degli slot FX verso gp_sound.js
let midiObj = null;   // v8 gp_midi.js della patch principale (per INT / MIDI, canale e CV delle tracce)
function main() {
	const P = new Patcher([40, 60, 1440, 820], { presentation: true });

	// ---- barra di trasporto ----
	P.comment('Cex_GenPerf_001', 20, 10, 300, [10, 6, 220, 29], { fontsize: 20.0 });
	const play = P.toggle(20, 90, [240, 10, 24, 24]);
	P.comment('Play', 20, 68, 40, [266, 12, 40, 20]);
	const tempo = P.name(P.num(60, 90, 20, 300, [306, 10, 50, 22]), 'bpm');
	P.comment('BPM', 112, 90, 40, [358, 12, 40, 20]);
	const reset = P.msg('reset', 160, 90, [400, 10, 45, 22]);
	const dump = P.msg('dump', 220, 90);
	const ex = P.obj('expr 15000./$f1', 60, 125);
	const metro = P.obj('metro 125', 20, 160);
	const st = P.obj('prepend steptime', 160, 160);
	P.link(play, 0, metro, 0); P.link(tempo, 0, ex, 0); P.link(ex, 0, metro, 1); P.link(ex, 0, st, 0);

	P.comment('Root', 20, 195, 40, [10, 46, 40, 20]);
	const root = P.hint(P.tab('root', NOTE_NAMES, [20, 215, 300, 20], [50, 46, 330, 20]), HINTS.root);
	const rootm = P.msg('g root $1', 20, 240);
	P.comment('Scale', 340, 195, 40, [395, 46, 45, 20]);
	const scale = P.hint(P.tab('scale', SCALE_NAMES, [340, 215, 360, 20], [440, 46, 360, 20]), HINTS.scale);
	const scalem = P.msg('g scale $1', 340, 240);
	P.link(root, 0, rootm, 0); P.link(scale, 0, scalem, 0);

	// ---- motore ----
	const eng = P.obj('v8 gp_engine.js', 20, 290);
	const mgate = P.obj('gate 1 1', 20, 255);
	P.link(metro, 0, mgate, 1);
	for (const m of [mgate, st, reset, dump, rootm, scalem]) P.link(m, 0, eng, 0);

	// ---- MIDI con l'esterno (gp_midi.js): clock Int / Ext e note in uscita, scelte in data/midi.json ----
	const midi = P.obj('v8 gp_midi.js', 1200, 160);
	midiObj = midi;
	const rtin = P.obj('rtin', 1200, 120);
	const mout = P.obj('midiout', 1200, 200);
	P.link(rtin, 0, midi, 1); P.link(midi, 0, rtin, 0); P.link(midi, 1, mout, 0);
	P.link(midi, 2, eng, 0); P.link(midi, 3, play, 0); P.link(midi, 4, tempo, 0);
	P.link(eng, 0, midi, 0);
	P.comment('Clock', 1200, 20, 40, [812, 46, 40, 20]);
	const cmode = P.hint(P.tab('clockmode', ['Int', 'Ext'], [1240, 20, 70, 20], [850, 46, 70, 20], 0), HINTS.clockmode);
	const cint = P.obj('== 0', 1240, 50);
	const cmp = P.obj('prepend mode', 1320, 50);
	P.link(cmode, 0, cint, 0); P.link(cint, 0, mgate, 0); P.link(cmode, 0, cmp, 0); P.link(cmp, 0, midi, 0);
	P.comment('in', 1400, 20, 20, [926, 46, 20, 20]);
	const cin = P.name(P.hint(P.umenu(1400, 50, [944, 46, 150, 20]), HINTS.clockin), 'midiclockin');
	P.comment('MIDI out', 1560, 20, 60, [1104, 46, 60, 20]);
	const nout = P.name(P.hint(P.umenu(1560, 50, [1162, 46, 150, 20]), HINTS.midiout), 'midiout');
	const cinp = P.obj('prepend cin', 1400, 80), noutp = P.obj('prepend nout', 1560, 80);
	P.link(cin, 1, cinp, 0); P.link(cinp, 0, midi, 0); P.link(nout, 1, noutp, 0); P.link(noutp, 0, midi, 0);
	// porte: uscite (bang a sinistra) e ingressi (-1 a destra, senza set) di midiinfo, poi init di gp_midi.js
	const mio = P.obj('midiinfo', 1560, 110), mii = P.obj('midiinfo', 1400, 110);
	const mlb = P.obj('t b b b', 1700, 20), mneg = P.msg('-1', 1700, 80), minit = P.msg('init', 1760, 80);
	P.link(mlb, 2, mio, 0); P.link(mlb, 1, mneg, 0); P.link(mneg, 0, mii, 1); P.link(mlb, 0, minit, 0);
	P.link(mio, 0, nout, 0); P.link(mii, 0, cin, 0); P.link(minit, 0, midi, 0);
	// tutte le tracce su INT o su MIDI, e scritta di stato (gp_midi.js scrive testo e colore)
	[['all INT', 0, 1318, 52], ['all MIDI', 1, 1373, 56]].forEach(([lab, v, xx, w], j) => {
		const b = P.hint(P.lbutton('midiall_' + (v ? 'midi' : 'int'), lab, [1800 + j * 80, 20, w, 20], [xx, 47, w, 18]), HINTS.midiall);
		const m = P.msg('all ' + v, 1800 + j * 80, 50);
		P.link(b, 0, m, 0); P.link(m, 0, midi, 0);
	});
	P.name(P.comment('', 1800, 80, 280, [1142, 18, 290, 20], { textcolor: GREY }), 'midistatus');
	const mpp = P.obj('prepend play', 1320, 120);
	P.link(play, 0, mpp, 0); P.link(mpp, 0, midi, 0);
	const mcb = P.obj('closebang', 1700, 120), mpan = P.msg('panic', 1700, 150);
	P.link(mcb, 0, mpan, 0); P.link(mpan, 0, midi, 0);

	// ---- inizializzazione: tempo, poi stato verso l'interfaccia ----
	const lb = P.obj('loadbang', 300, 20);
	const lbt = P.obj('t b b', 300, 50);
	const bpm = P.msg('120', 380, 80);
	P.link(lb, 0, lbt, 0); P.link(lbt, 1, bpm, 0); P.link(lbt, 0, dump, 0);
	P.link(lbt, 0, mlb, 0);   // dopo il tempo: porte MIDI e scelte di data/midi.json
	P.link(bpm, 0, tempo, 0);

	// ---- Launchpad Mini MK3 (seconda interfaccia USB, modalità Programmer) ----
	const lp = P.obj('v8 gp_launchpad.js', 20, 720);
	const lpin = P.obj('midiin @name MIDIIN2', 20, 680);
	const lpout = P.obj('midiout @name MIDIOUT2', 20, 760);
	const lpinit = P.hint(P.msg('init', 160, 680, [1340, 698, 40, 22]), HINTS.lpinit);
	P.comment('Launchpad', 160, 650, 70, [1270, 698, 70, 20], { textcolor: GREY });
	const lptr = P.obj('route transport', 160, 760);
	const lppre = P.obj('prepend transport', 300, 720);
	P.link(eng, 1, lp, 0); P.link(lpin, 0, lp, 1); P.link(lp, 0, lpout, 0);
	P.link(lp, 1, eng, 0); P.link(lp, 2, lptr, 0); P.link(lptr, 0, play, 0);
	P.link(play, 0, lppre, 0); P.link(lppre, 0, lp, 0);
	P.link(lpinit, 0, lp, 0); P.link(lbt, 0, lpinit, 0);
	// alla chiusura della patch il Launchpad torna alla configurazione di fabbrica (LED spenti, Live mode)
	const lpcb = P.obj('closebang', 300, 640);
	const lprel = P.msg('release', 300, 680);
	P.link(lpcb, 0, lprel, 0); P.link(lprel, 0, lp, 0);

	// ---- Melbourne Instruments Roto-Control (MIDI mode, CC): 8 manopole motorizzate sulla traccia selezionata ----
	const ro = P.obj('v8 gp_roto.js', 520, 720);
	const roin = P.obj('midiin @name Roto-Control', 520, 680);
	const roout = P.obj('midiout @name Roto-Control', 520, 760);
	P.link(eng, 1, ro, 0); P.link(roin, 0, ro, 1); P.link(ro, 0, roout, 0); P.link(ro, 1, eng, 0);
	P.link(lprel, 0, ro, 0);   // chiusura: spegne i LED dei pulsanti
	P.comment('Roto-Control', 680, 650, 90, [10, 698, 90, 20]);
	const rpage = P.hint(P.tab('rotopage', ['rhythm', 'sound 1', 'sound 2', 'mod'], [680, 680, 180, 20], [100, 698, 180, 20], 0), HINTS.rotopage);
	// nomi veri delle 8 manopole della pagina corrente (il display del Roto-Control mostra quelli fissi del setup)
	const rlab = P.hint(P.comment('', 520, 790, 500, [610, 698, 650, 20], { textcolor: GREY }), HINTS.rotolabels);
	P.link(ro, 2, rlab, 0);
	const rpp = P.obj('prepend page', 680, 710);
	P.link(rpage, 0, rpp, 0); P.link(rpp, 0, ro, 0);
	[['ch', 'channel', 16, 1, 16, 'rotoch'], ['knobs CC', 'knobcc', 70, 0, 120, 'rotokcc'], ['buttons CC', 'btncc', 80, 0, 120, 'rotobcc']]
		.forEach(([lab, msg, init, lo, hi, h], j) => {
			const xx = [290, 370, 480][j];
			P.comment(lab, 880 + j * 90, 650, 70, [xx, 698, lab.length * 7 + 8, 20], { textcolor: GREY });
			const nb = P.hint(P.num(880 + j * 90, 680, lo, hi, [xx + lab.length * 7 + 8, 698, 40, 20]), HINTS[h]);
			const iv = P.msg(String(init), 880 + j * 90, 620);
			const pm = P.obj('prepend ' + msg, 880 + j * 90, 710);
			P.link(lbt, 1, iv, 0); P.link(iv, 0, nb, 0); P.link(nb, 0, pm, 0); P.link(pm, 0, ro, 0);
		});

	// ---- panoramica tracce + cerchio di dettaglio (v8ui) ----
	const ov = P.v8ui('gp_overview.js', 1, [760, 20, 640, 264], [10, 76, 1130, 264]);
	// riquadri e titoli dei tre moduli
	[[RX, 'Rhythm · melody of the selected track'], [SX, 'Sound of the selected track'], [MX, 'Modulation (3rd CV) of the selected track']]
		.forEach(([x, title], j) => {
			P.panel([2300 + j * 160, 20, 150, 100], [x, MOD_Y, MOD_W, MOD_H]);
			const c = P.comment(title, 2300 + j * 160, 130, 150, [x + 8, MOD_Y + 4, MOD_W - 16, 20]);
			if (x === RX) P.name(c, 'rhytitle');   // gp_phase.js lo riscrive sulle tracce in phasing
			if (x === SX) P.name(c, 'sndtitle');   // gp_sound.js lo riscrive quando il motore della traccia è spento
		});
	const ring = P.v8ui('gp_ring.js', 1, [1410, 20, 230, 264], [RX + 8, MOD_Y + 28, 210, 232]);
	P.link(eng, 1, ov, 0); P.link(eng, 1, ring, 0); P.link(ov, 0, eng, 0);
	// anteprima della modulazione: stessa v8ui in vista "mod", sopra la matrice del pannello Modulation
	const modv = P.hint(P.v8ui('gp_ring.js', 1, [1410, 300, 230, 64], [MX + 8, MOD_Y + 54, 434, 64]), HINTS.modview);
	P.link(eng, 1, modv, 0); P.link(modv, 0, eng, 0);   // sorgente steps: modseq <passo> <valore>
	const mvb = P.obj('loadbang', 1650, 260);
	const mvm = P.msg('view mod', 1650, 290);
	P.link(mvb, 0, mvm, 0); P.link(mvm, 0, modv, 0);
	P.comment('click a row = select  |  P = phase (follow another track)  |  M = mute  |  S = solo (several allowed)  |  R = randomize', 760, 290, 620, [10, 342, 640, 20],
		{ textcolor: GREY });

	// ---- pannello di dettaglio della traccia selezionata ----
	const drt = P.obj('route d g', 760, 330);
	P.link(eng, 1, drt, 0);
	const grt = P.obj('route root scale keys', 1000, 330);
	P.link(drt, 1, grt, 0); P.link(grt, 0, root, 0); P.link(grt, 1, scale, 0);
	const prt = P.obj('route ' + DETAIL.join(' '), 760, 370);
	P.link(drt, 0, prt, 0);

	const ui = {};
	// modulo Rhythm: a destra del cerchio le manopole di ritmo e melodia, 4 per riga, sotto la tastiera
	const DX = RX + 226, DY = MOD_Y + 28;
	let gx = 760;
	GROUPS.flatMap(([, params]) => params).forEach(([name, label, lo, hi, opts], i) => {
		ui[name] = P.hint(P.dial(name, label, lo, hi, gx + i * 60, 450,
			[DX + (i % 4) * 54, DY + Math.floor(i / 4) * 54, 44, 48], opts), HINTS[name]);
	});
	// phasing "in place": controlli nascosti finché la traccia selezionata non segue un'altra (gp_phase.js)
	PHASE_DIALS.forEach(([name, label, lo, hi, col, row], i) => {
		ui[name] = P.hide(P.hint(P.dial(name, label, lo, hi, gx + i * 60, 1700, [DX + col * 54, DY + row * 54, 44, 48], { color: AMBER }), HINTS[name]));
	});
	ui.hold = P.hide(P.hint(P.ltext('hold', 'Hold', [gx + 260, 1700, 50, 20], [DX, DY + 112, 60, 20], AMBER), HINTS.hold));
	const rsy = P.hide(P.hint(P.lbutton('resync', 'Resync', [gx + 320, 1700, 50, 20], [DX + 66, DY + 112, 60, 20]), HINTS.resync));
	ui.stay = P.hide(P.hint(P.ltext('stay', 'Stop at 0', [gx + 380, 1700, 60, 20], [DX + 132, DY + 112, 78, 20], AMBER), HINTS.stay));
	const rsm = P.msg('ps resync 1', gx + 320, 1730);
	P.link(rsy, 0, rsm, 0); P.link(rsm, 0, eng, 0);
	const phs = P.obj('v8 gp_phase.js', gx + 460, 1700);
	const phn = P.hide(P.name(P.comment('', gx + 460, 1730, 200, [DX, DY + 138, 200, 20], { textcolor: AMBER }), 'phnext'));
	P.link(eng, 1, phs, 0); P.link(phs, 0, phn, 0);
	gx += 12 * 60 + 20;
	// chord per terze o da insiemi, nel titolo del modulo; fascia Harmony sotto i tre moduli (gp_harmony.js)
	ui.sets = P.hint(P.tab('sets', ['thirds', 'sets'], [gx + 100, 1760, 100, 18], [RX + 342, MOD_Y + 4, 100, 18], 0), HINTS.sets);
	const hst = P.hint(P.v8ui('gp_harmony.js', 1, [760, 1800, 1370, 58], [RX, MOD_Y + MOD_H + 5, 1370, 58]), HINTS.harmony);
	P.link(eng, 1, hst, 0); P.link(hst, 0, eng, 0);
	// tastiera: le note accese sono la scala della melodia (globale)
	P.comment('Notes of the scale (click to add / remove)', gx, 420, 300, [DX, DY + 164, 216, 20], { textcolor: GREY, fontsize: 10.0 });
	const keys = P.hint(P.v8ui('gp_keys.js', 1, [gx, 450, 250, 48], [DX, DY + 184, 216, 48]), HINTS.keys);
	P.link(grt, 2, keys, 0); P.link(keys, 0, eng, 0);

	// pannello Modulation (nuova colonna a destra, accanto al cerchio): sorgente, rate e matrice a 5 slot
	// modulo Modulation: sorgente e rate, anteprima (modv, sopra), matrice a 5 slot
	const MMX = MX + 8, MMY = MOD_Y + 28;
	ui.mod = P.hint(P.tab('mod', MOD_NAMES, [1960, 550, 180, 20], [MMX, MMY, 330, 20]), HINTS.mod);
	ui.ratei = P.hint(P.menu('ratei', RATE_NAMES, 2150, 550, [MMX + 338, MMY + 1, 96, 18], 7), HINTS.ratei);
	for (let k = 1; k <= 5; k++) {
		const yy = MMY + 98 + (k - 1) * 26;   // sotto l'anteprima della modulazione (MMY + 26 .. MMY + 90)
		P.comment(String(k), 1960, 560 + k * 30, 20, [MMX, yy, 14, 20], { textcolor: GREY });
		ui['m' + k + 'd'] = P.hint(P.umenu(1980, 560 + k * 30, [MMX + 16, yy, 340, 20]), HINTS.slotd);
		ui['m' + k + 'a'] = P.hint(P.numbox('m' + k + 'a', 'Amt ' + k, -100, 100, 2120, 560 + k * 30, [MMX + 364, yy + 1, 70, 18]), HINTS.slota);
	}
	DETAIL.forEach((name, c) => {
		P.link(prt, c, ui[name], 0);
		const pp = P.obj('prepend ps ' + name, 760 + c * 95, 540);
		P.link(ui[name], 0, pp, 0); P.link(pp, 0, eng, 0);
	});

	// ---- voci + CV ----
	const rev = P.obj('route 1 2 3 4 5 6 7 8', 20, 340);
	P.link(eng, 0, rev, 0);
	// master stereo, come i volumi delle tracce: -6 dB (circa 0.5)
	const master = P.hint(P.gain('master', 'Master', 20, 600, [960, 8, 128, 36], -6, 2), HINTS.master);
	P.comment('Master', 120, 560, 60, [910, 14, 50, 20]);
	const dac = P.ezdac(20, 640, [1094, 8, 40, 40]);
	P.comment('Audio on/off', 70, 652, 100);
	P.link(master, 0, dac, 0); P.link(master, 1, dac, 1);
	const mixs = P.obj('send~ gp_mix', 120, 600);

	// ---- preset: 16 slot nella barra in alto (v8ui gp_preset.js, banco in data/presets/) ----
	const pre = P.hint(P.v8ui('gp_preset.js', 2, [1200, 20, 445, 30], [455, 8, 445, 30]), HINTS.preset);
	P.link(pre, 0, eng, 0); P.link(pre, 1, rev, 0);
   // mix delle tracce: sorgente "mix" della registrazione del sampler

	// per ogni traccia: voce, volume (live.gain~, accanto alla riga della panoramica), CV con le uscite scelte
	const voices = [], fxs = [], browseOpen = [], cdpOpen = [];
	TRACKS.forEach(([label, voice], i) => {
		const x = 20 + i * 150;
		const ry = 76 + i * 33;   // riga della traccia nella panoramica (8 righe da 33 px)
		const v = P.obj(voice, x, 400);
		voices.push(v);
		const fr = P.obj('route fxm', x, 372);   // modulazioni dello slot FX: non devono arrivare alla voce
		P.link(rev, i, fr, 0); P.link(fr, 1, v, 0);
		const g = P.hint(P.gain('vol' + (i + 1), 'Vol ' + (i + 1), x, 430, [1146, ry + 1, 82, 31]), HINTS.vol);
		const fx = fxSlot(P, i, x, ex);   // slot FX della traccia, fra la voce e il volume
		fxs.push(fx);
		P.link(fr, 0, fx, 0);
		P.link(v, 0, fx, 0); P.link(fx, 0, g, 0); P.link(g, 0, master, 0); P.link(g, 0, master, 1);
		const c = P.obj('gp.cv~ ' + (i + 1), x, 520);
		P.link(rev, i, c, 0);
		P.link(g, 0, mixs, 0);
		[['P', 'pout'], ['G', 'gout'], ['M', 'mout']].forEach(([n, msg], k) => {
			const m = P.hint(P.menu('cv' + (i + 1) + '_' + msg, CV_OUTS(n), x + k * 46, 460, [1232 + k * 45, ry + 8, 43, 17]), HINTS[msg]);
			P.hide(m);   // si vedono al posto di INT / MIDI premendo CV (gp_midi.js)
			const pp = P.obj('prepend ' + msg, x + k * 46, 490);
			P.link(m, 0, pp, 0); P.link(pp, 0, c, 0);
			const pu = P.obj('prepend cvout ' + (i + 1) + ' ' + k, x + k * 46, 1240 + k * 24);
			P.link(m, 0, pu, 0); P.link(pu, 0, midiObj, 0);
		});
		// interruttore INT / MIDI, canale memorizzato e pulsante CV: li disegna e li legge gp_midi.js
		const sw = P.hint(P.tab('midi' + (i + 1) + '_sw', ['INT', 'MIDI'], [x, 1320, 78, 18], [1232, ry + 8, 78, 18], 0), HINTS.midisw);
		const mc = P.hint(P.menu('midi' + (i + 1) + '_ch', MIDI_CHANS, x, 1345, [1313, ry + 8, 50, 18], i), HINTS.midich);
		const cb = P.hint(P.lbutton('cv' + (i + 1) + '_btn', 'CV off', [x, 1370, 62, 18], [1368, ry + 8, 62, 18]), HINTS.cvbtn);
		const swp = P.obj('prepend sw ' + (i + 1), x, 1395), mcp = P.obj('prepend chsel ' + (i + 1), x, 1420);
		const cbm = P.msg('cvopen ' + (i + 1), x, 1445);
		P.link(sw, 0, swp, 0); P.link(swp, 0, midiObj, 0); P.link(mc, 0, mcp, 0); P.link(mcp, 0, midiObj, 0);
		P.link(cb, 0, cbm, 0); P.link(cbm, 0, midiObj, 0);
		if (voice.startsWith('gp.smp~')) { const [bo, co] = samplerPanel(P, i, label, v, st, lb, eng); browseOpen.push(bo); cdpOpen.push(co); }
	});
	P.comment('Vol (dB) · INT = internal sound · MIDI = internal sound off, notes to MIDI out · CV = Eurorack outputs',
		20, 580, 640, [910, 342, 480, 20], { textcolor: GREY });
	const snd = soundPanel(P, voices, eng);
	fxSel.forEach(m => P.link(m, 0, snd, 0));
	// motore interno spento sulle tracce con un canale MIDI (gp_midi.js): active 0/1 a voce e slot FX, grigio nel pannello
	const mact = P.obj('route 1 2 3 4 5 6 7 8', 1200, 240);
	P.link(midiObj, 5, mact, 0); P.link(midiObj, 6, snd, 0);
	voices.forEach((v, i) => { P.link(mact, i, v, 0); P.link(mact, i, fxs[i], 0); });
	sampleBrowser(P, browseOpen, rev, master);
	cdpPanel(P, cdpOpen, rev, master, eng);
	return P;
}

polyVoice().save('gp.poly~.maxpat');
voice('gp_synth', 'gp.synth~', 'Mono synth (gen~ gp_synth): engines VA, FM, Pluck, Macro, FM6, with glide and ADSR. Mod matrix: m_<engine>_<param>.').save('gp.synth~.maxpat');
voice('gp_kick', 'gp.kick~', 'Kick (gen~ gp_kick): engines 808, 909, FM. Mod matrix: m_<engine>_<param>.').save('gp.kick~.maxpat');
voice('gp_snare', 'gp.snare~', 'Snare (gen~ gp_snare): engines 808, 909, Clap. Mod matrix: m_<engine>_<param>.').save('gp.snare~.maxpat');
voice('gp_hat', 'gp.hat~', 'Hihat (gen~ gp_hat): engines 808, Noise, FM. Mod matrix: m_<engine>_<param>.').save('gp.hat~.maxpat');
gendsp('gp_smp', 3);
gendsp('gp_fx', 1);
gendsp('gp_synth', 1);
gendsp('gp_kick', 1);
gendsp('gp_snare', 1);
gendsp('gp_hat', 1);
writeEngineTable();
smp().save('gp.smp~.maxpat');
cv().save('gp.cv~.maxpat');
main().save('Cex_GenPerf_001.maxpat');

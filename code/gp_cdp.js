// gp_cdp.js - Cex_GenPerf_001
// Motore CDP per i sampler (Node for Max, oggetto [node.script]): esegue le ricette di data/cdp_recipes.json,
// cioè catene di programmi CDP8, sul campione del sampler, e salva il risultato in data/samples/cdp/.
//
// Da Max: vedi la sezione Max in fondo (job, recipes, discard; risposte cdp_*).
//
// Da riga di comando (prove):
//   node gp_cdp.js test <in.wav> <id|all> [<in2.wav>] [motion 0-2] [outdir]        ogni ricetta da sola
//   node gp_cdp.js chain <in.wav> <id,id,...> [count] [motion 0-2] [<in2.wav>|-] [outdir]   catena, count copie
//
// Lavoro (job): { steps: [{ recipe, params: {key: valore}, motion: 0|1|2 }] (o recipe/params/motion per una sola),
//                 count (1 = un file, >1 = kit di variazioni), spread, src, src2, bpm, root, mask[12], seed,
//                 outDir, tmpDir, base, cdpDir }
// motion 0 = sober (valori fissi), 1 = unstable, 2 = extreme (i parametri che CDP accetta variabili nel tempo
// diventano file breakpoint: random walk attorno al valore della manopola).

'use strict';
const fs = require('fs');
const path = require('path');
const { execFile } = require('child_process');

let maxApi = null;
try { maxApi = require('max-api'); } catch (e) { maxApi = null; }

// CDP: prima la copia locale nel progetto (externals/cdp, esclusa da git), poi l'installazione su X:
const CDP_DIRS = [path.resolve(__dirname, '..', 'externals', 'cdp'), 'D:/Musica Elettronica/Strumenti/CDP8/CDPR8/_cdp/_cdprogs'];
const DEFAULT_CDP = CDP_DIRS.find(d => fs.existsSync(path.join(d, 'pvoc.exe'))) || CDP_DIRS[0];

// ---------- percorsi: Max chiama "server:/cartella/..." i percorsi di rete ----------
function nodePath(p) {
	p = String(p || '');
	const m = p.match(/^([^:\/\\]{2,}):\/(.*)$/);   // "CexStation:/WorkAI/x" -> "//CexStation/WorkAI/x"
	return m ? '//' + m[1] + '/' + m[2] : p;
}

// ---------- wav ----------
function readWav(file) {
	const b = fs.readFileSync(file);
	if (b.toString('ascii', 0, 4) !== 'RIFF' || b.toString('ascii', 8, 12) !== 'WAVE') throw new Error('not a wav file: ' + file);
	let o = 12, fmt = 0, ch = 0, sr = 0, bits = 0, data = null;
	while (o + 8 <= b.length) {
		const id = b.toString('ascii', o, o + 4), len = b.readUInt32LE(o + 4);
		if (id === 'fmt ') {
			fmt = b.readUInt16LE(o + 8); ch = b.readUInt16LE(o + 10); sr = b.readUInt32LE(o + 12); bits = b.readUInt16LE(o + 22);
			if (fmt === 0xFFFE && len >= 26) fmt = b.readUInt16LE(o + 32);
		} else if (id === 'data') { data = b.subarray(o + 8, Math.min(b.length, o + 8 + len)); break; }
		o += 8 + len + (len & 1);
	}
	if (!data || !ch) throw new Error('bad wav: ' + file);
	const bps = bits / 8, n = Math.floor(data.length / (bps * ch));
	const get = fmt === 3 && bits === 32 ? (x) => data.readFloatLE(x)
		: fmt === 3 && bits === 64 ? (x) => data.readDoubleLE(x)
		: bits === 16 ? (x) => data.readInt16LE(x) / 32768
		: bits === 24 ? (x) => data.readIntLE(x, 3) / 8388608
		: bits === 32 ? (x) => data.readInt32LE(x) / 2147483648
		: bits === 8 ? (x) => (data.readUInt8(x) - 128) / 128 : null;
	if (!get) throw new Error('unsupported wav format (' + fmt + ', ' + bits + ' bit): ' + file);
	const chans = [];
	for (let c = 0; c < ch; c++) {
		const a = new Float32Array(n);
		for (let i = 0; i < n; i++) a[i] = get((i * ch + c) * bps);
		chans.push(a);
	}
	return { sr, chans, n };
}
function writeWav24(file, sr, chans) {
	const ch = chans.length, n = chans[0].length, data = n * ch * 3;
	const b = Buffer.alloc(44 + data);
	b.write('RIFF', 0); b.writeUInt32LE(36 + data, 4); b.write('WAVE', 8);
	b.write('fmt ', 12); b.writeUInt32LE(16, 16); b.writeUInt16LE(1, 20); b.writeUInt16LE(ch, 22);
	b.writeUInt32LE(sr, 24); b.writeUInt32LE(sr * ch * 3, 28); b.writeUInt16LE(ch * 3, 32); b.writeUInt16LE(24, 34);
	b.write('data', 36); b.writeUInt32LE(data, 40);
	let o = 44;
	for (let i = 0; i < n; i++)
		for (let c = 0; c < ch; c++) {
			const v = Math.max(-1, Math.min(1, chans[c][i]));
			b.writeIntLE(Math.round(v * 8388607), o, 3);
			o += 3;
		}
	fs.writeFileSync(file, b);
}
const mono = w => {
	if (w.chans.length === 1) return w.chans[0];
	const a = new Float32Array(w.n);
	for (const c of w.chans) for (let i = 0; i < w.n; i++) a[i] += c[i] / w.chans.length;
	return a;
};

// ricampionamento lineare (basta per il secondo suono degli ibridi)
function resample(a, from, to) {
	const n = Math.max(1, Math.round(a.length * to / from)), o = new Float32Array(n), r = from / to;
	for (let i = 0; i < n; i++) {
		const x = i * r, j = Math.floor(x), f = x - j;
		o[i] = (a[j] || 0) * (1 - f) + (a[j + 1] || 0) * f;
	}
	return o;
}

// ---------- numeri casuali ripetibili ----------
function rng(seed) {
	let s = (seed >>> 0) || 1;
	return () => { s ^= s << 13; s >>>= 0; s ^= s >>> 17; s ^= s << 5; s >>>= 0; return s / 4294967296; };
}

// ---------- ricette ----------
function loadRecipes(file) {
	const j = JSON.parse(fs.readFileSync(file, 'utf8'));
	return j.recipes;
}

// valori dei parametri: manopole, poi limiti; ctx per le espressioni
function paramValues(r, given) {
	const p = {};
	for (const q of r.params || []) {
		let v = given && given[q.key] !== undefined ? +given[q.key] : q.def;
		if (!isFinite(v)) v = q.def;
		v = Math.max(q.min, Math.min(q.max, v));
		if (q.int) v = Math.round(v);
		p[q.key] = v;
	}
	return p;
}
// breakpoint: random walk attorno a v, depth 0.25 (unstable) o 0.6 (extreme) dell'intervallo utile
function breakpoints(q, v, depth, T, rand) {
	const lines = [], N = 24;
	let w = 0;
	const span = q.min < 0 ? (q.max - q.min) / 2 : Math.max(Math.abs(v), (q.max - q.min) * 0.1);
	for (let i = 0; i <= N; i++) {
		w = Math.max(-1, Math.min(1, w + (rand() * 2 - 1) * 0.5));
		let x = v + w * depth * span;
		x = Math.max(q.min, Math.min(q.max, x));
		if (q.int) x = Math.round(x);
		lines.push((T * i / N).toFixed(4) + ' ' + (q.int ? x : +x.toFixed(5)));
	}
	return lines.join('\n') + '\n';
}

// note della scala (pitch class assolute accese in mask) fra lo e hi (MIDI)
function scaleNotes(root, mask, lo, hi) {
	const out = [];
	for (let n = lo; n <= hi; n++) if (mask[((n % 12) + 12) % 12]) out.push(n);
	return out.length ? out : [lo + root];
}
const mtof = m => 440 * Math.pow(2, (m - 69) / 12);

// file di dati generati per le ricette: @data:<nome>
const DATA = {
	scale_midi: c => scaleNotes(c.root, c.mask, 24, 108).join('\n') + '\n',
	scale_hz: c => scaleNotes(c.root, c.mask, 24, 108).map(m => mtof(m).toFixed(3)).join('\n') + '\n',
	// filtri risonanti: due ottave di scala dall'ottava scelta (p.oct), una riga a 0 e una alla fine
	varibank: c => {
		const lo = 12 * (c.p.oct + 1) + c.root, notes = scaleNotes(c.root, c.mask, lo, lo + 24);
		const pairs = notes.map(n => n + ' 1').join(' ');
		return '0 ' + pairs + '\n' + (c.dur * 64 + 10).toFixed(3) + ' ' + pairs + '\n';
	},
	// freeze dal punto p.at (frazione della durata, dopo lo stretch) fino alla fine
	freeze: c => 'a' + Math.max(0.02, c.dur * (c.p.stretch || 1) * c.p.at).toFixed(4) + '\n',
	// tagli per stutter: ogni 1/16 (o dur/8 se il campione è corto)
	slices: c => {
		let st = c.step;
		if (c.dur / st < 4) st = c.dur / 8;
		const t = [];
		for (let x = st; x < c.dur - 0.02; x += st) t.push(x.toFixed(4));
		if (!t.length) t.push((c.dur / 2).toFixed(4));
		return t.join('\n') + '\n';
	},
	// repeater: fino a 4 elementi lungo il campione, lunghi p.seg sedicesimi, ripetuti p.count volte ogni 1/16
	repeats: c => {
		const len = Math.max(0.012, Math.min(c.dur * 0.25, c.step * c.p.seg));
		const k = Math.max(1, Math.min(4, Math.floor(c.dur / (len * 2))));
		const out = [];
		for (let i = 0; i < k; i++) {
			const s = Math.min(c.dur - len - 0.001, i * c.dur / k);
			out.push([Math.max(0, s).toFixed(4), (Math.max(0, s) + len).toFixed(4), c.p.count, Math.max(len, c.step).toFixed(4)].join(' '));
		}
		return out.join('\n') + '\n';
	},
	// cristallo: 6 vertici casuali dentro la sfera, inviluppo degli eventi
	vdat: c => {
		const r = rng(c.seed + 7), v = [];
		while (v.length < 6) {
			const x = r() * 1.6 - 0.8, y = r() * 1.6 - 0.8, z = r() * 1.6 - 0.8;
			if (x * x + y * y + z * z < 0.8) v.push(x.toFixed(3) + ' ' + y.toFixed(3) + ' ' + z.toFixed(3));
		}
		const ed = Math.max(0.05, Math.min(c.dur, 1.5));
		return v.join('\n') + '\n0 0\n0.005 1\n' + (ed * 0.3).toFixed(3) + ' 0.5\n' + ed.toFixed(3) + ' 0\n';
	}
};

// ---------- esecuzione ----------
function run(cdpDir, cwd, args, log) {
	const exe = path.join(cdpDir, args[0] + '.exe');
	log.push(args.map(a => /\s/.test(a) ? '"' + a + '"' : a).join(' '));
	return new Promise((res, rej) => {
		execFile(exe, args.slice(1), { cwd, windowsHide: true, timeout: 180000, maxBuffer: 8 << 20,
			env: Object.assign({}, process.env, { CDP_MEMORY_BBSIZE: '1024' }) }, (err, out, er) => {
			const txt = (String(out || '') + String(er || '')).replace(/\r/g, '').trim();
			if (err && !txt) return rej(new Error(args[0] + ': ' + err.message));
			res(txt);
		});
	});
}

// una ricetta su un file (o.src, percorso Node): lavora nella cartella o.tmp (svuotata) e torna
// il risultato non normalizzato { w: {sr, chans, n}, p: parametri usati }
async function runRecipe(r, o) {
	const { cdpDir, tmp, log } = o, say = o.say || (() => { });
	fs.mkdirSync(tmp, { recursive: true });
	for (const f of fs.readdirSync(tmp)) try { fs.unlinkSync(path.join(tmp, f)); } catch (e) { }
	const seed = o.seed || 1;
	const rand = rng(seed);

	// sorgente in mono, 24 bit (formato che CDP legge di sicuro)
	const w = readWav(o.src);
	writeWav24(path.join(tmp, 'in.wav'), w.sr, [mono(w)]);
	const dur = w.n / w.sr;
	if (r.pair) {
		if (!o.src2) throw new Error('this recipe needs the other sampler loaded');
		const w2 = readWav(o.src2);
		let m2 = mono(w2);
		if (w2.sr !== w.sr) m2 = resample(m2, w2.sr, w.sr);   // gli ibridi vogliono la stessa frequenza
		writeWav24(path.join(tmp, 'in2.wav'), w.sr, [m2]);
	}
	const bpm = +o.bpm || 120;
	const p = paramValues(r, o.params);
	// parametri in finestre di analisi (win): CDP accetta al massimo il numero di finestre del file;
	// stima prudente con hop = points/4 (quello reale è più piccolo), così i file corti non vanno fuori range
	const qmax = {};
	for (const q of r.params || []) if (q.win) {
		qmax[q.key] = Math.max(q.min, Math.floor(dur * w.sr / ((r.points || 1024) / 4)) - 1);
		p[q.key] = Math.min(p[q.key], qmax[q.key]);
	}
	const ctx = { p, dur, bpm, beat: 60 / bpm, step: 15 / bpm, seed, root: +o.root || 0,
		mask: (o.mask && o.mask.length === 12) ? o.mask.map(Number) : new Array(12).fill(1), Math };
	const motion = Math.max(0, Math.min(2, +o.motion || 0));
	const depth = [0, 0.25, 0.6][motion];

	let cur = 'in.wav', cur2 = 'in2.wav', k = 0;
	if (r.spectral) {
		say('pvoc anal');
		await run(cdpDir, tmp, ['pvoc', 'anal', '1', 'in.wav', 'in.ana', '-c' + (r.points || 1024)], log);
		cur = 'in.ana';
		if (r.pair) { await run(cdpDir, tmp, ['pvoc', 'anal', '1', 'in2.wav', 'in2.ana', '-c' + (r.points || 1024)], log); cur2 = 'in2.ana'; }
		if (!fs.existsSync(path.join(tmp, cur))) throw new Error('pvoc anal failed');
	}
	const evalExpr = e => Function('c', 'with (c) { return (' + e + '); }')(ctx);
	const fmt = v => typeof v === 'number' ? String(+v.toFixed(6)) : String(v);
	for (const step of r.steps) {
		const ext = step.ana ? '.ana' : '.wav';
		const out = 's' + (++k) + ext;
		const args = [];
		for (let a of step.args) {
			a = a.replace(/@in2/g, cur2).replace(/@in/g, cur).replace(/@out/g, out);
			a = a.replace(/@data:(\w+)/g, (m, name) => {
				const f = 'd' + k + '_' + name + '.txt';
				fs.writeFileSync(path.join(tmp, f), DATA[name](ctx));
				return f;
			});
			// {key}: valore della manopola, o file breakpoint se il parametro può variare e motion > 0
			a = a.replace(/\{(\w+)\}/g, (m, key) => {
				const q = (r.params || []).find(x => x.key === key);
				if (!q) return fmt(evalExpr(key));
				if (q.tv && depth > 0) {
					const f = 'bp' + k + '_' + key + '.txt';
					fs.writeFileSync(path.join(tmp, f), breakpoints(qmax[key] ? Object.assign({}, q, { max: Math.min(q.max, qmax[key]) }) : q, p[key], depth, Math.max(4, dur * 64), rand));
					return f;
				}
				return fmt(p[key]);
			});
			a = a.replace(/\{=([^}]+)\}/g, (m, e) => fmt(evalExpr(e)));
			if (a !== '') args.push(a);
		}
		say(args[0] + (args[1] && !/\./.test(args[1]) ? ' ' + args[1] : ''));
		const txt = await run(cdpDir, tmp, args, log);
		if (!fs.existsSync(path.join(tmp, out))) {
			const last = txt.split('\n').filter(l => l.trim()).slice(-3).join(' | ');
			throw new Error(args[0] + ' ' + (args[1] || '') + ': ' + (last || 'no output'));
		}
		cur = out;
	}
	if (r.spectral || cur.endsWith('.ana')) {
		say('pvoc synth');
		await run(cdpDir, tmp, ['pvoc', 'synth', cur, 'out.wav'], log);
		cur = 'out.wav';
		if (!fs.existsSync(path.join(tmp, cur))) throw new Error('pvoc synth failed');
	}
	return { w: readWav(path.join(tmp, cur)), p };
}

// normalizza a -1 dB (0.891 di picco)
function normalize(w) {
	let peak = 0;
	for (const c of w.chans) for (let i = 0; i < w.n; i++) peak = Math.max(peak, Math.abs(c[i]));
	if (w.n === 0 || peak === 0) throw new Error('the result is silent');
	const g = 0.891 / peak;
	for (const c of w.chans) for (let i = 0; i < w.n; i++) c[i] *= g;
}
// valori variati per le copie 2..N di un kit: ogni manopola si sposta a caso di ±amt dell'intervallo
function vary(r, given, rand, amt) {
	const p = paramValues(r, given);
	for (const q of r.params || []) {
		let v = p[q.key] + (rand() * 2 - 1) * amt * (q.max - q.min);
		v = Math.max(q.min, Math.min(q.max, v));
		p[q.key] = q.int ? Math.round(v) : v;
	}
	return p;
}
const VARIANT = ['sober', 'unstable', 'extreme'];
const pad = n => String(n).padStart(2, '0');
const cleanName = s => String(s || 'sample').replace(/\.[^.]*$/, '').replace(/[^\w\-]+/g, '_').slice(0, 40) || 'sample';

// Lavoro: una ricetta o una catena (steps: ogni passo lavora sul risultato del precedente), in 1 copia
// (un .wav + .txt) o in count copie variate (cartella <nome>_kitNN con 01.wav ... e kit.txt, da caricare come kit)
async function render(job, recipes, say) {
	say = say || (() => { });
	const list = job.steps && job.steps.length ? job.steps : [{ recipe: job.recipe, motion: job.motion, params: job.params }];
	if (list.length > 6) throw new Error('too many steps in the chain (max 6)');
	const steps = list.map(s => {
		const r = recipes.find(x => x.id === s.recipe);
		if (!r) throw new Error('unknown recipe ' + s.recipe);
		return { r, motion: Math.max(0, Math.min(2, Math.round(+s.motion || 0))), params: s.params || {} };
	});
	const count = Math.max(1, Math.min(16, Math.round(+job.count || 1)));
	const cdpDir = job.cdpDir || DEFAULT_CDP;
	const tmp = nodePath(job.tmpDir), outDir = nodePath(job.outDir), chainDir = tmp + '_chain';
	fs.mkdirSync(outDir, { recursive: true });
	fs.mkdirSync(chainDir, { recursive: true });
	const src = nodePath(job.src), src2 = job.src2 ? nodePath(job.src2) : null;
	if (steps.some(s => s.r.pair) && !src2) throw new Error('this recipe needs the other sampler loaded');
	const t0 = Date.now();
	const seed0 = job.seed || (1 + Math.floor(Math.random() * 250));
	const base = cleanName(job.base), ids = steps.map(s => s.r.id).join('+');
	let file = null, dir = null, nn = 1;
	if (count === 1) do { file = path.join(outDir, base + '_' + ids + '_' + pad(nn++) + '.wav'); } while (fs.existsSync(file));
	else { do { dir = path.join(outDir, base + '_' + ids + '_kit' + pad(nn++)); } while (fs.existsSync(dir)); fs.mkdirSync(dir); }

	const report = [], files = [];
	let dur = 0;
	try {
		for (let v = 0; v < count; v++) {
			// variazioni: se CDP rifiuta i valori spostati a caso, riprova con altri (al 4° tentativo valori della
			// manopola e solo seed diverso); la prima copia usa sempre i valori delle manopole
			for (let a = 0; ; a++) {
				try {
					await variation(v, a, v > 0 && a < 3);
					break;
				} catch (e) {
					if (v === 0 || a >= 3) throw e;
					say((v + 1) + '/' + count + ' retry: ' + String(e.message).slice(0, 60));
				}
			}
		}
	} catch (e) {
		// kit a metà: niente cartella incompleta
		if (dir) try { fs.rmSync(dir, { recursive: true, force: true }); } catch (e2) { }
		throw e;
	}
	async function variation(v, a, moved) {
		{
			const seed = seed0 + v * 101 + a * 37, vr = rng(seed * 7 + 3);
			const sk = k => (seed + k - 1) % 250 + 1;   // seed per CDP: alcuni programmi accettano solo 0-256
			let cur = src;
			const lines = [];
			for (let k = 0; k < steps.length; k++) {
				const s = steps[k], last = k === steps.length - 1, log = [];
				const params = moved ? vary(s.r, s.params, vr, +job.spread || 0.25) : paramValues(s.r, s.params);
				const pre = (count > 1 ? (v + 1) + '/' + count + ' ' : '') + (steps.length > 1 ? s.r.name + ': ' : '');
				const res = await runRecipe(s.r, { cdpDir, tmp, log, say: x => say(pre + x), src: cur, src2, params,
					motion: s.motion, seed: sk(k), bpm: job.bpm, root: job.root, mask: job.mask });
				normalize(res.w);
				const out = !last ? path.join(chainDir, 'step' + (k + 1) + '.wav') : dir ? path.join(dir, pad(v + 1) + '.wav') : file;
				writeWav24(out, res.w.sr, res.w.chans);
				cur = out;
				lines.push((steps.length > 1 ? 'step ' + (k + 1) + ': ' : 'recipe: ') + s.r.id + ' (' + s.r.name + '), ' + VARIANT[s.motion] +
					', seed ' + sk(k) + ', params ' + JSON.stringify(res.p), ...log.map(l => '  ' + l));
				if (last) { files.push(out); dur = Math.max(dur, res.w.n / res.w.sr); }
			}
			report.push((count > 1 ? '--- ' + pad(v + 1) + '.wav\n' : '') + lines.join('\n'));
		}
	}
	const secs = (Date.now() - t0) / 1000;
	const head = (steps.length > 1 ? 'chain: ' + steps.map(s => s.r.name).join(' > ') : 'recipe: ' + steps[0].r.name) +
		(count > 1 ? '\nkit: ' + count + ' variations (knobs moved at random by ±' + Math.round((+job.spread || 0.25) * 100) + '% of their range after the first)' : '') +
		'\nbpm: ' + (+job.bpm || 120) + '\nsource: ' + (job.srcName || job.src) + (src2 && steps.some(s => s.r.pair) ? '\nsource 2: ' + (job.src2Name || job.src2) : '') +
		'\nrender: ' + secs.toFixed(1) + ' s\ncommands run in ' + tmp + '\n\n';
	fs.writeFileSync(dir ? path.join(dir, 'kit.txt') : file.replace(/\.wav$/, '.txt'), head + report.join('\n\n') + '\n');
	return { file: file || files[0], dir, files, secs, dur };
}

// ---------- Max ----------
// Il pannello manda:  job (il lavoro in JSON nel Dict gp_cdpjob) | recipes | discard <wav o cartella del kit>
// Risposte (prefisso cdp_ per non toccare i nomi riservati di v8ui):
//   cdp_recipe <i> <id> <gruppo> <nome> <descrizione> <pair>
//   cdp_param <i> <j> <chiave> <etichetta> <min> <max> <def> <x> <int> <tv>      cdp_recipesdone <n>
//   cdp_status <testo> | cdp_done <wav> <secondi> <durata> | cdp_kit <cartella> <secondi> <n> | cdp_error <testo>
const ROOT = path.resolve(__dirname, '..');
const maxPath = p => String(p).replace(/\\/g, '/').replace(/^\/\/([^\/]+)\/(.*)$/, '$1:/$2');   // inverso di nodePath
if (maxApi) {
	let recipes = [];
	const RESP = (...a) => maxApi.outlet(...a);
	const sendRecipes = () => {
		try {
			recipes = loadRecipes(path.join(ROOT, 'data', 'cdp_recipes.json'));
			recipes.forEach((r, i) => {
				RESP('cdp_recipe', i, r.id, r.group, r.name, r.desc, r.pair ? 1 : 0);
				(r.params || []).forEach((q, j) => RESP('cdp_param', i, j, q.key, q.label, q.min, q.max, q.def,
					q.x !== undefined ? q.x : q.def, q.int ? 1 : 0, q.tv ? 1 : 0));
			});
			RESP('cdp_recipesdone', recipes.length);
		} catch (e) { RESP('cdp_error', 'recipes: ' + e.message); }
	};
	maxApi.addHandler('recipes', sendRecipes);
	let busy = false;
	const OUT = path.join(ROOT, 'data', 'samples', 'cdp');
	// job: il lavoro è nel Dict gp_cdpjob (chiave json), scritto dal pannello:
	//   { steps: [{ recipe, motion, params: {chiave: valore} }], count, src, src2, bpm, root, mask[12], base }
	maxApi.addHandler('job', async () => {
		if (busy) { RESP('cdp_error', 'a render is already running'); return; }
		busy = true;
		try {
			if (!recipes.length) recipes = loadRecipes(path.join(ROOT, 'data', 'cdp_recipes.json'));
			const d = await maxApi.getDict('gp_cdpjob');
			const spec = JSON.parse(String(d && d.json || '{}'));
			const job = Object.assign({}, spec, { srcName: spec.base, outDir: OUT, tmpDir: path.join(ROOT, 'data', 'cdp_tmp', 'work') });
			const res = await render(job, recipes, s => RESP('cdp_status', 'running ' + s + '...'));
			if (res.dir) RESP('cdp_kit', maxPath(res.dir), +res.secs.toFixed(1), res.files.length);
			else RESP('cdp_done', maxPath(res.file), +res.secs.toFixed(1), +res.dur.toFixed(2));
		} catch (e) {
			try { fs.writeFileSync(path.join(ROOT, 'data', 'cdp_tmp', 'last_error.txt'), String(e && e.stack || e) + '\n' + JSON.stringify(e)); } catch (_) {}
			RESP('cdp_error', String(e && e.message || e).replace(/\s+/g, ' ').slice(0, 300));
		}
		busy = false;
	});
	// discard: un .wav (con il suo .txt) o una cartella di kit, solo dentro data/samples/cdp
	maxApi.addHandler('discard', (file) => {
		const f = path.resolve(nodePath(file));
		if (!f.toLowerCase().startsWith(path.resolve(OUT).toLowerCase() + path.sep)) { RESP('cdp_error', 'not a CDP result: ' + file); return; }
		try {
			if (fs.existsSync(f) && fs.statSync(f).isDirectory()) fs.rmSync(f, { recursive: true, force: true });
			else for (const x of [f, f.replace(/\.wav$/i, '.txt')]) try { fs.unlinkSync(x); } catch (e) { }
		} catch (e) { RESP('cdp_error', 'discard: ' + e.message); return; }
		RESP('cdp_status', 'discarded');
	});
	setTimeout(sendRecipes, 300);   // all'avvio: il pannello riceve subito le ricette
}

// ---------- prove da riga di comando ----------
if (!maxApi && require.main === module && process.argv[2] === 'test') {
	(async () => {
		const [, , , src, which, src2, motion, outDir] = process.argv;
		const root = path.resolve(__dirname, '..');
		const recipes = loadRecipes(path.join(root, 'data', 'cdp_recipes.json'));
		const list = which === 'all' ? recipes : recipes.filter(r => which.split(',').includes(r.id));
		let ok = 0;
		for (const r of list) {
			try {
				const res = await render({ recipe: r.id, motion: +(motion || 0), src, src2: src2 && src2 !== '-' ? src2 : null,
					bpm: 120, root: 9, mask: [1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1],   // la minore
					seed: 11, outDir: outDir || path.join(root, 'data', 'cdp_test'), tmpDir: path.join(root, 'data', 'cdp_tmp'), base: 'test' }, recipes);
				console.log('OK   ' + r.id.padEnd(14) + res.secs.toFixed(1).padStart(5) + ' s  out ' + res.dur.toFixed(2) + ' s');
				ok++;
			} catch (e) { console.log('FAIL ' + r.id.padEnd(14) + String(e.message).slice(0, 220)); }
		}
		console.log(ok + '/' + list.length + ' ok');
	})();
}

if (!maxApi && require.main === module && process.argv[2] === 'chain') {
	(async () => {
		const [, , , src, ids, count, motion, src2, outDir] = process.argv;
		const root = path.resolve(__dirname, '..');
		const recipes = loadRecipes(path.join(root, 'data', 'cdp_recipes.json'));
		try {
			const res = await render({ steps: ids.split(',').map(id => ({ recipe: id, motion: +(motion || 0) })), count: +(count || 1),
				src, src2: src2 && src2 !== '-' ? src2 : null, bpm: 120, root: 9, mask: [1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1], seed: 11,
				outDir: outDir || path.join(root, 'data', 'cdp_test'), tmpDir: path.join(root, 'data', 'cdp_tmp', 'work'), base: 'test' },
				recipes, s => console.log('  ' + s));
			console.log('OK ' + (res.dir || res.file) + '  ' + res.files.length + ' file, ' + res.secs.toFixed(1) + ' s');
		} catch (e) { console.log('FAIL ' + e.message); }
	})();
}

module.exports = { render, loadRecipes, readWav, writeWav24 };

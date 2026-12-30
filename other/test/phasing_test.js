// phasing_test.js - prova gp_engine.js fuori da Max.
// Uso: node other/test/phasing_test.js [motore vecchio]
// Con il motore vecchio (es. git show 00cedcc:code/gp_engine.js > vecchio.js) controlla anche che a phasing
// spento l'uscita sia identica, messaggio per messaggio.
'use strict';
const fs = require('fs'), vm = require('vm'), path = require('path');
const NEW = path.join(__dirname, '..', '..', 'code', 'gp_engine.js');
let fails = 0;
const ok = (c, t) => { console.log((c ? 'ok    ' : 'FAIL  ') + t); if (!c) fails++; };
const mod = (a, b) => ((a % b) + b) % b;

function load(file, seed) {
	let r = seed >>> 0;
	const M = Object.create(Math);
	for (const k of Object.getOwnPropertyNames(Math)) if (typeof Math[k] === 'function') M[k] = Math[k];
	M.random = () => { r = (r + 0x6D2B79F5) | 0; let t = Math.imul(r ^ (r >>> 15), 1 | r); t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t; return ((t ^ (t >>> 14)) >>> 0) / 4294967296; };
	const store = {}, out = [], posts = [];
	class Dict { constructor(n) { this.n = n; } get(k) { return store[this.n + k]; } set(k, v) { store[this.n + k] = v; } }
	const c = { Math: M, Dict, outlet: (...a) => out.push(a), post: s => posts.push(s), console };
	vm.createContext(c);
	vm.runInContext(fs.readFileSync(file, 'utf8') + '\n;this.T=()=>tracks;this.TK=()=>tick;', c);
	return { c, out, posts, store, take: () => out.splice(0) };
}
// un passo: note, gate e colpi di ogni traccia
function step(e) {
	e.take(); e.c.bang();
	const o = e.take(), r = { note: {}, notes: {}, gate: {}, num: {}, play: null, msgs: o };
	for (const m of o) {
		if (m[0] === 0 && r[m[2]] && typeof m[1] === 'number' && m[2] !== 'play') r[m[2]][m[1]] = m.slice(3);
		if (m[0] === 0 && m[2] === 'stepnum') r.num[m[1]] = m[3];
		if (m[1] === 'play') r.play = m.slice(2);
	}
	return r;
}
const set = (e, t, o) => { for (const k in o) e.c.p(t, k, o[k]); };

// 1. phasing spento = motore vecchio
if (process.argv[2]) {
	let same = 0, N = 60, msgs = 0;
	const KNOWN = new Set(['sets', 'phase', 'src', 'every', 'slip', 'offs', 'hold', 'stay']);
	const clean = o => o.filter(m => !(m[0] === 1 && (KNOWN.has(m[2]) || m[1] === 'phnext' || /^h(left|pend|chord)?$/.test(m[1]))));
	for (let k = 0; k < N; k++) {
		const A = load(path.resolve(process.argv[2]), k), B = load(NEW, k);
		let q = k * 7919 + 1; const rnd = n => (q = (q * 48271) % 2147483647) % n;
		const both = f => { f(A); f(B); };
		const P = { len: 32, hits: 33, rot: 32, prob: 101, div: 5, gate: 101, loop: 17, lock: 101, oct: 10, range: 25, chord: 5, arp: 7, mod: 6, rate: 65, m1a: 201, m2a: 201 };
		const drive = () => { const t = 1 + rnd(8), n = Object.keys(P)[rnd(16)], v = rnd(P[n]) - (n[0] === 'm' && n[2] === 'a' ? 100 : 0); both(e => e.c.p(t, n, v)); };
		for (let i = 0; i < 80; i++) drive();
		both(e => { e.c.g('scale', k % 9); e.c.p(1, 'm1d', 16); e.c.p(2, 'm1d', 15); e.c.p(3, 'm2d', 13); });
		for (let i = 0; i < 600; i++) {
			if (i % 23 === 0) drive();
			if (i % 97 === 0) { const t = 1 + rnd(8); both(e => e.c.p(t, i % 2 ? 'mute' : 'solo', rnd.x = (i / 97) & 1)); }
			if (i === 300) both(e => e.c.reset());
			if (i === 400) both(e => e.c.rnd(1 + k % 8));
			both(e => e.c.bang());
		}
		both(e => { e.c.savestate(); e.c.loadstate(); });
		const a = JSON.stringify(clean(A.take())), oB = clean(B.take()), b = JSON.stringify(oB);
		msgs += oB.length; if (a === b) same++;
	}
	ok(same === N, `phasing off = old engine: ${same}/${N} runs, ${msgs} messages`);
}

// 2. la copia suona l'originale spostato, passo per passo, per tutti gli sfasamenti
{
	let bad = 0, tot = 0, runs = 0;
	for (const [L, H] of [[12, 7], [16, 5], [8, 3], [5, 4], [1, 1], [32, 13]]) for (const slip of [1, -1, 2, -4, 3]) for (const div of [1, 3]) {
		const e = load(NEW, 5 + runs++);
		e.c.g('scale', 2);
		set(e, 5, { len: L, hits: H, rot: 2, div, range: 14, loop: 7, lock: 60, prob: 80, oct: 4 });
		set(e, 2, { src: 5, phase: 1, every: 2, slip, oct: 6, div: 7, len: 9, hits: 2 });
		const src = [], offs = [];
		for (let i = 0; i < L * 2 * div * (L + 3); i++) {
			const r = step(e);
			if (i % div) { if (r.gate[2] || r.play[1] !== -1) bad++; continue; }
			const n = i / div, o = e.c.T()[1].p.offs; src[n] = r.note[5] ? r.note[5][0] : null;
			if (n % (L * 2) === 0) offs.push(o);
			const m = n - mod(-o, L);
			if (m < 0) continue;
			tot++;
			const g = r.note[2] ? r.note[2][0] : null;
			if (src[m] === null ? g !== null : g !== src[m] + 24) bad++;
		}
		const want = offs.map((_, k) => mod(k * slip, L));
		if (offs.join() !== want.join()) { bad++; console.log(L, slip, div, offs.join(), want.join()); }
	}
	ok(!bad, `copy = original shifted: ${runs} setups, ${tot} steps`);
}
// 3. accordi, arpeggio, campionatore, percussioni
{
	const e = load(NEW, 3); e.c.g('scale', 1);
	set(e, 3, { len: 7, hits: 5, range: 10, chord: 3, lock: 100, oct: 4 });
	set(e, 1, { src: 3, phase: 1, every: 1, oct: 3 }); set(e, 7, { src: 3, phase: 1, hold: 1, offs: 2, oct: 4 });
	set(e, 4, { src: 3, phase: 1, hold: 1, oct: 2 });
	const S = []; let bad = 0;
	for (let i = 0; i < 200; i++) {
		const r = step(e), o = e.c.T()[0].p.offs; S[i] = r.notes[3] || null;
		const m = i - mod(-o, 7), w = m >= 0 ? S[m] : undefined;
		if (w !== undefined && JSON.stringify(w && w.map(x => x - 12)) !== JSON.stringify(r.notes[1] || null)) bad++;
		if (r.notes[7] || r.notes[4]) bad++;
		if (r.gate[7] && r.num[7] !== (i + 2) % 7) bad++;
		if (!!r.gate[4] !== !!r.gate[3]) bad++;
	}
	ok(!bad, 'chords copied, single notes on other voices, sampler step number');
	set(e, 3, { arp: 6, oct: 5 }); set(e, 1, { resync: 1, hold: 1, oct: 4 }); bad = 0; let k = 0;
	for (let i = 0; i < 100; i++) { const r = step(e); if (r.note[3]) { k++; if (!r.note[1] || r.note[1][0] !== r.note[3][0] - 12 || r.notes[1]) bad++; } }
	ok(!bad && k > 50, 'arpeggio copied note by note');
}
// 4. mute e solo dell'originale, prob e gate della copia
{
	const e = load(NEW, 4);
	set(e, 1, { len: 8, hits: 5, range: 7 }); set(e, 2, { src: 1, phase: 1, hold: 1 });
	e.c.p(1, 'mute', 1); let a = 0, b = 0;
	for (let i = 0; i < 80; i++) { const r = step(e); if (r.gate[1] || r.play[8]) a++; if (r.gate[2]) b++; }
	ok(a === 0 && b === 50, 'original muted, copy keeps playing');
	e.c.p(1, 'mute', 0); e.c.p(2, 'solo', 1); a = b = 0;
	for (let i = 0; i < 80; i++) { const r = step(e); if (r.gate[1]) a++; if (r.gate[2]) b++; }
	ok(a === 0 && b === 50, 'copy in solo');
	set(e, 2, { solo: 0, prob: 0 }); b = 0;
	for (let i = 0; i < 80; i++) if (step(e).gate[2]) b++;
	ok(b === 0, 'own probability of the copy');
}
// 5. regole dell'originale, Stop at 0, reset, resync, len più corto
{
	const e = load(NEW, 6), T = () => e.c.T();
	set(e, 1, { len: 6, hits: 4, range: 5 });
	e.c.p(1, 'phase', 1); ok(T()[0].p.src === 2, 'track 1 cannot follow itself'); e.c.p(1, 'phase', 0);
	set(e, 2, { src: 1, phase: 1, every: 1, stay: 1 });
	e.c.p(1, 'phase', 1); ok(!T()[0].p.phase && e.posts.length === 1, 'a followed track cannot follow');
	set(e, 3, { src: 2, phase: 1 }); ok(T()[2].p.src === 4, 'a copy cannot be followed: next valid track');
	e.c.p(3, 'src', 2); ok(T()[2].p.src === 1, 'source knob jumps over invalid tracks');
	for (let i = 0; i < 37; i++) step(e);
	ok(T()[1].p.offs === 0 && T()[1].p.hold === 1, 'Stop at 0 holds at unison');
	for (let i = 0; i < 60; i++) step(e);
	ok(T()[1].p.offs === 0, '... and stays there');
	set(e, 2, { hold: 1, offs: 4 }); for (let i = 0; i < 20; i++) step(e);
	const cyc = []; for (let i = 0; i < 6; i++) cyc.push(!!step(e).gate[2]);
	const c0 = cyc.map((_, i) => cyc[mod(i - e.c.T()[0].step, 6)]);
	e.c.reset(); const after = []; for (let i = 0; i < 6; i++) after.push(!!step(e).gate[2]);
	ok(T()[1].p.offs === 4 && after.join() === c0.join(), 'reset keeps the offset and the copy does not go silent');
	e.c.p(2, 'offs', 31); ok(T()[1].p.offs === 5, 'offset limited to the pattern');
	e.c.p(1, 'len', 4); ok(T()[1].p.offs === 1, 'shorter original: offset wrapped');
	e.c.p(2, 'resync', 1); ok(T()[1].p.offs === 0, 'Resync');
	e.c.p(2, 'phase', 0); const t = T()[1]; ok(t.step === e.c.TK(), 'phasing off: own pattern back in place');
}
// 6. preset: vecchio (senza phasing) e nuovo
{
	const e = load(NEW, 7);
	set(e, 2, { src: 1, phase: 1, offs: 3, every: 9, slip: -2, hold: 1 });
	e.c.savestate(); const s = JSON.parse(e.store['gp_engstatejson']);
	const o = JSON.parse(JSON.stringify(s)); for (const t of o.tracks) for (const n of ['phase', 'src', 'every', 'slip', 'offs', 'hold', 'stay']) delete t.p[n];
	e.store['gp_engstatejson'] = JSON.stringify(o); e.c.loadstate();
	const p = e.c.T()[1].p; ok(p.phase === 0 && p.offs === 0 && p.every === 4 && p.slip === 1, 'old preset: phasing off');
	e.store['gp_engstatejson'] = JSON.stringify(s); e.c.loadstate();
	const q = e.c.T()[1].p; ok(q.phase === 1 && q.offs === 3 && q.every === 9 && q.slip === -2 && q.hold === 1, 'new preset: phasing restored');
	s.tracks[0].p.phase = 1; s.tracks[0].p.src = 2; e.store['gp_engstatejson'] = JSON.stringify(s); e.c.loadstate();
	let fine = true; try { for (let i = 0; i < 50; i++) step(e); } catch (x) { fine = false; }
	ok(fine, 'preset with a loop of copies does not break');
	e.c.newstate(); ok(e.c.T().every(t => !t.p.phase), 'New turns phasing off');
}
console.log(fails ? fails + ' FAILED' : 'all passed'); process.exit(fails ? 1 : 0);

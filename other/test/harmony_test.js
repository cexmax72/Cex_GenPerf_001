// harmony_test.js - prova fuori da Max gli accordi da insiemi (Home / Away) di gp_engine.js e la vista Harmony del Launchpad.
// Uso: node other/test/harmony_test.js
'use strict';
const fs = require('fs'), vm = require('vm'), path = require('path');
const CODE = path.join(__dirname, '..', '..', 'code');
let fails = 0;
const ok = (c, t) => { console.log((c ? 'ok    ' : 'FAIL  ') + t); if (!c) fails++; };
const mod = (a, b) => ((a % b) + b) % b;
function load(file, extra) {
	const store = {}, out = [], posts = [], clk = { t: 1e6 };
	class Dict { constructor(n) { this.n = n; } get(k) { return store[this.n + k]; } set(k, v) { store[this.n + k] = v; } }
	const c = { Dict, outlet: (...a) => out.push(a), post: s => posts.push(s), console, Date: { now: () => clk.t }, arrayfromargs: a => Array.from(a) };
	vm.createContext(c);
	vm.runInContext(fs.readFileSync(path.join(CODE, file), 'utf8') + '\n;' + extra, c);
	return { c, out, posts, store, clk, take: () => out.splice(0) };
}
const engine = () => load('gp_engine.js', 'this.T=()=>tracks;this.H=()=>harm;this.S=()=>SETS;this.G=()=>glob;');
const set = (e, t, o) => { for (const k in o) e.c.p(t, k, o[k]); };
function step(e) {
	e.take(); e.clk.t += 125; e.c.bang();
	const r = { note: {}, notes: {}, h: [] };
	for (const m of e.take()) { if (m[0] === 0 && r[m[2]]) r[m[2]][m[1]] = m.slice(3); else if (m[0] === 1 && m[1] === 'h') r.h.push(m.slice(2)); }
	return r;
}

// 1. ogni accordo contiene le classi di altezza dell'insieme (diritto o a specchio), trasportato sulla nota della melodia
{
	let bad = 0, tot = 0, mirrored = 0;
	for (let i = 0; i < 24; i++) for (const open of [0, 1]) for (const flip of [0, 1]) for (const cnt of [2, 3, 4]) {
		const e = engine(), S = e.c.S()[i], top = S[S.length - 1], inv = S.map(x => top - x).reverse();
		e.c.g('scale', 2);
		set(e, 3, { hits: 16, range: 14, lock: 60, oct: 4, chord: cnt, sets: 1 });
		e.c.h('home', i); e.c.h('hb', 0); e.c.h('open', open); e.c.h('flip', flip);
		for (let n = 0; n < 40; n++) {
			const r = step(e), a = r.notes[3], root = r.note[3][0]; tot++;
			const u = flip && n % 2; if (u) mirrored++;
			const all = cnt === 4 ? Math.max(4, S.length) : cnt, want = new Set((u ? inv : S).slice(0, all).map(x => (root + x) % 12));
			const got = new Set(a.map(x => x % 12));
			if (a.length !== all || a[0] !== root || got.size !== want.size || [...want].some(x => !got.has(x))) bad++;
			if (a.some((x, k) => k && x <= a[k - 1]) || (!open && cnt <= S.length && a[a.length - 1] - root > 11)) bad++;
		}
	}
	ok(!bad && mirrored > 1000, `chords match their set: ${tot} chords, 24 sets`);
}
// 2. In scale
{
	let bad = 0;
	for (let sc = 1; sc < 9; sc++) for (let i = 0; i < 24; i++) {
		const e = engine(); e.c.g('root', sc); e.c.g('scale', sc);
		set(e, 2, { hits: 16, range: 14, sets: 1 }); e.c.h('home', i); e.c.h('hb', 0); e.c.h('fit', 1);
		for (let n = 0; n < 30; n++) { const a = step(e).notes[2]; if (a.some(x => !e.c.G().mask[x % 12]) || new Set(a.map(x => x % 12)).size < e.c.S()[i].length) bad++; }
	}
	ok(!bad, 'In scale: every note belongs to the scale and no note is lost');
	const e = engine(); e.c.g('scale', 9); for (let k = 0; k < 12; k++) e.c.g('key', k);
	set(e, 1, { hits: 16, sets: 1 }); e.c.h('fit', 1); let fine = true; try { for (let n = 0; n < 40; n++) step(e); } catch (x) { fine = false; }
	ok(fine, 'In scale with no lit note does not break');
}
// 3. cambio automatico e a mano
{
	const e = engine(); e.c.h('hb', 3); e.c.h('ab', 1);
	const w = []; for (let n = 0; n < 16 * 9; n++) { step(e); if (n % 16 === 0) w.push(e.c.H().where); }
	ok(w.join('') === '000100010', 'automatic: 3 bars home, 1 away: ' + w.join(''));
	e.c.reset(); ok(e.c.H().where === 0, 'reset goes back home');
	e.c.h('hb', 0); const m = [];
	for (let n = 0; n < 64; n++) { step(e); m.push(e.c.H().where); if (n === 20) e.c.h('where', 1); if (n === 40) e.c.h('where', 0); if (n === 44) e.c.h('where', 1); }
	ok(m.indexOf(1) === 32 && m.lastIndexOf(0) === 31, 'by hand: at the next bar, second thoughts cancel it');
	e.c.h('toggle'); ok(e.c.H().where === 1, 'toggle waits while playing');
	step(e); ok(e.c.H().where === 0, '... and changes at the bar');
	e.clk.t += 5000; e.c.h('where', 1); ok(e.c.H().where === 1, 'clock stopped: at once');
}
// 4. arpeggio, phasing, tracce non synth
{
	const e = engine(); set(e, 1, { hits: 16, range: 0, oct: 4, sets: 1, arp: 1 });
	e.c.h('flip', 0); e.c.h('open', 0); e.c.h('hb', 1); e.c.h('ab', 1);
	const a = []; for (let n = 0; n < 32; n++) a.push(step(e).note[1][0] - 48);
	ok(a.slice(0, 5).join() === '0,1,6,12,0' && a.slice(16, 21).join() === '0,2,4,7,0', 'arpeggio follows the set and restarts on the change');
	const q = engine(); q.c.g('scale', 1);
	set(q, 3, { len: 7, hits: 5, range: 10, lock: 40, oct: 4, sets: 1 }); set(q, 1, { src: 3, phase: 1, every: 1, oct: 3 });
	q.c.h('hb', 1); q.c.h('ab', 1);
	const S = []; let bad = 0, n = 0;
	for (let i = 0; i < 300; i++) { const r = step(q), o = q.c.T()[0].p.offs; S[i] = r.notes[3] || null; const m = i - mod(-o, 7); if (m < 0) continue; n++; if (JSON.stringify(S[m] && S[m].map(x => x - 12)) !== JSON.stringify(r.notes[1] || null)) bad++; }
	ok(!bad, `a phasing copy repeats the set chords: ${n} steps`);
	e.c.p(5, 'sets', 1); ok(e.c.T()[4].p.sets === 0, 'drums and samplers stay on single notes');
	set(e, 2, { chord: 1, sets: 1 }); ok(e.c.T()[1].p.chord === 4, 'sets with one note: chord goes to 4');
	set(e, 2, { sets: 0, chord: 3 }); set(e, 2, { sets: 1 }); ok(e.c.T()[1].p.chord === 3, '... but a chosen number stays');
}
// 5. preset
{
	const e = engine(); set(e, 2, { sets: 1 }); for (const [k, v] of Object.entries({ home: 2, away: 9, where: 1, hb: 5, ab: 0, open: 0, flip: 0, fit: 1 })) e.c.h(k, v);
	e.c.savestate(); const s = e.store.gp_engstatejson; e.c.newstate();
	ok(e.c.H().home === 4 && e.c.T()[1].p.sets === 0, 'New goes back to the start values');
	e.store.gp_engstatejson = s; e.c.loadstate(); const h = e.c.H();
	ok([h.home, h.away, h.where, h.hb, h.ab, h.open, h.flip, h.fit].join() === '2,9,1,5,0,0,0,1' && e.c.T()[1].p.sets === 1, 'preset restored');
	const o = JSON.parse(s); delete o.harm; o.tracks.forEach(t => delete t.p.sets); e.store.gp_engstatejson = JSON.stringify(o); e.c.loadstate();
	ok(e.c.H().home === 4 && e.c.H().where === 0 && !e.c.T()[1].p.sets, 'old preset: thirds');
}
// 6. Launchpad e tabella della fascia
{
	const e = engine(), l = load('gp_launchpad.js', 'this.V=()=>view;this.F=()=>frame();');
	l.c.inlet = 0; l.c.init();
	const pump = () => { for (let k = 0; k < 9; k++) {
		for (const m of l.take()) if (m[0] === 1) e.c[m[1]](...m.slice(2));
		l.c.inlet = 0;
		for (const m of e.take()) if (m[0] === 1) { const [a, ...b] = m.slice(1); if (typeof a === 'number') l.c.list(a, ...b); else if (typeof l.c[a] === 'function') l.c[a](...b); else { l.c.messagename = a; l.c.anything(...b); } }
	} };
	const press = (st, d) => { l.c.inlet = 1; for (const b of [st, d, 127]) l.c.msg_int(b); pump(); };
	e.c.dump(); pump();
	press(0xB0, 93); ok(l.c.V() === 'harm', 'Pattern pressed twice: Harmony view');
	press(0x90, 83); press(0x90, 64 - 10); press(0x90, 21); press(0x90, 27); press(0x90, 18);
	const h = e.c.H();
	ok(h.home === 2 && h.away === 3 && h.open === 0 && e.c.T()[1].p.sets === 1 && h.where === 1, 'pads choose sets, options, tracks and Away');
	const F = l.c.F(); ok(F[83].join() === '127,127,127' && F[54].join() === '127,127,127' && F[25].join() === '0,0,0' && F[18].join() === '8,110,70', 'pads show the state');
	press(0xB0, 93); ok(l.c.V() === 'pat', 'and back to Pattern');
	const tab = f => fs.readFileSync(path.join(CODE, f), 'utf8').match(/const SETS = ([\s\S]*?\]\]);/)[1].replace(/\s/g, '');
	ok(tab('gp_engine.js') === tab('gp_harmony.js'), 'same table of sets in engine and strip');
}
// 7. insiemi gemelli
{
	const e = engine(), S = e.c.S(), iv = s => { const v = [0, 0, 0, 0, 0, 0]; s.forEach((a, i) => s.slice(i + 1).forEach(b => v[Math.min(b - a, 12 - b + a) - 1]++)); return v.join(''); };
	const forms = s => [1, -1].flatMap(d => [...Array(12).keys()].map(t => s.map(x => mod(d * x + t, 12)).sort((a, b) => a - b).join()));
	const seen = []; for (let n = 0; n < 4; n++) { e.c.h('twin', 1); seen.push([e.c.H().home, e.c.H().away]); }
	ok(new Set(seen.map(String)).size === 3 && seen.every(([a, b]) => iv(S[a]) === iv(S[b]) && !forms(S[a]).includes(S[b].join())), 'Twins: same intervals, different shape: ' + seen.join(' | '));
	e.c.h('home', 13); e.c.h('away', 2); e.c.h('twin', 1); ok(e.c.H().home === 13 && e.c.H().away === 12, 'Twins keeps a Home that has one');
}
console.log(fails ? fails + ' FAILED' : 'all passed'); process.exit(fails ? 1 : 0);

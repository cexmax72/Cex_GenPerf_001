// genera_schema_launchpad.js - Cex_GenPerf_001
// Disegna lo schema della mappatura del Launchpad Mini MK3 (viste Pattern, Edit, Harmony e Phase)
// in ../media/launchpad_mappatura.svg, usato nel README.
// Le luci vengono da ../code/gp_launchpad.js, eseguito qui con un finto Launchpad: se cambiano i colori basta
// rilanciare. Le scritte sui pad sono qui sotto. Ogni pad e ogni tasto viene anche premuto: uno che fa qualcosa
// e non ha una scritta, o il contrario, è un errore.
// Uso:  node genera_schema_launchpad.js            disegno e controllo
//       node genera_schema_launchpad.js --check    solo controllo, con i messaggi mandati da ogni riga
'use strict';
const fs = require('fs'), vm = require('vm'), path = require('path');
const CODE = path.resolve(__dirname, '..', 'code'), OUT = path.resolve(__dirname, '..', 'media', 'launchpad_mappatura.svg');
const SCRIPT = fs.readFileSync(path.join(CODE, 'gp_launchpad.js'), 'utf8'), CHECK = process.argv.includes('--check');
const SETS = vm.runInNewContext(/const SETS = (\[\[[\s\S]*?\]\]);/.exec(fs.readFileSync(path.join(CODE, 'gp_engine.js'), 'utf8'))[1]).map(s => '(' + s.join('') + ')');
let errors = 0;
const error = s => { errors++; console.log('ERRORE ' + s); };

// ---------- stato di esempio e scritte ----------
const NAMES = ['1 Bass synth', '2 Lead synth', '3 Poly synth', '4 Kick', '5 Snare', '6 Hihat', '7 Sampler A', '8 Sampler B'];
const TR = [[16, 5, 0], [13, 5, 2], [12, 7, 0], [16, 4, 0], [16, 2, 4], [16, 11, 0], [12, 5, 1], [7, 3, 0]];   // steps, hits, rotate
const TOP = ['Play', 'Reset', 'Pattern', 'Edit', 'Solo', '<', '>', 'Mute'];
const row = (l, s, p) => ({ l, s, p }), none = n => new Array(n).fill(null), nums = (a, n) => Array.from({ length: n }, (_, i) => String(a + i));
const setRows = l => [0, 8, 16].map((o, i) => row(i ? '' : l, `sets ${o + 1}-${Math.min(o + 8, SETS.length)}`, Array.from({ length: 8 }, (_, c) => SETS[o + c] || null)));
const VIEWS = [
	{ title: 'Pattern', sub: 'steps of the eight tracks', press: [], sel: 4, rows: NAMES.map(n => row(n, 'steps 1-8', new Array(8).fill(''))),
		foot: ['white = playhead · full colour = hit · dim = empty step · dark = after the end', 'any pad = select the track · < > = pages of 8 steps'] },
	{ title: 'Edit', sub: 'selected track, here 4 Kick', press: [94], sel: 4, rows: [
		row('steps', '', ['4', '6', '8', '10', '12', '16', '24', '32']), row('hits', '', nums(1, 8)), row('rotate', '', nums(0, 8)),
		row('prob %', '', ['12', '25', '37', '50', '62', '75', '87', '100']), row('div', '', ['1', '2', '3', '4', '6', '8', '12', '16']), row('octave', '', nums(1, 8)),
		row('range', '', ['0', '2', '4', '7', '10', '12', '16', '24']), row('lock %', '', ['0', '15', '30', '45', '60', '75', '90', '100'])],
		foot: ['white = current value · < > = previous / next track', 'double tap on the right column = open Edit on that track'] },
	{ title: 'Harmony', sub: 'press Pattern again', press: [93], sel: 3, rows: [...setRows('Home set'), ...setRows('Away set'),
		row('Options', 'thirds / sets on 1-3', ['Open', 'Mirror', 'In scale', 'Twins', null, 'Sets\n1', 'Sets\n2', 'Sets\n3']), row('Home / Away', 'from the next bar', ['Home', 'Home', 'Home', 'Home', 'Away', 'Away', 'Away', 'Away'])],
		foot: ['white = set in use · Home / Away: bright = playing, half = coming at the next bar', '< > = previous / next track'] },
	{ title: 'Phase', sub: 'press Edit again: here 2 follows 1', press: [94, 94], sel: 2, set: ['src', 1, 'every', 4, 'slip', 1, 'offs', 5, 'phase', 1], rows: [
		row('source', 'track to follow', ['1', null, '3', '4', '5', '6', '7', '8']), row('every', 'turns', ['1', '2', '3', '4', '6', '8', '12', '16']), row('slip', 'steps', ['-4', '-3', '-2', '-1', '+1', '+2', '+3', '+4']),
		row('offset', '0-7', nums(0, 8)), row('', '8-15', nums(8, 8)), row('', '16-23', none(8)), row('', '24-31', none(8)), row('commands', '', ['Hold', 'Resync', 'Stop\nat 0', ...none(5)])],
		foot: ['white = current value · the current source again = phasing off', 'offsets up to the length of the source · < > = previous / next track'] }
];

// ---------- il finto Launchpad ----------
function start(v) {
	const led = new Array(100).fill(null).map(() => [0, 0, 0]), out = [];
	const w = { post: s => error(s), inlet: 0, messagename: '', arrayfromargs: a => Array.from(a),
		outlet: (n, ...a) => {
			if (n) { out.push(a.flat().join(' ')); return; }
			const b = a.flat(); if (b[6] === 3) for (let i = 7; i < b.length - 1; i += 5) led[b[i + 1]] = b.slice(i + 2, i + 5);
		} };
	const c = vm.createContext(w), run = s => vm.runInContext(s, c); vm.runInContext(SCRIPT, c);
	const midi = (...b) => { w.inlet = 1; b.forEach(x => run(`msg_int(${x})`)); w.inlet = 0; };
	TR.forEach(([l, h, r], i) => run(`list(${i + 1},"len","set",${l});list(${i + 1},"hits","set",${h});list(${i + 1},"rot","set",${r})`));
	run('list(3,"sets","set",1);list(5,"mute","set",1);h("home","set",4);h("away","set",16)');
	for (let i = 0; v.set && i < v.set.length; i += 2) run(`list(${v.sel},"${v.set[i]}","set",${v.set[i + 1]})`);
	run(`sel(${v.sel});init();transport(1);play(3,3,3,3,3,3,3,3,0,0,0,1,0,0,0,0)`);
	v.press.forEach(cc => midi(0xB0, cc, 127, cc, 0));
	return { led, out, midi, page: () => run('page+view+holdSolo+holdMute') };
}
const padNote = (r, c) => (8 - r) * 10 + c + 1, sideCC = r => (8 - r) * 10 + 9;

// ---------- ogni pad e ogni tasto viene premuto ----------
VIEWS.forEach(v => {
	const press = (st, d) => { const L = start(v); L.out.length = 0; const a = L.page(); L.midi(st, d, 127); const ch = L.page() !== a; L.midi(st, d, 0); return { out: L.out.slice(), ch }; };
	if (CHECK) console.log('\n' + v.title);
	v.rows.forEach((R, r) => {
		const said = R.p.map((t, c) => {
			const q = press(0x90, padNote(r, c)), does = q.out.length > 0 || q.ch;
			if (does !== (t !== null)) error(`${v.title}, riga ${r + 1}, pad ${c + 1} (${t}): ${does ? 'manda ' + q.out : 'non fa niente'}`);
			return q.out.join(' ; ') || '-';
		});
		if (CHECK) console.log(`  riga ${r + 1} ${R.l}: ${said.join(' | ')}`);
	});
	for (let r = 0; r < 8; r++) { const q = press(0xB0, sideCC(r)); if (q.out.join() !== 'sel ' + (r + 1)) error(`${v.title}, tasto a destra ${r + 1}: ${q.out}`); }
	const top = TOP.map((t, i) => { const q = press(0xB0, 91 + i); if (!q.out.length && !q.ch && t !== '<') error(`${v.title}, tasto in alto ${t}: non fa niente`); return `${t}: ${q.out.join(' ; ') || (q.ch ? '(vista, pagina)' : '-')}`; });
	if (CHECK) console.log('  in alto ' + top.join(' | '));
});

// ---------- disegno ----------
const P = 44, G = 6, S = P + G, LX = 124, PANE = LX + 9 * S + 34, HP = 66 + 9 * S + 58, W = 2 * PANE + 10, H = 2 * HP + 6;
const esc = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
// un LED a bassa intensità si vede più di quanto dica il numero: la tinta resta, la luminosità segue una radice
const BASE = [35, 35, 38], rgb = c => { const m = Math.max(...c) / 127, f = m ? Math.sqrt(m) / m : 0; return c.map((v, i) => Math.round(BASE[i] * (1 - Math.sqrt(m)) + 255 * v / 127 * f)); };
function cell(x, y, led, t, round) {
	const c = rgb(led), dark = 0.3 * c[0] + 0.59 * c[1] + 0.11 * c[2] > 150, L = t ? t.split('\n') : [], n = Math.max(0, ...L.map(l => l.length)), fs = n > 7 ? 8.5 : 10;
	return `<rect x="${x}" y="${y}" width="${P}" height="${P}" rx="${round ? P / 2 : 6}" fill="rgb(${c})"/>` +
		L.map((l, i) => `<text x="${x + P / 2}" y="${y + P / 2 + 3.5 + (i - (L.length - 1) / 2) * 11}" class="b${dark ? ' k' : ''}" font-size="${fs}">${esc(l)}</text>`).join('');
}
if (!CHECK) {
	let s = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${H}" width="${W}" height="${H}" font-family="Segoe UI, Helvetica, Arial, sans-serif">
<title>Cex_GenPerf_001, Launchpad Mini MK3</title>
<style>.b{fill:#f2f2f2;text-anchor:middle}.k{fill:#111}.l{font-size:13px;fill:#eee;text-anchor:end}.n{font-size:11px;fill:#a5a5ab;text-anchor:end}.t{font-size:18px;fill:#fff;font-weight:600}.s{font-size:13px;fill:#a5a5ab;font-weight:400}.f{font-size:12px;fill:#a5a5ab}</style>
<rect width="${W}" height="${H}" rx="14" fill="#18181a"/>
`;
	VIEWS.forEach((v, k) => {
		const D = start(v).led, x0 = 14 + (k % 2) * PANE + LX, y0 = 66 + (k >> 1) * HP;
		s += `<text x="${x0}" y="${y0 - 34}" class="t">${v.title} <tspan class="s" dx="8">${esc(v.sub)}</tspan></text><rect x="${x0 - 8}" y="${y0 - 8}" width="${9 * S + 10}" height="${9 * S + 10}" rx="12" fill="#0d0d0f"/>\n`;
		TOP.forEach((t, c) => { s += cell(x0 + c * S, y0, D[91 + c], t, true); });
		s += cell(x0 + 8 * S, y0, D[99], 'logo');
		v.rows.forEach((R, r) => {
			const y = y0 + (r + 1) * S, yy = y + P / 2;
			R.p.forEach((t, c) => { s += cell(x0 + c * S, y, D[padNote(r, c)], t || ''); });
			s += cell(x0 + 8 * S, y, D[sideCC(r)], 'Track\n' + (r + 1), true);
			if (R.l) s += `<text x="${x0 - 16}" y="${yy + (R.s ? -2 : 4)}" class="l">${esc(R.l)}</text>`;
			if (R.s) s += `<text x="${x0 - 16}" y="${yy + (R.l ? 13 : 4)}" class="n">${esc(R.s)}</text>`;
		});
		v.foot.forEach((t, i) => { s += `<text x="${x0}" y="${y0 + 9 * S + 20 + i * 17}" class="f">${esc(t)}</text>`; });
		s += '\n';
	});
	fs.writeFileSync(OUT, s + '</svg>\n', 'utf8');
	console.log('scritto', OUT);
}
console.log(errors + ' errori');
process.exit(errors ? 1 : 0);

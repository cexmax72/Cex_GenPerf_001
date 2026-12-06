// genera_schema_launchpad.js - Cex_GenPerf_001
// Disegna lo schema della mappatura del Launchpad Mini MK3 (viste Pattern ed Edit)
// in ../media/launchpad_mappatura.svg, usato nel README.
// Uso:  node genera_schema_launchpad.js
'use strict';
const fs = require('fs');
const path = require('path');

const OUT = path.resolve(__dirname, '..', 'media', 'launchpad_mappatura.svg');

const KCOL = ['#7F77DD', '#7F77DD', '#7F77DD', '#D85A30', '#D85A30', '#D85A30', '#1D9E75', '#1D9E75'];
const NAMES = ['1 Synth basso', '2 Synth lead', '3 Synth arp', '4 Kick', '5 Snare', '6 Hihat', '7 Sampler A', '8 Sampler B'];
// pattern di default (len, hits, rot) come in gp_engine.js
const TR = [[16, 5, 0], [13, 5, 2], [12, 7, 0], [16, 4, 0], [16, 2, 4], [16, 11, 0], [12, 5, 1], [7, 3, 0]];
const EDIT = [
	['passi', [4, 6, 8, 10, 12, 16, 24, 32], 16],
	['colpi', [1, 2, 3, 4, 5, 6, 7, 8], 4],
	['rotazione', [0, 1, 2, 3, 4, 5, 6, 7], 0],
	['probabilità %', [12, 25, 37, 50, 62, 75, 87, 100], 100],
	['divisore', [1, 2, 3, 4, 6, 8, 12, 16], 1],
	['ottava', [1, 2, 3, 4, 5, 6, 7, 8], 3],
	['ampiezza', [0, 2, 4, 7, 10, 12, 16, 24], 0],
	['lock %', [0, 15, 30, 45, 60, 75, 90, 100], 100]
];
const TOP = ['Play', 'Reset', 'Pat', 'Edit', 'Solo', '<', '>', 'Mute'];

const P = 34, G = 5, R = 6;   // lato pad, spazio, raggio angoli
const isHit = (l, k, r, s) => k > 0 && (((s + r) * k) % l) < k;
const esc = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;');

function grid(x0, y0, view) {
	let s = '';
	const cell = (c, r) => [x0 + c * (P + G), y0 + r * (P + G)];
	// riga in alto (tonda)
	TOP.forEach((t, c) => {
		const [x, y] = cell(c, 0);
		let fill = '#3a3a3c';
		if (c === 0) fill = '#1D9E75';
		if ((view === 'pat' && c === 2) || (view === 'edit' && c === 3)) fill = '#f2f2f2';
		if (c === 4) fill = '#6b5320';
		if (c === 7) fill = '#6e2222';
		s += `<circle cx="${x + P / 2}" cy="${y + P / 2}" r="${P / 2 - 2}" fill="${fill}"/>`;
		if (t) s += `<text x="${x + P / 2}" y="${y + P / 2 + 3.5}" class="b ${fill === '#f2f2f2' ? 'dk' : ''}">${esc(t)}</text>`;
	});
	// logo
	{ const [x, y] = cell(8, 0); s += `<rect x="${x + 4}" y="${y + 4}" width="${P - 8}" height="${P - 8}" rx="4" fill="${view === 'pat' ? KCOL[3] : KCOL[3]}"/>`; }
	for (let r = 0; r < 8; r++) {
		for (let c = 0; c < 8; c++) {
			const [x, y] = cell(c, r + 1);
			let fill = '#2c2c2e', txt = '';
			if (view === 'pat') {
				const [l, k, ro] = TR[r];
				if (c < l) fill = isHit(l, k, ro, c) ? KCOL[r] + (r === 4 ? '55' : '') : KCOL[r] + '33';   // traccia 5 in mute: attenuata
				if (c === 3) fill = '#f2f2f2';
			} else {
				const [, vals, cur] = EDIT[r];
				let idx = -1; vals.forEach((v, i) => { if (v <= cur) idx = i; });
				fill = c <= idx ? (c === idx && vals[c] === cur ? '#f2f2f2' : KCOL[3]) : KCOL[3] + '22';
				txt = String(vals[c]);
			}
			s += `<rect x="${x}" y="${y}" width="${P}" height="${P}" rx="${R}" fill="${fill}"/>`;
			if (txt) s += `<text x="${x + P / 2}" y="${y + P / 2 + 3.5}" class="v ${fill === '#f2f2f2' ? 'dk' : ''}">${txt}</text>`;
		}
		// colonna destra (tonda)
		const [x, y] = cell(8, r + 1);
		let fill, t = '';
		// selezione (bianco) in entrambe le viste; traccia 5 in mute = attenuata
		fill = r === 3 ? '#f2f2f2' : KCOL[r] + (r === 4 ? '33' : '99');
		t = r === 3 ? 'sel' : '';
		s += `<circle cx="${x + P / 2}" cy="${y + P / 2}" r="${P / 2 - 2}" fill="${fill}"/>`;
		if (t) s += `<text x="${x + P / 2}" y="${y + P / 2 + 3.5}" class="b ${fill === '#f2f2f2' ? 'dk' : ''}">${t}</text>`;
	}
	return s;
}

function labels(x0, y0, items) {
	return items.map((t, r) => `<text x="${x0}" y="${y0 + (r + 1) * (P + G) + P / 2 + 4}" class="l">${esc(t)}</text>`).join('');
}

const W = 9 * (P + G) - G;                  // larghezza griglia
const H = 9 * (P + G) - G;
const LX = 118;                             // spazio etichette a sinistra
const pane = 20 + LX + W + 40;
const width = pane * 2;
const height = H + 128;

let svg = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${width} ${height}" width="${width}" height="${height}" font-family="Segoe UI, Helvetica, Arial, sans-serif">
<style>
.b{font-size:9px;fill:#eee;text-anchor:middle}.v{font-size:10px;fill:#eee;text-anchor:middle}.dk{fill:#111}
.l{font-size:12px;fill:#ccc;text-anchor:end}.t{font-size:16px;fill:#fff;font-weight:600}.s{font-size:12px;fill:#aaa}
</style>
<rect width="${width}" height="${height}" rx="14" fill="#18181a"/>`;

// vista Pattern
let x0 = 20 + LX, y0 = 58;
svg += `<text x="20" y="28" class="t">Vista Pattern</text><text x="20" y="46" class="s">righe = tracce · colonna destra = seleziona la traccia</text>`;
svg += `<rect x="${x0 - 8}" y="${y0 - 8}" width="${W + 16}" height="${H + 16}" rx="12" fill="#0e0e10"/>`;
svg += grid(x0, y0, 'pat') + labels(x0 - 10, y0, NAMES);
svg += `<text x="${x0}" y="${y0 + H + 34}" class="s">bianco = playhead · colore pieno = colpo · &lt; &gt; = pagine di 8 passi</text><text x="${x0}" y="${y0 + H + 52}" class="s">tieni Mute / Solo + colonna destra = mute / solo · Solo + Reset = via i solo</text>`;

// vista Edit
x0 = pane + 20 + LX;
svg += `<text x="${pane + 20}" y="28" class="t">Vista Edit</text><text x="${pane + 20}" y="46" class="s">traccia selezionata (esempio: 4 Kick) · pad = imposta il valore</text>`;
svg += `<rect x="${x0 - 8}" y="${y0 - 8}" width="${W + 16}" height="${H + 16}" rx="12" fill="#0e0e10"/>`;
svg += grid(x0, y0, 'edit') + labels(x0 - 10, y0, EDIT.map(e => e[0]));
svg += `<text x="${x0}" y="${y0 + H + 34}" class="s">bianco = valore attuale · &lt; &gt; = traccia precedente / successiva</text><text x="${x0}" y="${y0 + H + 52}" class="s">doppio tocco sulla colonna destra = apri Edit su quella traccia</text>`;
svg += '</svg>\n';

fs.writeFileSync(OUT, svg, 'utf8');
console.log('scritto', OUT);

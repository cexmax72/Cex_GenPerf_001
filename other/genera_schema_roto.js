// genera_schema_roto.js - Cex_GenPerf_001
// Disegna lo schema della mappatura del Melbourne Instruments Roto-Control (manopole per pagina,
// pulsanti = tracce) in ../media/roto_mappatura.svg, usato nel README.
// Uso:  node genera_schema_roto.js
'use strict';
const fs = require('fs');
const path = require('path');

const OUT = path.resolve(__dirname, '..', 'media', 'roto_mappatura.svg');

const KCOL = ['#7F77DD', '#7F77DD', '#7F77DD', '#D85A30', '#D85A30', '#D85A30', '#1D9E75', '#1D9E75'];
const TRACKS = ['Bass', 'Lead', 'Arp', 'Kick', 'Snare', 'Hihat', 'Smp A', 'Smp B'];
const PAGES = [
	['rhythm', '#e0a020', ['steps', 'hits', 'rotate', 'prob %', 'div', 'gate %', 'octave', 'range']],
	['sound', '#D85A30', ['loop', 'lock', 'sound 1', 'sound 2', 'sound 3', 'sound 4', 'sound 5', 'sound 6']],
	['mod', '#1D9E75', ['amt 1', 'amt 2', 'amt 3', 'amt 4', 'amt 5', 'source', 'rate', 'volume']]
];
const SOUND = [
	['kick', '#D85A30', ['Tune', 'Punch', 'P.Time', 'Decay', 'Drive', 'Click']],
	['snare', '#D85A30', ['Tune', 'T.Decay', 'N.Decay', 'Color', 'Mix', 'Snap']],
	['hihat', '#D85A30', ['Tone', 'Decay', 'Reso', 'Metal', '', '']],
	['sampler', '#1D9E75', ['A', 'B', 'C', 'D', 'Tune', '']],
	['synth', '#7F77DD', ['', '', '', '', '', '']]
];
const esc = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;');

const COL = 92;                // passo delle colonne (manopole e pulsanti)
const X0 = 210, KY = 92;       // prima colonna, centro delle manopole
const width = X0 + 8 * COL + 10;

let s = '';
// corpo del controller
s += `<rect x="20" y="58" width="${width - 40}" height="248" rx="16" fill="#2a2724"/>`;
s += `<text x="40" y="90" class="t">ROTO-CONTROL</text>`;
s += `<rect x="40" y="104" width="64" height="18" rx="3" fill="#e0a020"/><text x="72" y="117" class="b dk">MIDI</text>`;
s += `<text x="40" y="142" class="s">ch 16</text><text x="40" y="160" class="s">knobs CC 70-77</text><text x="40" y="178" class="s">buttons CC 80-87</text>`;
s += `<text x="40" y="214" class="s">page: chosen in the</text><text x="40" y="230" class="s">Roto-Control row</text><text x="40" y="246" class="s">of the patch</text>`;
for (let k = 0; k < 8; k++) {
	const cx = X0 + k * COL + COL / 2;
	// manopola
	s += `<circle cx="${cx}" cy="${KY}" r="20" fill="#f2f2f2"/><line x1="${cx}" y1="${KY}" x2="${cx}" y2="${KY - 17}" stroke="#222" stroke-width="3" stroke-linecap="round"/>`;
	s += `<text x="${cx}" y="${KY + 36}" class="n">GP ${k + 1} · CC ${70 + k}</text>`;
	// etichette per pagina
	PAGES.forEach(([, col, names], p) => {
		const y = KY + 48 + p * 22;
		s += `<rect x="${cx - COL / 2 + 6}" y="${y}" width="${COL - 12}" height="18" rx="3" fill="${col}${p === 0 ? '' : 'cc'}"/>`;
		s += `<text x="${cx}" y="${y + 13}" class="v">${esc(names[k])}</text>`;
	});
	// pulsante = traccia
	const by = 232, sel = k === 3;
	s += `<rect x="${cx - 24}" y="${by}" width="48" height="40" rx="6" fill="${sel ? '#e33' : '#111'}" stroke="${KCOL[k]}" stroke-width="3"/>`;
	s += `<text x="${cx}" y="${by + 25}" class="v">${k + 1}</text>`;
	s += `<text x="${cx}" y="${by + 62}" class="n">Trk ${k + 1} · ${TRACKS[k]}</text>`;
}
// legenda pagine
PAGES.forEach(([name, col], p) => {
	const y = KY + 48 + p * 22;
	s += `<text x="${X0 - 10}" y="${y + 13}" class="l">${name}</text>`;
});

// pagina sound: cosa sono "sound 1..6" per ogni tipo di traccia
const SY = 360;
s += `<text x="20" y="${SY}" class="t2">Sound page: knobs 3-8 follow the selected track</text>`;
SOUND.forEach(([name, col, names], r) => {
	const y = SY + 14 + r * 24;
	s += `<text x="${X0 - 10}" y="${y + 13}" class="l">${name}</text>`;
	names.forEach((n, j) => {
		const cx = X0 + (j + 2) * COL + COL / 2;
		s += `<rect x="${cx - COL / 2 + 6}" y="${y}" width="${COL - 12}" height="18" rx="3" fill="${n ? col + 'cc' : '#2c2c2e'}"/>`;
		if (n) s += `<text x="${cx}" y="${y + 13}" class="v">${esc(n)}</text>`;
	});
});
const FY = SY + 14 + SOUND.length * 24 + 24;
s += `<text x="20" y="${FY}" class="s">Knobs follow the patch with their motors (track change, page change, mouse, Launchpad). Free knobs rest at zero.</text>`;
s += `<text x="20" y="${FY + 18}" class="s">Buttons select tracks 1-8: the lit (red) button is the selected track. Sampler A-D change name with the sampler mode.</text>`;

const height = FY + 36;
const svg = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${width} ${height}" width="${width}" height="${height}" font-family="Segoe UI, Helvetica, Arial, sans-serif">
<style>
.b{font-size:10px;fill:#eee;text-anchor:middle;font-weight:600}.v{font-size:11px;fill:#fff;text-anchor:middle}.dk{fill:#111}
.n{font-size:10px;fill:#bbb;text-anchor:middle}.l{font-size:12px;fill:#ccc;text-anchor:end}
.t{font-size:17px;fill:#fff;font-weight:600;letter-spacing:1px}.t2{font-size:14px;fill:#fff;font-weight:600}.s{font-size:12px;fill:#aaa}
</style>
<rect width="${width}" height="${height}" rx="14" fill="#18181a"/>
<text x="20" y="34" class="t2">Roto-Control mapping (Cex_GenPerf_001)</text>
${s}
</svg>
`;
fs.writeFileSync(OUT, svg, 'utf8');
console.log('scritto', OUT);

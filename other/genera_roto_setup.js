// genera_roto_setup.js - Cex_GenPerf_001
// Crea data/roto_setup.json, il setup MIDI del Roto-Control da importare in ROTO-SETUP (File > Import).
// Uso:  node genera_roto_setup.js
// I 4 banchi di controlli (1-8, 9-16, 17-24, 25-32, scelti con le frecce < > del Roto-Control) sono le 4 pagine
// della patch: rhythm, sound 1, sound 2, mod. Ogni banco ha gli stessi CC (manopole 70-77, pulsanti 80-87)
// su un canale diverso: banco 1 = canale 16, banco 2 = 15, banco 3 = 14, banco 4 = 13. Dal canale gp_roto.js
// capisce la pagina. I pulsanti selezionano le tracce 1-8 in tutti i banchi.
'use strict';
const fs = require('fs');
const path = require('path');

const CH = 16, KNOBCC = 70, BTNCC = 80;
// nomi sul display: fissi dove la funzione non cambia con la traccia
const NAMES = [
	['Steps', 'Hits', 'Rotate', 'Prob', 'Div', 'Gate', 'Octave', 'Range'],
	['Snd 1', 'Snd 2', 'Snd 3', 'Snd 4', 'Snd 5', 'Snd 6', 'Snd 7', 'Snd 8'],
	['Snd 9', 'Snd 10', 'Snd 11', 'Snd 12', 'Snd 13', 'Snd 14', 'Loop', 'Lock/Chd'],
	['Amt 1', 'Amt 2', 'Amt 3', 'Amt 4', 'Amt 5', 'Source', 'Rate', 'Volume']
];
const empty = () => new Array(16).fill('');
const knobs = [], buttons = [];
for (let b = 0; b < 4; b++) {
	for (let k = 0; k < 8; k++) {
		knobs.push({ controlIndex: b * 8 + k, controlMode: 0, controlChannel: CH - b, controlParam: KNOBCC + k, nrpnAddress: 0,
			minValue: 0, maxValue: 127, controlName: NAMES[b][k], colorScheme: 1, hapticMode: 0,
			hapticIndent1: 255, hapticIndent2: 255, hapticSteps: 0, stepNames: empty() });
		buttons.push({ controlIndex: b * 8 + k, controlMode: 0, controlChannel: CH - b, controlParam: BTNCC + k, nrpnAddress: 65535,
			minValue: 0, maxValue: 127, controlName: 'Trk ' + (k + 1), colorScheme: 1, ledOnColor: 14, ledOffColor: 70,
			hapticMode: 0, hapticSteps: 0, stepNames: empty() });
	}
}
const setup = { version: 1, type: 'MIDI', name: 'SETUP 01', index: 0, knobs, buttons };
const out = path.resolve(__dirname, '..', 'data', 'roto_setup.json');
fs.writeFileSync(out, JSON.stringify(setup, null, 4) + '\n');
console.log('scritto', out);

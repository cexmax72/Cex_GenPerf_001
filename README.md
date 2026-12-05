# Cex_GenPerf_001

Sistema generativo per la performance live in **Max 9** (Cycling '74).

Il primo modulo è un **sequencer generativo a 8 tracce**. Ogni traccia produce tre segnali, come una coppia CV/gate più un terzo CV:

- **pitch**
- **gate**
- **mod**

Le tracce pilotano synth, drum sintetizzate e drum sampler interni a Max, e possono uscire come CV verso un sistema Eurorack.

## Requisiti

- Max 9.x: serve l'oggetto `[v8]` (JavaScript moderno), incluso in Max 9.
- Opzionale: un'interfaccia audio DC-coupled (tipo Expert Sleepers ES-8) per mandare i CV all'Eurorack.
- Opzionale: un Novation Launchpad Mini MK3 come controller.
- Opzionale: Node.js, solo per rigenerare le patch con `other/genera_patch.js`.

## Avvio rapido

1. Apri `Cex_GenPerf_001.maxproj` in Max 9.
2. La patch principale si apre in presentation mode.
3. Accendi l'audio (ezdac~) e attiva **Play**.
4. Regola **BPM**, **Root** e **Scala**.
5. Clicca una traccia nella panoramica e modificala nel pannello di dettaglio.

## Funzionalità

### Sequencer: `code/gp_engine.js`

- Ritmi **euclidei** per traccia (`len`, `hits`, `rot`). Lunghezze diverse fra le tracce danno polimetria.
- **Probabilità** dei colpi, **divisore di clock** e durata del **gate** in % del passo.
- Melodia da un registro tipo **Turing machine** (`loop`, `lock`), quantizzata su root e scala globali: 9 scale.
- Terzo CV di **modulazione** con 5 sorgenti: S&H, random lento, LFO, rampa, inviluppo.
- Per ogni traccia: `mute`, `solo` e `rnd` per rimescolare ritmo e melodia. Il solo si può attivare su più tracce: suonano solo quelle in solo, e il mute ha comunque la precedenza. `reset` globale.

### Interfaccia

Il pannello è diviso in tre zone.

- **Panoramica** (`code/gp_overview.js`, oggetto `v8ui`): una riga per traccia con:
  - colore del tipo di voce: viola synth, corallo drum sintetizzate, verde drum sampler;
  - cerchio euclideo;
  - step con intensità proporzionale alla probabilità e playhead;
  - pulsanti **M** (mute), **S** (solo, anche su più tracce) e **R** (rimescola). Le tracce escluse appaiono attenuate.

  Un clic sulla riga seleziona la traccia.
- **Dettaglio** (`code/gp_ring.js`): cerchio euclideo grande della traccia selezionata, con playhead e anteprima della modulazione.
- **Campioni**: forma d'onda del file caricato in ciascun sampler, con il suo nome. Per cambiarlo trascina un file audio sulla forma d'onda, oppure usa *replace*.
- **Controlli**: `live.dial` raggruppati in Ritmo, Melodia e Modulazione, più `live.tab` per root, scala e sorgente mod. Agiscono sulla traccia selezionata.

### Launchpad Mini MK3: `code/gp_launchpad.js`

Il Launchpad usa la seconda interfaccia USB (`MIDIIN2/MIDIOUT2 (LPMiniMK3 MIDI)`) in modalità Programmer, attivata all'apertura della patch. Il pulsante **init** nel pannello lo riattiva se lo ricolleghi. I LED usano gli stessi colori RGB del pannello e vengono aggiornati solo quando cambiano.

| Zona | Vista Pattern | Vista Edit |
|---|---|---|
| Griglia 8×8 | una riga per traccia (1 in alto): 8 passi della pagina corrente, colore pieno = colpo, bianco = playhead. Pad = seleziona la traccia | traccia selezionata: una riga per parametro con 8 valori a barra (passi, colpi, rotazione, probabilità, divisore, ottava, ampiezza, lock). Pad = imposta il valore |
| Colonna destra | mute (rosso); con **Solo** acceso diventa solo (ambra) | sceglie la traccia da modificare |
| Riga in alto | Play · Reset · Pattern · Edit · Solo · ◄ · ► (pagine di 8 passi) | come a sinistra, ma ◄ ► cambiano traccia |
| Logo | colore della traccia selezionata | colore della traccia selezionata |

### Voci

| Traccia | Abstraction | Suono | mod controlla |
|---|---|---|---|
| 1–3 | `gp.synth~` | saw + sub quadra, filtro lores~ | cutoff |
| 4 | `gp.kick~` | sinusoide con pitch envelope, tanh~ | decay |
| 5 | `gp.snare~` | tono + rumore filtrato | decay del rumore |
| 6 | `gp.hat~` | rumore passa-alto | decay (chiuso/aperto) |
| 7–8 | `gp.sampler~ <traccia> <file>` | groove~ sul buffer~ `<traccia>_gpsmp` | punto di partenza (al più metà durata, max 300 ms) |

### Uscite CV: `gp.cv~`

Per ogni traccia ci sono tre segnali, `N_gpcv_pitch`, `N_gpcv_gate` e `N_gpcv_mod`, da leggere con `[receive~]`.

Il pitch è scalato a 0.1 per ottava: 1 V/oct su un'interfaccia ±10 V, con 0 V = C2.

## Struttura del repository

| Percorso | Contenuto |
|---|---|
| `Cex_GenPerf_001.maxproj` | file di progetto Max |
| `patchers/` | patch principale e abstraction delle voci |
| `code/gp_engine.js` | motore del sequencer |
| `code/gp_overview.js`, `code/gp_ring.js` | interfaccia grafica (v8ui) |
| `code/gp_launchpad.js` | controller Launchpad Mini MK3 |
| `other/genera_patch.js` | generatore delle `.maxpat` |
| `media/`, `data/`, `externals/` | campioni, preset, external (per ora vuoti) |
| `Cex_GenPerf_001_PROGETTO.md` | note di progetto: architettura dettagliata e tabella dei parametri |

## Rigenerare le patch

```
node other/genera_patch.js
```

Lo script **sovrascrive** le `.maxpat`. Se modifichi una patch a mano in Max, riporta prima le modifiche nello script.

`autoorganize` è disattivato nel `.maxproj`: con l'opzione attiva Max sposterebbe `README.md` in `other/` e lo script in `code/`.

## Roadmap

- [ ] Sync con Ableton Live (transport / Max for Live)
- [ ] Preset dei parametri (dict/JSON)
- [ ] Uscita MIDI verso Live
- [ ] Campioni preparati con CDP8 per i sampler

## Cronologia

- **05/12/2026**: scheletro del progetto; sequencer generativo a 8 tracce (pitch/gate/mod), 6 voci, uscite CV.
- **05/12/2026**: fix `gp.sampler~` (file iniziale via `patcherargs`, niente errore "#1: can't open" se aperta da sola); disattivato `autoorganize` del progetto, che spostava README e script.
- **05/12/2026**: nuova interfaccia: panoramica grafica delle tracce e pannello di dettaglio con live.dial al posto della griglia di number box.
- **05/12/2026**: aggiunto il solo per traccia (pulsante S), combinabile su più tracce.
- **05/12/2026**: sampler: forma d'onda, nome del file e drag&drop nel pannello; punto di partenza limitato alla durata del campione (i file corti risultavano muti).
- **05/12/2026**: fix sampler e CV: i nomi `gp.smp.#1` e `gp.cv.#1.*` non venivano sostituiti (Max sostituisce `#1` solo a inizio nome), quindi i due sampler condividevano un unico buffer e la forma d'onda restava vuota. Ora i nomi sono `<traccia>_gpsmp` e `<traccia>_gpcv_pitch|gate|mod`. Verificato in Max: caricamento con replace, forma d'onda e nome del file.
- **05/12/2026**: integrazione Launchpad Mini MK3 (vista Pattern ed Edit, mute/solo, trasporto, LED RGB).

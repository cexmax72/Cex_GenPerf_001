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
4. Regola **BPM**, **Root** e **Scale**.
5. Clicca una traccia nella panoramica e modificala nel pannello di dettaglio.

## Funzionalità

### Sequencer: `code/gp_engine.js`

- Ritmi **euclidei** per traccia (`len`, `hits`, `rot`). Lunghezze diverse fra le tracce danno polimetria.
- **Probabilità** dei colpi, **divisore di clock** e durata del **gate** in % del passo.
- Melodia da un registro tipo **Turing machine** (`loop`, `lock`), quantizzata su root e scala globali: 9 scale.
- Terzo CV di **modulazione** con 5 sorgenti: S&H, random lento, LFO, rampa, inviluppo.
- Per ogni traccia: `mute`, `solo` e `rnd` per rimescolare ritmo e melodia. Il solo si può attivare su più tracce: suonano solo quelle in solo, e il mute ha comunque la precedenza. `reset` globale.

### Interfaccia

![Interfaccia della patch Cex_GenPerf_001 in modalità presentazione](media/patch_ui.png)

Dall'alto in basso:

| Zona | Contenuto |
|---|---|
| barra in alto | **Play**, **BPM**, **reset**; **Root** (C … B) e **Scale** (chrom, major, minor, dorian, phryg, pent M, pent m, harm, whole); **Master** e audio on/off |
| panoramica (sinistra) | le 8 tracce: nome, passi/colpi e rotazione, cerchio euclideo, step, probabilità, **M** / **S** / **R** |
| volumi e uscite CV (accanto alle righe) | per ogni traccia un fader di volume in dB con meter e tre menu **P** / **G** / **M**: uscita della scheda per pitch, gate e mod (off o 1–16) |
| dettaglio (destra) | cerchio grande della traccia selezionata, colpi/passi, forma della modulazione con sorgente e rate |
| controlli della traccia | **Rhythm** (steps, hits, rotate, prob %, div, gate %), **Melody** (octave, range, loop, lock), **Modulation (3rd CV)** (S&H, random, LFO, ramp, env, rate) |
| sampler A e B | modalità (one-shot, slice, kit, grain, wave), forma d'onda con i marker, manopole A–D, Tune, Mod, Rev, Freeze, Rec (in / mix), fette, bar di registrazione, replace, kit, normalize |
| Drum (destra, sotto il cerchio) | sound design di kick, snare e hihat: **kick / snare / hihat** e le manopole della drum scelta. Segue la traccia selezionata. Vedi [Drum](#drum-gpkick-gpsnare-gphat) |
| fondo | aiuto per il sampler e per le uscite CV, pulsante **init** del Launchpad |

Il pannello è diviso in tre zone.

- **Panoramica** (`code/gp_overview.js`, oggetto `v8ui`): una riga per traccia con:
  - colore del tipo di voce: viola synth, corallo drum sintetizzate, verde drum sampler;
  - cerchio euclideo;
  - step con intensità proporzionale alla probabilità e playhead;
  - pulsanti **M** (mute), **S** (solo, anche su più tracce) e **R** (rimescola). Le tracce escluse appaiono attenuate.

  Un clic sulla riga seleziona la traccia.
- **Dettaglio** (`code/gp_ring.js`): cerchio euclideo grande della traccia selezionata, con playhead e anteprima della modulazione.
- **Sampler** (tracce 7 e 8): un pannello per sampler con modalità, forma d'onda, manopole, freeze e registrazione. Vedi [Sampler](#sampler-gpsmp).
- **Volumi**: un `live.gain~` per traccia (da -70 a +6 dB, iniziale -12 dB) accanto alla sua riga, con il meter del livello. Va al Master e al mix che il sampler può registrare.
- **Controlli**: `live.dial` raggruppati in **Rhythm**, **Melody** e **Modulation (3rd CV)**, più `live.tab` per root, scala e sorgente mod. Agiscono sulla traccia selezionata.
- **Rate** della modulazione: è a tempo e si legge come divisione musicale: `1/16`, `1/8`, `3/16`, `1/4`, `3/8`, `1/2`, `3/4`, `1/1` (una battuta), `3/2`, `2/1`, `3/1`, `4/1` (quattro battute). È il periodo dell'LFO, il passo del random lento e il decadimento dell'inviluppo.
- Tutta l'interfaccia (etichette, menu, testi grafici) è in **inglese**; la documentazione resta in italiano.

### Launchpad Mini MK3: `code/gp_launchpad.js`

Il Launchpad Novation Mini MK3 è un controller del sequencer. La griglia mostra i pattern in tempo reale con i colori del pannello, e i pad selezionano e modificano le tracce.

![Mappatura del Launchpad Mini MK3: vista Pattern e vista Edit](media/launchpad_mappatura.svg)

#### Collegamento

1. Collega il Launchpad via USB **prima** di aprire il progetto.
2. Apri `Cex_GenPerf_001.maxproj`. La patch mette il Launchpad in modalità Programmer e accende la griglia.
3. Se la griglia resta spenta, o se hai ricollegato il Launchpad a patch aperta, premi **init** in fondo al pannello.
4. Chiudendo la patch, il Launchpad torna alla **configurazione di fabbrica**: tutti i LED si spengono e il controller passa dalla modalità Programmer alla modalità Live (quella che usano i DAW). Lo fa un `closebang` che manda il messaggio `release` a `gp_launchpad.js`.

La patch usa la **seconda** interfaccia USB del Launchpad: `MIDIIN2 (LPMiniMK3 MIDI)` e `MIDIOUT2 (LPMiniMK3 MIDI)`. Devono essere attive in *Options → MIDI Setup*. La prima interfaccia (`LPMiniMK3 MIDI`) serve ai DAW e resta libera, per esempio per Ableton Live.

#### Colonna destra: selezione, mute e solo

La colonna destra di tasti tondi funziona allo stesso modo in entrambe le viste.

| Azione | Come |
|---|---|
| **selezionare una traccia** | premi il suo tasto nella colonna destra (bianco = traccia selezionata) |
| **aprire Edit su una traccia** | doppio tocco sul suo tasto nella colonna destra |
| **mute** | **tieni premuto Mute** (8° tasto in alto) e premi i tasti delle tracce: rosso = muta |
| **solo** | **tieni premuto Solo** (5° tasto in alto) e premi i tasti delle tracce: ambra = in solo. Puoi mettere in solo più tracce insieme. |
| **togliere tutti i solo** | tieni premuto Solo e premi Reset |

Mute e Solo funzionano come Shift: agiscono solo finché li tieni premuti, quindi non resta mai attiva una modalità per errore. Mentre li tieni, la colonna destra mostra chi è in mute o in solo. Quando li lasci, torna a mostrare la selezione e le tracce che non suonano restano attenuate. I tasti Mute e Solo restano un po' accesi finché c'è almeno una traccia in mute o in solo.

#### Riga in alto (tasti tondi)

| Tasto | Funzione |
|---|---|
| 1 **Play** | avvia / ferma il sequencer; resta allineato con Play nel pannello (verde = in riproduzione) |
| 2 **Reset** | riporta tutte le tracce al passo 1 · con Solo tenuto: toglie tutti i solo |
| 3 **Pattern** | passa alla vista Pattern (bianco = vista attiva) |
| 4 **Edit** | passa alla vista Edit |
| 5 **Solo** | da tenere premuto: la colonna destra mette in solo le tracce |
| 6 **<** | Pattern: pagina precedente · Edit: traccia precedente |
| 7 **>** | Pattern: pagina successiva · Edit: traccia successiva |
| 8 **Mute** | da tenere premuto: la colonna destra mette in mute le tracce |
| logo | si colora come la traccia selezionata |

#### Vista Pattern

Ogni riga della griglia è una traccia: la **1 in alto**, la **8 in basso**. I colori sono quelli del pannello: viola per i synth (1–3), corallo per le drum sintetizzate (4–6), verde acqua per i sampler (7–8).

- Gli 8 pad di una riga mostrano 8 passi del pattern:
  - colore pieno = colpo, più intenso quanto più alta è la probabilità;
  - colore tenue = passo vuoto;
  - spento = oltre la lunghezza della traccia;
  - **bianco** = playhead, che si accende pieno quando il colpo suona.
- **<** e **>** scorrono le pagine: passi 1–8, 9–16, 17–24, 25–32.
- **Premere un pad** di una riga, come premere il tasto della traccia nella colonna destra, seleziona la traccia. La traccia compare nel pannello di dettaglio di Max ed è quella su cui lavora la vista Edit.
- Le tracce che non suonano, perché in mute o escluse dal solo, appaiono attenuate.

#### Vista Edit

Modifica la **traccia selezionata**. Ogni riga è un parametro con 8 valori a barra: premi il pad del valore che vuoi. Il pad **bianco** indica il valore attuale, mentre i pad colorati a sinistra mostrano quanto è "piena" la barra.

| Riga | Parametro | Valori degli 8 pad (da sinistra) |
|---|---|---|
| 1 | steps: passi (lunghezza del pattern) | 4 · 6 · 8 · 10 · 12 · 16 · 24 · 32 |
| 2 | hits: colpi euclidei | 1 · 2 · 3 · 4 · 5 · 6 · 7 · 8 |
| 3 | rotate: rotazione | 0 · 1 · 2 · 3 · 4 · 5 · 6 · 7 |
| 4 | prob %: probabilità | 12 · 25 · 37 · 50 · 62 · 75 · 87 · 100 |
| 5 | div: divisore del clock | 1 · 2 · 3 · 4 · 6 · 8 · 12 · 16 |
| 6 | octave: ottava | 1 · 2 · 3 · 4 · 5 · 6 · 7 · 8 |
| 7 | range: ampiezza melodica (gradi) | 0 · 2 · 4 · 7 · 10 · 12 · 16 · 24 |
| 8 | lock %: 100 = melodia in loop | 0 · 15 · 30 · 45 · 60 · 75 · 90 · 100 |

- **Colonna destra**: sceglie la traccia da modificare (bianco = selezionata). In alternativa usa **<** e **>**. Anche qui puoi tenere premuto Mute o Solo per mettere in mute o in solo le tracce.
- Valori diversi da quelli degli 8 pad, per esempio 9 colpi o 20 passi, si impostano con le manopole del pannello. Il Launchpad mostra la barra fino al valore più vicino per difetto.
- Gate, sorgente e velocità della modulazione, mute e solo non sono in questa vista: si regolano dal pannello, oppure dalla vista Pattern per mute e solo.

#### Note tecniche

| Cosa | Messaggio (Programmer's Reference Manual Novation) |
|---|---|
| modalità Programmer | `F0 00 20 29 02 0D 0E 01 F7` (all'avvio e con **init**) |
| ritorno alla configurazione di fabbrica | LED 11–99 a `0 0 0`, poi modalità Live `F0 00 20 29 02 0D 0E 00 F7` (alla chiusura della patch) |
| LED RGB | `F0 00 20 29 02 0D 03 (03 <indice> <r> <g> <b>)… F7`, valori 0–127 |
| pad 8×8 | Note On 11–88 (riga 1 in basso, velocity 0 al rilascio) |
| colonna destra | CC 19–89 |
| riga in alto | CC 91–98 · logo = indice 99 |

I LED vengono aggiornati solo quando cambiano. Lo schema `media/launchpad_mappatura.svg` si rigenera con `node other/genera_schema_launchpad.js`.

### Sampler: `gp.smp~`

Il sampler delle tracce 7 e 8 ha **5 modalità**. In ognuna i tre segnali della traccia hanno un ruolo diverso, e le quattro manopole **A B C D** cambiano nome e significato. Ogni modalità ricorda i propri valori delle manopole.

| Modalità | Cosa fa | Nota → | Gate → | Mod → | Manopole A · B · C · D |
|---|---|---|---|---|---|
| **one-shot** | suona il campione da un punto di partenza | altezza (60 = originale) | colpo e durata | punto di partenza | Start · Length · Attack · Release |
| **slice** | divide il campione in 4/8/16/32 fette, uguali o sui transienti | **quale fetta** suona | colpo | altezza (±12 st × Mod) | Shift (prima fetta) · Length (della fetta) · Attack · Release |
| **kit** | i file di una cartella, uno per fetta | **quale campione** suona | colpo | altezza | come slice |
| **grain** | nuvola di grani (fino a 16) letti da una posizione | altezza dei grani | apre la nuvola | posizione di lettura | Position · Grain (10–500 ms) · Density (1–100/s) · Spray |
| **wave** | una finestra del campione diventa la forma d'onda di un oscillatore | altezza | inviluppo | posizione nella tavola | Position · Window (64–4096 campioni) · Attack · Release |

Controlli comuni:
- **Tune**: trasposizione in semitoni. **Mod**: quanto la mod della traccia agisce sul suo parametro.
- **Rev**: lettura al contrario.
- **Freeze**: congela il suono nel punto in cui si trova e lo tiene suonando come nuvola di grani, finché non lo spegni. Le note continuano a cambiarne l'altezza. Nella modalità grain congela la posizione dei grani.
- **Rec**: registra nel sampler 1, 2 o 4 battute (**1 bar / 2 bar / 4 bar**) dall'ingresso 1 della scheda audio (**in**) o dal mix delle tracce (**mix**). Alla fine la registrazione viene normalizzata e il pulsante si spegne. Premendo di nuovo Rec la registrazione si ferma prima.
- **4 / 8 / 16 / 32** e **equal / transient**: numero di fette e come tagliarle (uguali o sugli attacchi). Con *transient* le fette partono dagli attacchi più forti, quindi possono essere meno di quelle richieste.
- **replace**: sceglie un file. **kit**: sceglie una cartella (fino a 32 file audio, in ordine alfabetico) e passa alla modalità kit.
- **normalize**: porta il picco del campione a 0.95 (circa -0.4 dB), utile quando un file o una registrazione suona troppo basso.
- **Trascinare** sulla forma d'onda un file lo carica; una cartella la carica come kit.

La vista mostra la forma d'onda, le fette, la testina di lettura, gli stati FREEZE e REC e i **marker dei parametri** della modalità attiva:

| Modalità | Marker |
|---|---|
| one-shot | regione suonata, linee **start** ed **end** |
| slice / kit | fetta (o campione) che sta suonando con la parte suonata (Length), linea **shift** sulla prima fetta |
| grain | linea **pos**, regione **grain** (durata del grano), regione **spray** (dispersione) |
| wave | regione **window** (la finestra letta dall'oscillatore, con la sua lunghezza in campioni) e linea **pos** |

I marker seguono le manopole e la modulazione.

Struttura: il motore audio è un `gen~` (`code/gp_smp.genexpr`) con due voci di lettura per le modalità a testina, 16 grani per granulare e freeze, un oscillatore per la wavetable e la scrittura per la registrazione. Lo script `code/gp_smp.js` traduce note, gate, mod e pannello nei parametri del motore, calcola le fette, carica i kit (con un `buffer~` temporaneo) e gestisce la registrazione.

### Voci

| Traccia | Abstraction | Suono | mod controlla |
|---|---|---|---|
| 1–3 | `gp.synth~` | saw + sub quadra, filtro lores~ | cutoff |
| 4 | `gp.kick~` | `gen~ gp_kick`: sinusoide con pitch envelope, click, saturazione | decay |
| 5 | `gp.snare~` | `gen~ gp_snare`: tono + rumore passa-alto con snap | decay del rumore |
| 6 | `gp.hat~` | `gen~ gp_hat`: rumore e onde quadre stile 808, passa-alto risonante | decay (chiuso/aperto) |
| 7–8 | `gp.smp~ <traccia> <file>` | sampler a 5 modalità (vedi sopra), buffer~ `<traccia>_gpsmp` | secondo la modalità |

### Drum: `gp.kick~`, `gp.snare~`, `gp.hat~`

Le tre drum sintetiche sono motori `gen~` (`code/gp_kick.genexpr`, `gp_snare.genexpr`, `gp_hat.genexpr`). Il pannello **Drum** a destra mostra i controlli di una drum alla volta: selezionando la traccia 4, 5 o 6 (dalla panoramica o dal Launchpad) passa a quella drum; i tasti **kick / snare / hihat** la scelgono a mano. Ogni drum tiene i propri valori.

| Drum | Manopole |
|---|---|
| kick | **Tune** (±24 st) · **Punch** (pitch all'attacco, 1–8× la frequenza) · **P.Time** (durata della discesa di pitch, 5–200 ms) · **Decay** (50–2000 ms) · **Drive** (saturazione 1–10) · **Click** (colpo di rumore d'attacco) · **Mod** |
| snare | **Tune** · **T.Decay** (decadimento del tono, 10–500 ms) · **N.Decay** (decadimento del rumore, 30–1000 ms) · **Color** (passa-alto del rumore, 300–10000 Hz) · **Mix** (tono ↔ rumore) · **Snap** (colpo di rumore corto all'attacco) · **Mod** |
| hihat | **Tone** (taglio del passa-alto, 2–16 kHz, anche l'altezza delle onde quadre) · **Decay** (10–1500 ms: corto = chiuso, lungo = aperto) · **Reso** (risonanza) · **Metal** (rumore ↔ sei onde quadre stile 808) · **Mod** |

**Mod** dice quanto la modulazione della traccia (terzo CV) cambia il decadimento: a 0 non lo tocca, a 1 lo porta da zero a due volte il valore della manopola. La nota della traccia dà l'altezza (kick e snare, più Tune) o sposta il taglio (hihat).

### Uscite CV: `gp.cv~`

Ogni traccia può mandare pitch, gate e mod su un'uscita a scelta della scheda audio, per pilotare moduli Eurorack con un'interfaccia **DC-coupled**. I livelli sono tarati per **Expert Sleepers ES-8 / ES-9** (±10 V: 1.0 in Max = 10 V).

| Menu | Segnale | Livello |
|---|---|---|
| **P** | pitch | (nota - 36) / 120: 0.1 = **1 V/ottava**, C2 (nota 36) = 0 V |
| **G** | gate | **5 V** per la durata della nota; fra due note attaccate scende a 0 per 2 ms, così gli inviluppi ripartono |
| **M** | mod | da 0 a **5 V** |

Ogni menu va da **off** a **1–16** (ES-8: 8 uscite, ES-9: 16). Il numero è il canale di uscita di Max (`dac~`), quindi:
1. scegli la scheda in *Options → Audio Status* e controlla in *I/O Mappings* che i canali di uscita di Max corrispondano alle uscite fisiche;
2. le uscite **1 e 2** portano anche l'audio del Master: per le CV usa dalla 3 in su;
3. accendi l'audio della patch (pulsante in alto a destra): le CV sono segnali audio e senza DSP restano ferme.

Gli stessi segnali restano disponibili come `send~`: `N_gpcv_pitch`, `N_gpcv_gate`, `N_gpcv_mod`, da leggere con `[receive~]`. Con un'altra scheda DC-coupled la scala del pitch va ricontrollata: dipende da quanti volt corrispondono a 1.0.

## Struttura del repository

| Percorso | Contenuto |
|---|---|
| `Cex_GenPerf_001.maxproj` | file di progetto Max |
| `patchers/` | patch principale e abstraction delle voci |
| `code/gp_engine.js` | motore del sequencer |
| `code/gp_overview.js`, `code/gp_ring.js` | interfaccia grafica (v8ui) |
| `code/gp_launchpad.js` | controller Launchpad Mini MK3 |
| `code/gp_smp.genexpr` | motore audio del sampler (GenExpr, inserito in `patchers/gp_smp.gendsp`) |
| `code/gp_kick.genexpr`, `gp_snare.genexpr`, `gp_hat.genexpr` | motori delle drum sintetiche (inseriti in `patchers/gp_kick.gendsp`, …) |
| `code/gp_smp.js`, `code/gp_smpview.js` | controllo del sampler (v8) e vista della forma d'onda (v8ui) |
| `other/genera_patch.js` | generatore delle `.maxpat` e dei `.gendsp` |
| `other/genera_schema_launchpad.js` | generatore dello schema del Launchpad (`media/launchpad_mappatura.svg`) |
| `media/` | immagini della documentazione: interfaccia della patch (`patch_ui.png`) e schema del Launchpad |
| `data/`, `externals/` | preset, external (per ora vuoti) |
| `Cex_GenPerf_001_PROGETTO.md` | note di progetto: architettura dettagliata e tabella dei parametri |

## Rigenerare le patch

```
node other/genera_patch.js
```

Lo script **sovrascrive** le `.maxpat` e i `.gendsp` in `patchers/`: il codice dei motori `gen~` (sampler e drum) si modifica nei `.genexpr` in `code/`, poi si rigenera. Se modifichi una patch a mano in Max, riporta prima le modifiche nello script.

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
- **05/12/2026**: README: schema della mappatura del Launchpad e istruzioni d'uso.
- **06/12/2026**: Launchpad: la colonna destra seleziona la traccia in entrambe le viste (doppio tocco = apre Edit); mute e solo si fanno tenendo premuto Mute (nuovo, 8° tasto in alto) o Solo; Solo + Reset toglie tutti i solo.
- **06/12/2026**: nuovo sampler `gp.smp~` (sostituisce `gp.sampler~`): motore gen~ con 6 modalità (one-shot, slice, kit, granulare, loop a tempo, wavetable), freeze, registrazione da ingresso o dal mix delle tracce, fette uguali o sui transienti, kit da cartella. Verificato in Max: caricamento, forma d'onda, slice, granulare, freeze, registrazione dal mix. Da verificare a orecchio: kit, loop, wavetable, drag & drop.
- **06/12/2026**: sampler: marker dei parametri nella vista per tutte le modalità, pulsante **normalize**; rate della modulazione a tempo (1/16 … 4/1); tutta l'interfaccia tradotta in inglese.
- **06/12/2026**: tolta la modalità **loop** del sampler (le modalità sono ora one-shot, slice, kit, grain, wave); alla chiusura della patch il Launchpad torna alla configurazione di fabbrica (LED spenti, modalità Live); screenshot dell'interfaccia nel README.
- **06/12/2026**: volume per ognuna delle 8 tracce (`live.gain~` con meter accanto alle righe); pannello **Drum** per il sound design di kick, snare e hihat, che segue la traccia selezionata (le tre drum passano a motori `gen~`); uscite CV selezionabili per traccia (pitch / gate / mod su uscita 1–16, tarate per ES-8/ES-9: 1 V/ottava, gate 5 V, mod 0–5 V). Verificato in Max: caricamento senza errori, meter attivi su tutte le tracce, pannello Drum che segue la selezione, cambio di uscita del pitch. Da verificare: suono delle drum a orecchio e tensioni reali con la ES-8/ES-9.

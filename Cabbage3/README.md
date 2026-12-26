# MonoGranulator per Cabbage 3

Versioni plugin dell'app iOS. Motore Csound originale, grafica con gli oggetti base di Cabbage, preset iOS già dentro.

| Cartella | Preset |
|---|---|
| `MonoGranulator/` | 21 |
| `MonoGranulator_LIVE/` | 20 |

## I 3 file di ogni plugin
Esempio, cartella `MonoGranulator/`:

- `MonoGranulator.csd`: il principale. Contiene la grafica e importa gli altri due. È quello da aprire.
- `MonoGranulator_motore.orc`: il motore audio.
- `MonoGranulator_preset.orc`: i preset.

I 3 file devono stare nella stessa cartella e tenere questi nomi, perché il principale li cerca così. Se cambi motore o preset, salva quel file, poi torna sul principale e premi `Cmd+S`.

In `_file_unico/` ci sono le versioni di prima, con tutto in un solo file.

### Aggiungere un preset
1. In `_preset.orc` copia l'ultima riga `giPre`, aumenta di 1 i due numeri (per esempio `giPre4 ftgen 204` diventa `giPre5 ftgen 205`) e cambia i valori. L'ordine è quello dei nomi in `gSpre`. Se la riga continua a capo, copiala tutta.
2. Nel principale cerca il `comboBox` con `"id": "preset"`: aggiungi il nome in fondo a `"items"` e aumenta `"max"` di 1.

## Fare il VST
1. Installa Csound 7 e l'estensione Cabbage 3 per VS Code (vscabbage).
2. Apri il file principale in VS Code (per esempio `MonoGranulator/MonoGranulator.csd`), lancia `Start Cabbage Server` e premi `Cmd+S`.
3. Dalla palette comandi, con il principale aperto: `Export as VST3 Effect` oppure `Export as AUv2 Effect`. I file importati vengono copiati da soli nel plugin.
4. Dopo ogni modifica esporta di nuovo.

## Da sapere
- `MonoGranulator.csd` registra 6 secondi con REC e poi li granula. `MonoGranulator_LIVE.csd` granula l'ingresso dal vivo.
- Il suono registrato con REC non viene salvato nel progetto del DAW.
- Alcuni preset superano 0 dB, come nell'originale: attenzione al volume (per esempio "16 MONO 1").
- I 4 tempi dell'inviluppo erano tenuti a somma 1 dall'app: ora lo fa il motore.
- Lasciato com'era: con Geo Add 9 il grado 7 ripete il 6.
- La cartella `Cabbage/` è la prova precedente per Cabbage 2: non serve più.
- I limiti delle manopole sono ricavati da preset e schermate, perché manca il codice dell'app.
- Nel codice le modifiche al motore sono segnate con `CABBAGE`.
- Provato in Cabbage 3 su Linux. La versione in 3 file non è ancora stata provata sul Mac né in un DAW.

# Esercitazione ROS 2 – Sensore TacTip e divergenza del flusso

Non serve installare ROS: l'ambiente è gestito da **pixi** (ROS 2 Humble nativo su Windows).
Non servono privilegi di amministratore.

## 1. Prima della lezione (~5–10 GB di download)

1. **Estrai lo zip in un percorso breve e senza spazi**, ad esempio `C:\ros2_ws`.
   Evita Desktop, Documenti, OneDrive e cartelle annidate: Windows ha un limite sulla lunghezza
   dei percorsi e `pixi install` fallisce con l'errore *"Impossibile trovare il percorso specificato"*.
2. Installa **pixi** (PowerShell):
   ```powershell
   winget install prefix-dev.pixi
   ```
   Se `winget` non è disponibile, usa invece:
   ```powershell
   powershell -ExecutionPolicy ByPass -c "irm -useb https://pixi.sh/install.ps1 | iex"
   ```
   Chiudi e riapri il terminale e verifica con `pixi --version`.
3. Installa **VS Code** e apri la cartella del workspace (`File > Apri cartella`).
   Accetta il suggerimento di installare le estensioni consigliate (Python, Pylance).
4. Nel terminale, dentro la cartella del workspace:
   ```powershell
   pixi install
   pixi run build
   ```

## 2. Test: funziona tutto?

Nel terminale, dentro la cartella del workspace:

```powershell
pixi run launch
```

**Risultato atteso:** si apre una finestra OpenCV chiamata `/camera` che mostra il video registrato
(in loop). Nel terminale compare `Video "data/video_prova.mp4" aperto, pubblico su /camera ...`.

Con il launch ancora in esecuzione, apri un **secondo terminale** nella stessa cartella e lancia:

```powershell
pixi run topics
```

Nell'elenco devi vedere `/camera`. Chiudi tutto con `Ctrl+C` nel terminale del launch.

Se vedi il video e il topic `/camera`, l'ambiente è pronto. Altrimenti guarda la sezione 4.

## 3. Comandi utili

| Cosa | Comando |
|------|---------|
| Compilare (dopo aver modificato il codice) | `pixi run build` (o `Ctrl+Shift+B` in VS Code) |
| Lanciare con il video registrato | `pixi run launch` |
| Lanciare senza finestre | `pixi run launch-noviewer` |
| Usare un altro video | `pixi run launch "data/altro.mp4"` |
| Lanciare con il sensore reale | `pixi run launch-live <indice_camera>` (default 2; 0 = webcam integrata) |
| Vedere i topic | `pixi run topics` |
| Shell con ROS attivo | `pixi shell`, poi `call install\local_setup.bat`, poi i comandi `ros2 ...` |
| Ripartire da zero | cancella le cartelle `build`, `install` e `log`, poi `pixi run build` |

**Dopo ogni modifica al codice in `src/` rilancia `pixi run build`** e poi riavvia il launch:
su Windows la build copia i file in `install/`, quindi senza build il launch esegue ancora la vecchia versione.

Per chiudere tutto premi `Ctrl+C` nel terminale del launch (`ESC` su una finestra chiude solo quel viewer).

## 5. Struttura del pacchetto (`src/tactip_processing/`)

| File | Contenuto |
|------|-----------|
| `tactip_processing/video_manager.py` | Legge il video e pubblica i frame su `/camera` |
| `tactip_processing/image_viewer.py` | Mostra un topic immagine in una finestra OpenCV |
| `tactip_processing/utils.py` | Conversioni `sensor_msgs/Image` ↔ array numpy |
| `launch/tactip.launch.py` | Lancia la pipeline con il video |
| `launch/live_tactip.launch.py` | Lancia la pipeline con il sensore reale |

## 6. Dopo l'esercitazione

Tutto ciò che è stato installato si può rimuovere senza conseguenze per il resto del sistema.

1. **Copia il tuo codice** se vuoi tenerlo (cartella `src/`): cancellando il workspace sparisce anche quello.
2. **Chiudi VS Code e i terminali** che usano la cartella, poi **elimina il workspace** (l'ambiente ROS è
   nella sottocartella `.pixi`):
   ```powershell
   Remove-Item -Recurse -Force C:\ros2_ws
   ```
3. **Svuota la cache di pixi** (pacchetti scaricati, di solito qualche GB, condivisi tra i progetti):
   ```powershell
   pixi clean cache
   ```
4. **Disinstalla pixi**. Se l'hai installato con `winget`:
   ```powershell
   winget uninstall prefix-dev.pixi
   ```
Fai il punto 3 **prima** del punto 4: senza pixi il comando `pixi clean cache` non è più disponibile.

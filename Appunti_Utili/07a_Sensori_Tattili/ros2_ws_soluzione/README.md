# Esercitazione ROS 2 – TacTip (Windows)

Non serve installare ROS: l'ambiente è gestito da **pixi** (ROS 2 Humble nativo su Windows).
Non servono privilegi di amministratore.

## 1. Prima della lezione (una volta sola, ~5–10 GB di download)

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

## 2. Durante la lezione

| Cosa | Comando |
|------|---------|
| Compilare (dopo aver modificato il codice) | `pixi run build` (o `Ctrl+Shift+B` in VS Code) |
| Lanciare la pipeline | `pixi run launch` |
| Lanciare senza finestra | `pixi run launch-noviewer` |
| Lanciare con il sensore reale | `pixi run launch-live <indice_camera>` (default 2; 0 = webcam integrata) |
| Usare un altro video | `pixi run launch "data/altro.mp4"` |
| Vedere i topic | `pixi run topics` |
| Shell con ROS attivo | `pixi shell`, poi `call install\local_setup.bat`, poi i comandi `ros2 ...` |
| Ripartire da zero | cancella le cartelle `build`, `install` e `log`, poi `pixi run build` |

**Dopo ogni modifica al codice in `src/` rilancia `pixi run build`** e poi riavvia il launch:
su Windows la build copia i file in `install/`, quindi senza build il launch esegue ancora la vecchia versione.

Il launch apre 6 finestre OpenCV (nodo `image_viewer`): la camera, le due heatmap di densità e le mappe di divergenza del flusso ottico calcolate in tre modi (rosso = espansione, blu = compressione). Sono i tre metodi del nodo `divergence`:

| Metodo | Topic | Cosa fa |
|--------|-------|---------|
| `hs` | `/divergence_map_hs`, `/divergence_hs` | Horn-Schunck: flusso denso su tutta l'immagine |
| `lk` | `/divergence_map`, `/divergence` | Lucas-Kanade sui corner Shi-Tomasi dell'immagine `/image_processed` |
| `markers` | `/divergence_map_markers`, `/divergence_markers` | Lucas-Kanade sui marker (rilevati con Hough da `image_processing`, letti da `/markers`) |

Un solo metodo alla volta si lancia con `ros2 run tactip_processing divergence --ros-args -p method:=markers` (oppure `lk`, `hs`, più metodi separati da virgola, `all`).
Per chiudere tutto premi `Ctrl+C` nel terminale del launch (`ESC` sulla finestra chiude solo il viewer).

## 3. Problemi comuni

- **`pixi` non trovato**: riapri il terminale dopo l'installazione.
- **"Impossibile trovare il percorso specificato" in `pixi install`**: percorso della cartella troppo lungo.
  Sposta il workspace in `C:\ros2_ws`, cancella la cartella `.pixi` e riprova.
- **`package 'tactip_processing' not found`**: manca la build, esegui `pixi run build`.
- **Le finestre non si aprono**: controlla che non siano nascoste dietro VS Code;
  in alternativa `pixi run launch-noviewer` e avvisa il docente.
- **Autocompletamento VS Code assente**: `Ctrl+Shift+P` > *Python: Select Interpreter* >
  scegli `.pixi\envs\default\python.exe`.

## 4. Dopo l'esercitazione: pulizia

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
   Se hai usato lo script `install.ps1`, cancella la cartella `%USERPROFILE%\.pixi` e rimuovi
   `%USERPROFILE%\.pixi\bin` dal PATH utente.

Fai il punto 3 **prima** del punto 4: senza pixi il comando `pixi clean cache` non è più disponibile.

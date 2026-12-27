#import "stile.typ": *
#pagebreak()
= Glossario per lo studio
== Termini e acronimi
#fonte("Sintesi dei capitoli 1–8. Il numero in prima colonna rinvia al capitolo con le pagine originali e locali.")
#table(columns:(.42fr,1.56fr,1.64fr,2.1fr),table.header([Cap.],[Termine italiano],[Termine inglese],[Come riconoscerlo]),
[1],[Aptica],[Haptics],[Acquisizione e restituzione di stimoli tattili.],
[1],[Cinestesia],[Kinaesthesia],[Postura e movimento percepiti.],
[1],[Procedura esplorativa],[Exploratory procedure],[Gesto scelto in funzione della proprietà cercata.],
[1],[Campo recettivo],[Receptive field],[Regione sensibile alla stimolazione.],
[1],[Isteresi],[Hysteresis],[Differenza fra i due versi del ciclo.],
[1],[Fondo scala di uscita],[Full-scale output, FSO],[Escursione tra gli estremi.],
[2],[Estensimetro],[Strain gauge],[Griglia resistiva solidale al corpo.],
[2],[Fattore di estensimetro],[Gauge factor, GF],[Variazione relativa di resistenza per deformazione.],
[2],[Modo comune],[Common mode],[Variazione uguale ai due ingressi.],
[2],[Ripiegamento spettrale],[Aliasing],[Sovrapposizione delle repliche dopo il campionamento.],
[2],[Convertitore analogico-digitale],[Analog-to-digital converter, ADC],[Dalla tensione a un codice.],
[3],[Cedevolezza],[Compliance],[Risposta in deformazione a un carico.],
[3],[Condizionamento],[Conditioning],[Sensibilità relativa della soluzione alle perturbazioni.],
[3],[Minimi quadrati],[Least squares, LS],[Minimo della somma dei quadrati dei residui.],
[4],[Misura tattile intrinseca],[Intrinsic tactile sensing, ITS],[Dal sistema forza–momento al contatto.],
[4],[Centroide di contatto],[Contact centroid],[Punto equivalente della distribuzione di azioni.],
[4],[Forza interna],[Internal force],[Componente che non cambia la risultante sull’oggetto.],
[5],[Flusso ottico],[Optical flow],[Moto apparente sul piano immagine.],
[5],[Problema dell’apertura],[Aperture problem],[Indeterminazione del moto tangenziale.],
[5],[Riempimento],[Filling-in],[Propagazione della stima verso zone uniformi.],
[5],[Espansione dell’area di contatto],[Contact area spread rate, CASR],[Variazione dell’area per unità di forza.],
[5],[Tempo al contatto],[Time-to-contact, TTC],[Intervallo residuo prima di raggiungere la superficie.],
[5],[Controllo predittivo],[Model predictive control, MPC],[Ottimizzazione sull’orizzonte futuro.],
[6],[Densità con nucleo gaussiano],[Gaussian kernel density, GKD],[Somma di contributi centrati sui perni.],
[6],[Giunto freddo],[Cold junction],[Riferimento termico da compensare.],
[6],[Termoresistenza],[Resistance temperature detector, RTD],[Temperatura dalla resistenza di un metallo.],
[7],[Scalatura],[Scaling],[Rapporto fra escursioni nei due spazi.],
[7],[Riposizionamento],[Clutching],[Disaccoppiamento temporaneo per aggiornare il riferimento.],
[7],[Realtà positiva],[Positive realness, PR],[Test in frequenza per il modello lineare.],
[7],[Trasparenza],[Transparency],[Corrispondenza fra impedenza remota e percepita.],
[8],[Osservatore di passività],[Passivity observer, PO],[Contabilità energetica alle porte.],
[8],[Controllore di passività],[Passivity controller, PC],[Correzione dissipativa del deficit.],
[8],[Serbatoio di energia],[Energy tank],[Riserva disponibile per il comando.],
[8],[Vincolo virtuale],[Virtual fixture],[Guida o regione interdetta.],
[8],[Punto di interazione aptica],[Haptic interaction point, HIP],[Punta controllata dal dispositivo.],
[8],[Punto intermedio],[Intermediate haptic interaction point, IHIP],[Punto ammissibile sulla superficie.],
[8],[Restituzione aptica],[Haptic rendering],[Calcolo e attuazione della reazione.])
== Simboli che cambiano significato
#fonte("Rinvii alle equazioni dei capitoli. Le unità meccaniche sono quelle del modello traslazionale, salvo diversa indicazione.")
#table(columns:(.6fr,1.15fr,3.8fr),[Segno],[Contesto],[Significato e controllo],
[$E$],[Ponti, travi, immagini, porte],[Tensione in V in @ponte, modulo di Young in Pa in @assiale, luminosità in @flusso, energia in J in @po.],
[$K$],[Trasduzione e stima],[Adimensionale in @estens. Moltiplicatore del gradiente in @its, dipendente dalla scala di $S$. Guadagno in @kalman. Rigidezza in N/m in @parete.],
[$C$],[Misura e fusione],[Matrice segnali per carichi in @diretto, capacità in F in @sezione, varianza angolare in @kalman.],
[$M$],[Inversione],[Combinazione di canali in @ls, matrice 2 × 2 dei gradienti in @lk, numero di marcatori in @gkd.],
[$p$],[Meccanica],[Vettore dei carichi in @diretto, forza di contatto in @its. I momenti richiedono un polo e unità coerenti con il braccio.],
[$u,v$],[Immagini],[Velocità in pixel per unità di tempo in @flusso. Coordinate in pixel in @hough.],
[$h,H$],[Stima e rete],[Larghezza del nucleo in @gkd, legge di taratura in @voxel. In @ibrida e @ibridabis cambiano le variabili indipendenti.],
[$alpha$],[Modelli],[Rapporto resistivo in @quarto, regolarizzazione in @hs, smorzamento in N s/m in @serie.],
[$T$],[Termica e tempo],[Temperatura in @rtd e temperatura assoluta in @steinhart. Passo in secondi in @parete. In apice su una matrice indica trasposizione.],
[$W$],[Passività],[Lavoro in J in @passiva. In @storia si deve moltiplicare la somma per $Delta T$ per ottenere joule.])
#pagebreak()
= Laboratori e letture
== Preparazione degli ambienti
#fonte("Appunti_Utili · 03d_Avvio_laboratori.pdf, orig. e loc. 1–2 · 03f_ITS/INSTALL.pdf, pp. 1–4 · README delle singole esercitazioni")
Le istruzioni riguardano il materiale del corso. La compilazione di questa dispensa richiede solo Typst. Per mantenere i dati riproducibili conviene usare copie di lavoro degli esercizi e conservare separati gli scheletri iniziali.

*Calibrazione e contatto.* Verificare con `python --version` che la versione sia almeno 3.10. La guida 03d propone VS Code o PyCharm. I nomi Calibrazione e ITS della guida corrispondono nel repository alle cartelle con prefissi 03e e 03f. Selezionare l’interprete dell’ambiente di lavoro. Per 03e eseguire `python main_completo.py` dalla cartella con i dati. Per confrontare la soluzione ITS, usare in una copia il contenuto di `its_solver_completo.py` come `its_solver.py` nel pacchetto `its`. Eseguire `python -m pytest -q tests/test_its.py` dalla radice di 03f. Il test di posa richiede l’interfaccia discussa nel @cap-D.

*Flusso ottico.* Nella cartella 04a con NumPy e OpenCV, si può confrontare la stessa sequenza con i seguenti comandi. L’ultimo isola il primo aggiornamento ai minimi quadrati.
```
python main.py tactip_pin_expansion.mp4 --method hs
python main.py tactip_pin_expansion.mp4 --method lk
python main.py tactip_pin_expansion.mp4 --method lk --lk_impl scratch --lk_iterations 1
```
*Immagini tattili.* La guida 07a usa Pixi per ROS 2 Humble su Windows. Copiare il singolo workspace in un percorso breve senza spazi, fuori dalle cartelle sincronizzate. Installato Pixi, verificare `pixi --version`. Dal workspace eseguire nell’ordine `pixi install`, `pixi run build` e `pixi run launch`. In un secondo terminale usare `pixi run topics` per cercare `/camera`. Questi sono controlli previsti dalla guida. ROS 2 non è stato avviato per questa dispensa. La prova del laboratorio del 23 novembre rielabora i video forniti con uno script separato.
== Orientamento nelle letture facoltative
#fonte("Appunti_Approfondimento/README.md e inventario complementi.csv · prefissi relativi alla sola cartella degli approfondimenti")
#table(columns:(1fr,1.55fr,3fr),[Capitolo],[File],[Punto di ingresso],
[3–4],[03a, 03b],[Progetto ottimo e localizzazione intrinseca.],
[5],[04a-01 a 04a-03, 04b, 04c, 04d],[GelSight, confronto dei flussi, Horn–Schunck e Lucas–Kanade.],
[5–6],[04e, 04f, 05a, 07a],[Scorrimento, cedevolezza, sensore ibrido e ionogel.],
[7],[08a],[Riferimenti bibliografici. La nota matematica è invece negli utili.],
[8],[09a, 09b, 09d poi 09c, 09e],[Interfaccia, teleoperazione, limiti con ritardi e rinforzo cutaneo.])

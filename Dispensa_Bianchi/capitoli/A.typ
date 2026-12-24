#import "../stile.typ": *
#pagebreak(weak: true)
= Dal gesto alla misura <cap-A>

== Premessa
#fonte("01_Tactile Systems for Robotics_Intro.pdf · orig. e loc. 1–14 · Calendario_Lezioni.pdf, pp. 1–3 · Suggerimenti_Prof.png, 14 dicembre")

Come afferrare un frutto senza schiacciarlo? Una telecamera aiuta a scegliere dove chiudere le dita. Una volta che il frutto nasconde la superficie interna della pinza, due prese dall'aspetto simile possono avere esiti opposti. In una la buccia sta cedendo, nell'altra il frutto comincia a scivolare. Per decidere se allentare o stringere la presa occorre capire come il contatto evolve sotto carico.

L'*aptica* (_haptics_, dal greco _haptesthai_, toccare) studia il tatto. La mano, organo privilegiato dell'esplorazione, è allo stesso tempo lo strumento che modifica lo stimolo e la sede di molte misure. Le neuroscienze studiano come dall'attività sensoriale si arrivi a una percezione. In robotica si sceglie quale funzione riprodurre, come acquisire informazione sul contatto (_sensing_) e come restituire uno stimolo a una persona (_rendering_). Per leggere la @fig-aptica conviene seguire separatamente i due percorsi.

#ill("aptica", 68%, [Dalla cute alla rappresentazione sensoriale e dal sensore all'interfaccia. Fonte 01, p. 10, con esempi di Fani et al. e Yuan et al.]) <fig-aptica>

In basso a destra, un dispositivo osserva una superficie e produce un'immagine. Per un robot autonomo può bastare che un algoritmo ne ricavi un allarme di scorrimento. A sinistra, il destinatario è una persona. Un'interfaccia aptica comprende sensori, attuatori e controllo. Misura il gesto, lo mette in relazione con un ambiente reale o simulato e produce uno stimolo percepibile. Un avviso vibratorio comunica un evento. Una forza che si oppone alla chiusura delle dita modifica anche il moto. In questo secondo caso si deve valutare l'energia che l'attuatore può scambiare con l'utente.

=== Dall'osservazione a una domanda sperimentale

I quattro casi di 01, p. 4, illustrano scelte diverse. Per un braccio che manipola oggetti su un tavolo (Averta et al., 2020) chiediamo quando sia sicuro sollevare. Per il polpastrello ottico (Lepora et al., 2021) chiediamo quali spostamenti interni siano informativi. Nel sistema indossato al braccio (Fani et al., 2018) interessa dove il corpo riceve lo stimolo. Nell'interazione con oggetti virtuali (Meli et al., 2014) il contatto deve essere calcolato a partire dal gesto. Sono domande motivate dalle immagini. I fotogrammi non forniscono una misura di prestazione.

Il confronto attribuito a Johansson (2005) in 01, p. 7, affianca le condizioni “normal” e “blocked”. Per isolare il contributo della sensibilità si potrebbe ripetere una manipolazione mantenendo uguali oggetti, obiettivo e visibilità. Si misurerebbero separatamente tempo, errori di presa e carico massimo. Un soggetto potrebbe compensare la perdita di un indizio rallentando e guardando le dita. Un eguale numero di successi nasconderebbe allora un cambiamento di strategia. Questo è un possibile disegno di prova. Dai due fotogrammi non si ricavano protocollo di blocco, tempi né differenze statistiche.

=== Percorso di studio e prova orale

La prova orale richiede di discutere criticamente percezione umana, sistemi aptici, sensori di forza e tattili, progetto, controllo e teleoperazione bilaterale. Le discussioni guidate, le dimostrazioni e i casi sperimentali servono ad applicare la teoria. Per preparare un caso conviene partire dal compito, disegnare la catena fisica, identificare la misura disponibile e indicare un risultato che smentirebbe il modello adottato.

Il programma di 01, p. 12, si può seguire in entrambe le direzioni. Dalla mano al robot si passa dai recettori alla trasduzione (@cap-B), al progetto multiasse (@cap-C) e alla localizzazione del contatto (@cap-D). Le immagini e le unità inerziali aggiungono indizi spaziali e temporali (@cap-E), la misura termica aiuta a distinguere materiali (@cap-F). Tornando all'utente, le interfacce a impedenza o ammettenza collegano moto e forza (@cap-G). Dispositivi indossabili, sostituzione cutanea e ambienti virtuali o aumentati richiedono di scegliere quali indizi restituire (@cap-H). Per il canale ritardato il programma menziona anche riferimento e perdite di energia, energie entranti e uscenti, TDPC unificato e variabili d'onda. L'elenco iniziale da solo non indica il dettaglio svolto in aula.

La p. 14 ammette la discussione di articoli e casi applicativi. Nell'avviso del 14 dicembre il docente indica come sufficienti le slide aggiornate e le spiegazioni in aula. La p. 13 suggerisce, come riferimento, B. Siciliano e O. Khatib (a cura di), _Springer Handbook of Robotics_, seconda edizione, capitoli sui sensori di forza e tattili, sull'aptica e sulla telerobotica. I materiali sono distribuiti sulla piattaforma universitaria. Questa dispensa ricostruisce le lezioni dalle fonti disponibili, senza registrazioni. Le domande proposte servono all'autovalutazione.

Il registro distingue 48 ore di lezione e 9 di esercitazione, il 26 ottobre, 10 novembre e 14 dicembre per 3, 2 e 4 ore. Il 23 novembre è una lezione pratica. Il 5 ottobre l'attività è sospesa e il 9 novembre si tiene solo la prima ora. I prefissi delle fonti seguono le guide del repository. La pagina originale conta la copertina, la locale riparte da uno in ogni segmento.

== Perché il tatto richiede un'azione
#fonte("02-01_Force_Sensing_pp001-063.pdf · orig. e loc. 1–19")

La ricerca robotica sul tatto ha una storia lunga quanto quella sulla visione. La loro diversa diffusione industriale, richiamata all'inizio del corso, pone una domanda di progetto. Quali informazioni si possono raccogliere con un'unica architettura? Prima di confrontare le tecnologie, leggiamo per righe la @fig-compiti. Ciascuna riga conserva lo scopo del gesto passando dalla mano umana al robot.

#ill("compiti", 96%, [Manipolazione, esplorazione e risposta a un contatto esterno. Fonte 02-01, pp. 4–5, Springer Handbook of Robotics, 2016.]) <fig-compiti>

*Manipolare.* Abbottonare una camicia richiede piccoli aggiustamenti mentre il tessuto nasconde parte del bottone. Nella pinza robotica interessa dove sono i contatti, come si muovono e se le forze mantengono la presa stabile. Aumentare la forza può arrestare uno scorrimento, ma può anche danneggiare il frutto della raccolta automatica. Per fragole e pomodori, esempi della p. 6, localizzare il frutto prima della presa e regolare il serraggio durante il distacco sono problemi distinti.

*Esplorare.* Facendo scorrere il dito su campioni diversi si cerca un'informazione sulla superficie. Premendo si interroga la risposta alla deformazione. Anche a riposo, il contatto termico può offrire un indizio sul materiale. L'identificazione dell'oggetto richiede di combinare questi indizi locali con la posizione in cui sono stati acquisiti.

*Reagire.* Se una persona tocca il braccio del robot, il contatto può avvenire lontano dalla pinza. Un sensore sul solo polpastrello non copre il tratto urtato. Per distinguere un tocco leggero da un impatto contano anche la banda e il ritardo. Nelle applicazioni remote, dalle aree pericolose all'esplorazione subacquea o spaziale, la reazione locale e l'informazione inviata all'operatore possono avere tempi diversi. Nella micromanipolazione e nella chirurgia assistita si aggiunge il problema di cambiare scala.

=== Che cosa si misura davvero

Una matrice CCD trasferisce sequenzialmente le cariche verso un'uscita comune nello schema di p. 8. La matrice CMOS illustrata integra elettronica nei pixel e consente letture in parallelo. In entrambi i casi si ottiene una griglia regolare di campioni senza toccare l'oggetto. L'integrazione di milioni di elementi, la lettura efficiente e la fabbricazione su larga scala spiegano l'utilità di un formato comune di immagine.

Sul dito bisogna già scegliere tra una forza normale in newton e una pressione in pascal. La prima somma i contributi locali. La seconda può evidenziare una concentrazione pericolosa anche a forza totale modesta. Lo stesso vale per il taglio tangenziale e la sua distribuzione. Vibrazione, deformazione, scorrimento, tessitura superficiale (_texture_), rugosità, temperatura e flusso termico richiedono interpretazioni diverse. Una telecamera interna può osservare la pelle di un sensore ottico, ma per inferire una forza occorre conoscere anche la risposta meccanica della pelle.

*Ricostruzione meccanica dalle pp. 9–10.* Consideriamo una zona piana $A$ con normale costante e pressione compressiva $p_(n) (x,y) >= 0$. Suddividiamola in celle di area $Delta A_i$ in m². Se la pressione è quasi uniforme nella cella, questa trasmette $p_(n,i) Delta A_i$ newton. Sommando le forze parallele e affinando la suddivisione si ricava
$ F_n approx sum_i p_(n,i) Delta A_i, quad F_n = integral.double_A p_(n) (x,y) dif A, quad overline(p)_n = F_n / A . $ <pressione>
Qui $A$ indica anche l'area totale positiva nell'ultimo rapporto. Su una superficie curva cambiano le direzioni. Si devono sommare le trazioni vettoriali in un riferimento comune prima di proiettarle.

*Esempio didattico.* Su un'impronta di 100 mm² una pinza esercita 2 N. Poiché 1 mm² vale $10^(-6)$ m², la pressione media è $2/10^(-4)=20000$ Pa, cioè 20 kPa. Se su due metà di uguale area si hanno 30 e 10 kPa, la prima contribuisce con $30000 dot 50 dot 10^(-6)="1,5"$ N, la seconda con 0,5 N. Il totale torna a 2 N e il picco supera la media del 50%. Un solo canale di forza non distingue i due profili. Misurare anche il momento aiuterebbe a distinguere questi carichi asimmetrici, ma lascerebbe indeterminate molte distribuzioni simmetriche.

La pressione stessa dipende dal comando. La forza applicata, la direzione e la velocità di avvicinamento, la geometria, il moto e la cedevolezza del rivestimento determinano il segnale. In appoggio statico, durante lo scorrimento e all'impatto si eccitano dinamiche diverse. Il controllo cambia il contatto al campione successivo. Questa dipendenza rende il progetto meccanico parte dell'esperimento.

Una copertura cedevole si adatta a superfici curve e distribuisce il carico, ma può introdurre non linearità, isteresi e deriva. Un attrito elevato aiuta a trattenere e ostacola il riposizionamento per scorrimento. Irrigidire la protezione contro urti e abrasione può modificare il dettaglio trasmesso ai sensori. Estendere la copertura aggiunge cavi, punti di flessione e dati da trasferire. Il compromesso coinvolge così prestazioni, strategia di manipolazione e sicurezza dell'interazione.

=== Sette coordinate della luce e infiniti gradi di libertà del contatto

La @fig-raggi rappresenta più posizioni di osservazione dentro uno stesso volume. Per ciascuna posizione il ventaglio di raggi descrive le direzioni da cui arriva luce.

#ill("raggi", 61%, [Campionamento della luce per posizione e direzione. Fonte 02-01, p. 16, S. E. Palmer, Vision Science, 1999.]) <fig-raggi>

La funzione plenottica associa un valore del campo luminoso a una direzione $l$, alla posizione di osservazione $v$ in metri, alla lunghezza d'onda $lambda$ e all'istante $t$ in secondi. Conserviamo il dominio formale delle slide, usando lunghezze d'onda fisicamente positive.
$ p(l,v,lambda,t), quad l in S^2, quad v in RR^3, quad lambda in RR, quad t in RR^+ . $ <pleno>
Il versore $l$ appartiene alla sfera unitaria. Le sue tre componenti soddisfano $l_x^2+l_y^2+l_z^2=1$, quindi bastano localmente due angoli. Sommando due coordinate direzionali, tre di posizione, una spettrale e una temporale otteniamo sette variabili indipendenti. Il numero sette descrive il dominio della funzione. Memorizzarne tutti i valori richiederebbe comunque un continuo di campioni.

Una camera ideale a foro centrale fissa $v$. Le due coordinate del pixel individuano una direzione. L'esposizione raccoglie luce per un intervallo temporale e il canale cromatico risponde a una banda di lunghezze d'onda. La descrizione percettiva in tinta, saturazione e luminosità riduce ulteriormente la complessità. Dalla terna non si ricostruisce in generale l'intero spettro. L'esempio di p. 17 mostra che una rappresentazione utile può perdere informazione.

Per il tatto si considerino invece i due corpi della @fig-profili. Il grigio conserva la forma iniziale e il contorno scuro mostra la configurazione dopo il carico. Entrambi i corpi cambiano forma.

#ill("profili", 57%, [Dal primo contatto alla deformazione dei solidi A e B. Fonte 02-01, p. 18, V. Hayward, “Is there a ‘plenhaptic’ function?”, 2011.]) <fig-profili>

Per specificare come è stato prodotto lo stimolo si può dover assegnare lo spostamento di ogni punto dei corpi. In un modello continuo la configurazione stessa è una funzione. Una discretizzazione con $N$ nodi e tre spostamenti per nodo ha $3N$ incognite prima dei vincoli. Aumentando la risoluzione può aumentare $N$ senza un limite fissato dal problema generale. È qui che si colloca la difficoltà delle pp. 12–19. Anche se lo spazio fisico è tridimensionale, lo spazio delle configurazioni deformate ha in generale dimensione infinita.

La relazione @pressione propone una riduzione drastica di questo problema. Si sceglie di conservare un integrale del campo. Se interessa la stabilità di una presa, si potranno aggiungere i momenti e un modello di attrito. Se interessa dove inizia a scorrere la pelle, si vorrà invece osservare il campo locale. La domanda biologica diventa allora precisa. Quali proprietà del contatto seleziona la mano e quali movimenti le rendono accessibili?
== Pelle, movimento e percezione estesa
#fonte("02-01_Force_Sensing_pp001-063.pdf · orig. e loc. 20–36 · procedure di Lederman e Klatzky, 1993")

Per giudicare un frutto a occhi chiusi possiamo far scorrere il dito sulla buccia, premere, sollevare o avvolgere. Il gesto non è una fase preliminare della misura. Stabilisce quali proprietà dell'oggetto produrranno un segnale osservabile. Proviamo a leggere la @fig-gesti per colonne, chiedendoci quale informazione si perderebbe se il dito restasse immobile.

#ill("gesti", 44%, [Sei procedure esplorative e proprietà associate. Fonte 02-01, p. 21.]) <fig-gesti>

Il *moto laterale* trasforma variazioni spaziali della superficie in una successione temporale di sollecitazioni. La *pressione* mette in relazione la forza con l'affondamento e offre un indizio di durezza. Il *contatto statico* lascia evolvere lo scambio termico senza aggiungere il riscaldamento dovuto allo sfregamento. Per confrontare due campioni occorre controllare anche la temperatura iniziale del dito.

Il *sollevamento senza sostegno* trasferisce il carico alla mano. A velocità costante la componente verticale della forza totale esercitata sull'oggetto equilibra il peso. Durante l'accelerazione interviene anche l'inerzia. L'*avvolgimento* dà una stima della forma globale e del volume, perché più dita incontrano contemporaneamente punti diversi della superficie. L'*inseguimento del contorno* sacrifica la simultaneità per campionare in sequenza variazioni di curvatura. Per ricomporre la forma serve ricordare dove si trovava il dito a ogni contatto.

=== Separare la scala spaziale da quella temporale

*Ricostruzione didattica.* Consideriamo creste parallele separate da un passo $d$ in metri misurato lungo la normale alle creste nel piano. Il dito scorre a velocità costante $v$ in m/s formando un angolo $theta$ con questa normale. La componente che attraversa le creste vale $v cos theta$. Per incontrare una nuova cresta bisogna percorrere un passo lungo la normale. Per $v abs(cos theta)>0$ il periodo $T$ in secondi e la frequenza fondamentale $f$ in hertz sono quindi
$ T=d/(v abs(cos theta)), quad f=1/T=(v abs(cos theta))/d . $ <creste>

Se il dito si muove lungo le creste, la frequenza degli attraversamenti scende a zero. Se inverte la direzione ripercorrendo la stessa linea, il modulo della frequenza resta uguale. Per distinguere il verso occorre un altro indizio. Il calcolo suppone scorrimento relativo uniforme, periodicità e un evento per passo. Non predice l'ampiezza della vibrazione, che dipende anche dalla pressione, dall'attrito e dalla meccanica della cute.

*Esempio costruito.* Con $d="0,5"$ mm e $v=40$ mm/s in direzione normale si hanno $40/("0,5")=80$ Hz. In 0,1 s si percorrono 4 mm, ossia otto passi, come previsto. Ruotando la direzione di 60° la componente normale scende a 20 mm/s e si osservano 40 Hz. La stessa frequenza si otterrebbe su una superficie di passo 1 mm esplorata normalmente a 40 mm/s. Attribuire l'intera variazione alla superficie porterebbe a raddoppiare erroneamente il passo. È un primo esempio dell'ambiguità direzionale che ritroveremo in @apertura.

=== Posizione della mano e stimolazione della cute

La *propriocezione* riguarda la percezione dello stato del corpo. La *cinestesia* (_kinaesthesia_) è usata qui nell'accezione ampia delle pp. 30–31, che comprende posizione e movimento degli arti e del tronco, elaborazione di forze e spostamenti, stato di contrazione e tensione muscolare. Nella *sensibilità cutanea* (_cutaneous sensing_) lo stimolo agisce sulla cute. Tessitura, morbidezza e temperatura sono esempi di proprietà che possiamo giudicare sfruttandola. Le due descrizioni si sovrappongono perché la pelle si tende anche quando si muove un'articolazione.

Nella @fig-fuso conviene partire dal muscolo, poi seguire il dettaglio ingrandito e infine tornare verso il midollo. I recettori articolari contribuiscono all'informazione sulla posizione e sul movimento. I fusi neuromuscolari hanno un ruolo centrale nella stima della lunghezza muscolare e delle sue variazioni.

#ill("fuso", 64%, [Fibre intrafusali ed extrafusali, afferenze Ia e II e innervazione motoria del fuso. Fonte 02-01, p. 31.]) <fig-fuso>

Le fibre intrafusali sono all'interno del fuso, le extrafusali costituiscono la parte principale del muscolo rappresentato. Le vie afferenti portano informazione dai recettori verso il sistema nervoso centrale. Il disegno distingue anche le vie motorie gamma dirette al fuso. Estensione e velocità di variazione della lunghezza sono due indizi distinti. Una vibrazione può produrre rapide variazioni locali anche senza un ampio spostamento netto dell'arto. Al quadro contribuiscono la tensione passiva dei muscoli e la deformazione cutanea sopra le articolazioni.

La @fig-stiramento mette a confronto lo stiramento generato dal gesto e quello modificato da un dispositivo. Il punto interessante è che si interviene su uno degli indizi disponibili durante il movimento attivo.

#ill("stiramento", 58%, [Stiramento controllato a sinistra e naturale a destra. Fonte 02-01, p. 22, Fontana et al., “Augmenting natural skin stretch during active finger motion reshapes hand proprioception”.]) <fig-stiramento>

La pelle sopra un dito che si flette cambia configurazione. Se il sistema nervoso usa anche questo segnale per stimare la postura, aumentare lo stiramento può modificare la configurazione percepita. È il risultato qualitativo richiamato dal titolo del lavoro. Dalla figura non possiamo stimare l'entità dell'errore angolare né il peso relativo di ciascuna afferenza. Per la progettazione di dispositivi indossabili ne discende una cautela. Uno stimolo cutaneo scelto per comunicare un contatto può interferire anche con la percezione del gesto.

=== Dalla superficie ai campi recettivi

La cute, l'organo più esteso del corpo, rappresenta indicativamente il 15% della massa corporea e ricopre quasi 2 m² nelle stime delle pp. 20 e 32. Le sue proprietà meccaniche sono non lineari. Raddoppiare l'affondamento non implica quindi raddoppiare né la forza né l'area di contatto. La cute pelosa, più sottile, copre gran parte del corpo. Oltre alle strutture associate ai follicoli, la p. 32 ricorda le afferenze CT legate alla valenza affettiva e sociale di alcuni stimoli, come una carezza. La cute glabra, priva di peli e più spessa, si incontra sul palmo, sulla superficie palmare delle dita e sulla pianta del piede.

Osserviamo la cute glabra nella @fig-cute. Procedendo dall'esterno si attraversano lo strato corneo e il resto dell'epidermide, con i cheratinociti rappresentati a punti, fino all'interfaccia ondulata con il derma. Lo stesso carico esterno produce sollecitazioni diverse alle varie profondità.

#ill("cute", 58%, [Sezione della cute glabra e sedi delle quattro classi di meccanorecettori. Fonte 02-01, p. 34, schema ripreso anche alle pp. 20, 27 e 33.]) <fig-cute>

I dischi di Merkel e i corpuscoli di Meissner sono prossimi all'interfaccia epidermide–derma. Le terminazioni di Ruffini sono situate più in profondità nel connettivo, anche vicino all'unghia. I corpuscoli di Pacini sono raffigurati ancora più in profondità con la tipica struttura lamellare. Lo schema è qualitativo. Una distanza misurata sul disegno non è una profondità anatomica.

Il *campo recettivo* di un'afferenza è la regione della superficie in cui uno stimolo adeguato ne modifica l'attività. Per determinarlo si potrebbe spostare una piccola sonda mantenendo confrontabili forma e intensità dello stimolo, registrando dove la risposta supera un criterio prefissato. L'estensione così stimata dipende dal protocollo. Campi vicini possono sovrapporsi. La densità conta invece quante unità si riferiscono a una data area. Il reciproco della densità ha le dimensioni di un'area, mentre i campi della @tab-rec sono espressi mediante una lunghezza.

#figure(
  table(columns:(1.35fr, .65fr, 1fr, 1fr, 1fr, 1.25fr),
    table.header([Recettore],[Tipo],[Densità\ max/cm²],[Campo\ mm],[Banda\ Hz],[Adattamento]),
    [Merkel],[SA I],[500+],[≈ 0,5],[0–100+],[Lento],
    [Meissner],[FA I],[100+],[3–4],[10–300+],[Rapido],
    [Ruffini],[SA II],[10+],[10+],[0–300+],[Lento],
    [Pacini],[FA II],[20+],[20+],[20–900+],[Rapido]),
  caption: [Proprietà indicative dei meccanorecettori. Fonte 02-01, pp. 32–34. Il segno + riproduce la convenzione della tabella di p. 34.],
) <tab-rec>

Le sigle SA e FA indicano rispettivamente adattamento lento e rapido (_slowly adapting_, _fast adapting_). Applichiamo una pressione, manteniamola e poi rilasciamo. Durante il plateau le unità lente conservano una risposta sostenuta, quelle rapide segnalano soprattutto le transizioni. La distinzione I/II corrisponde qui alla diversa estensione dei campi, più circoscritti nel primo gruppo. Sono due criteri indipendenti. Un campo piccolo può segnalare sia un carico persistente sia il suo cambiamento.

*Quali indizi si combinano nella presa?* Merkel contribuisce al tocco leggero, alla pressione sostenuta e al dettaglio spaziale più grossolano, con indizi su morbidezza, peso e carichi di manipolazione. Meissner risponde alle variazioni di contatto, a vibrazioni di frequenza relativamente bassa e all'inizio dello slittamento. Ruffini segnala deformazioni del tessuto associate a taglio, forze e momenti sulle dita. Pacini è particolarmente utile per transitori e vibrazioni rapide. Sia Meissner sia Pacini possono contribuire alla percezione di tessiture fini e all'individuazione di cambiamenti di aderenza.

Le bande si sovrappongono. Gli 80 Hz dell'esempio @creste rientrano in tutti e quattro gli intervalli indicati. Questo non significa che le risposte abbiano uguale ampiezza o che lo stimolo superi tutte le soglie. La banda descrive una risposta a stimoli variabili, mentre l'adattamento descrive come cambia la risposta quando lo stimolo viene mantenuto. Una frequenza massima nella tabella non è una frequenza di campionamento per una mano robotica.

=== Quante afferenze servono per localizzare un contatto?

La @fig-mappe mostra la densità sulla mano, con scala cromatica comune da 0 a 140 per cm² e valore intermedio 70. Il rosso più intenso compare sulle estremità delle dita, in particolare per FA I. SA I mostra anch'essa un addensamento distale. I due tipi II appaiono più uniformi alla scala usata.

#ill("mappe", 75%, [Distribuzione spaziale nelle classi FA I, SA I, FA II e SA II. Fonte 02-01, p. 33.]) <fig-mappe>

#nota("Limite dei conteggi")[
Le pp. 20 e 27 riportano circa 12 000 afferenze tattili nella mano. A p. 33 compaiono circa 2 000 per ciascun polpastrello e 10 000 nel resto della cute glabra delle dita e del palmo. Per cinque dita l'addizione darebbe $5 dot 2000 + 10000 = 20000$ se le regioni fossero disgiunte e le unità confrontabili. Lo scarto è 8 000. Non si può ricavare un totale univoco dalle slide.
]

Anche la scala della mappa termina sotto il massimo 500+ per cm² della voce Merkel nella @tab-rec. Una struttura recettoriale, una fibra che innerva terminazioni e il valore medio su una zona sono unità di conteggio diverse. Senza una definizione comune della popolazione e della superficie usata per la media, sarebbe arbitrario sostituire il valore della mappa a quello della tabella oppure moltiplicare il massimo locale per l'area della mano.

La termocezione aggiunge un altro canale. Nella @fig-vie il blu contrassegna la stimolazione da freddo e il rosso quella da caldo. Si seguono le terminazioni cutanee, il nervo sensitivo e il passaggio nel midollo fino alla rappresentazione encefalica.

#ill("vie", 65%, [Vie schematizzate della sensibilità termica. Fonte 02-01, p. 35.]) <fig-vie>

I colori distinguono percorsi sensoriali. Mancano una scala di temperatura e una scala di frequenza di scarica, quindi il disegno non fornisce una curva di taratura. Per un dito artificiale occorre distinguere la temperatura del trasduttore dall'informazione sul materiale ricavabile dal transitorio di contatto, come vedremo nel @cap-F.

=== Corpo, strumento e ambiente

Nelle pp. 23–26 il richiamo a _The Extended Mind_ di Clark e Chalmers sposta l'attenzione dal solo elaboratore al sistema formato da cervello, corpo e ambiente in interazione. In termini robotici, il corpo vincola le azioni possibili, l'azione modifica l'ambiente e le sensazioni alimentano la decisione successiva. Possiamo riconoscere due meccanismi distinti.

Con il *calcolo morfologico* (_morphological computation_) la struttura fisica svolge parte della trasformazione che altrimenti richiederebbe un calcolo o un comando esplicito. Un polpastrello cedevole si adatta al profilo distribuendo il carico. Le mani RBO-Hand 3 e Pisa/IIT SoftHand illustrano questo orientamento al progetto. Il vantaggio può avere un costo informativo. Una pelle che diffonde la pressione può rendere meno distinguibili due piccoli rilievi vicini.

Con la *percezione attiva* (_active sensing_) si decide quale azione genererà un'osservazione utile. Ripetendo l'esplorazione di @creste a due velocità note si può verificare se la frequenza cresce in proporzione alla velocità. Un picco che resta fisso può suggerire una risonanza del sistema. Per distinguerla da una caratteristica dell'oggetto servirebbe una prova ulteriore, per esempio cambiando superficie.

*Esempio ragionato di percezione estesa.* Teniamo uno stilo rigido e facciamone scorrere la punta su una scanalatura. Il contatto interessa la punta, i recettori sono nella mano. Con presa stabile e moto lento, la forza alla punta genera all'impugnatura una risultante e un momento che dipende dal braccio. Spostando la presa cambia il momento anche a parità di forza. Se lo stilo flette o vibra, il segnale dipende anche dalla sua dinamica. La localizzazione distale richiede dunque una relazione fra geometria, azione e risposta. Ritroveremo la stessa necessità nel trasporto del momento di @polo.

La proposta delle pp. 27–28 e 36 è sfruttare la deformabilità del rivestimento e la dinamica del gesto per progettare sia il corpo sia l'algoritmo. La morbidezza è funzionale a questa strategia biomimetica. Un elemento rigido strumentato può invece essere appropriato se interessa una risultante. Per decidere serve ora specificare come una variazione fisica diventa un'uscita misurabile.
== Trasduzione e intervallo utile
#fonte("02-01_Force_Sensing_pp001-063.pdf · orig. e loc. 37–44")

La p. 37 usa “tattile” in senso stretto per le variazioni di stimolazione cutanea nell'uomo. Il termine aptica ha il significato più ampio introdotto in apertura. Per il robot un sensore tattile è un dispositivo, o un sistema, che permette di misurare per contatto una proprietà di un oggetto. Una definizione operativa, ripresa da Dahiya e coautori, specifica anche dove cercare l'informazione. Si rilevano e misurano parametri di contatto in una regione prefissata. Rilevare la presenza del contatto, misurarne la forza e inferire una proprietà dell'oggetto sono tre operazioni diverse.

La *trasduzione* può richiedere più conversioni prima che l'uscita sia adatta all'elaborazione, alla trasmissione o alla visualizzazione. Nel @cap-B una forza deformerà un elemento elastico, la deformazione varierà una resistenza e il circuito alimentato produrrà una tensione. La forza da sola non fornisce l'energia elettrica di alimentazione. Per caratterizzare il sistema possiamo intanto trattarlo come una scatola nera, dichiarando quali componenti includiamo fra l'ingresso $x$ e l'uscita $y$.

=== Dalla caratteristica diretta all'inversione

La legge nominale $y_0=f(x)$ può essere data da un'equazione, un grafico o una tabella. Deve descrivere il comportamento ideale nel campo di lavoro. Un termistore o un pirometro può avere una caratteristica ideale curva. Una termoresistenza e un sensore meccanico di pressione si possono spesso rappresentare con una retta entro un tratto limitato. La curvatura prevista dal modello va distinta dallo scostamento reale rispetto al modello.

*Ricostruzione dalla definizione di sensibilità.* Confrontiamo due ingressi separati da $Delta x$ e dividiamo il cambiamento dell'uscita per quello dell'ingresso. Accorciando l'intervallo in prossimità di $x_0$, dove la curva è differenziabile, la pendenza della secante tende a quella della tangente. Il primo ordine di Taylor fornisce il modello locale
$ S(x_0)=lim_(Delta x -> 0) (f(x_0+Delta x)-f(x_0))/(Delta x)=f'(x_0),
 quad Delta y approx S(x_0) Delta x . $ <sensibilita>
Per un ingresso in newton e un'uscita in volt la sensibilità si misura in V/N. Con la legge affine $y_0=G x + O$, corrispondente a $y=m x+q$ di p. 52, è costante e vale $G$. L'intercetta $O$ è l'uscita a ingresso nullo, misurabile direttamente se zero appartiene al campo.

Per $G!=0$ si stima l'ingresso come $(y-O)/G$. Una perturbazione di 1 mV corrisponde quindi a 0,1 N se il guadagno vale 10 mV/N. In un tratto curvo occorre usare la pendenza locale e controllare che il ramo da invertire sia univoco. Quando la risposta satura, ingressi diversi producono la stessa uscita limite. Se $S$ si avvicina a zero, anche prima della saturazione, piccoli errori di lettura possono generare grandi errori sulla forza stimata.

=== Quale parte della scala è utilizzabile?

La @fig-span distingue la curva nominale, la curva effettiva e le due rette che delimitano lo scostamento ammissibile. Si fissa un ingresso sull'asse orizzontale e si controlla l'ordinata dell'uscita rispetto ai limiti. Il grafico è schematico. Il 100% in ascissa identifica l'estremo del campo specificato, indipendentemente da quanto oltre il sensore possa sopravvivere.

#ill("span", 33%, [Campo di ingresso e limiti di accuratezza. Fonte 02-01, p. 41.]) <fig-span>

Indichiamo con $[x_a,x_b]$ il campo entro cui si rispetta la specifica di incertezza. Nella terminologia della p. 41 compaiono anche _range_, _capacity_ e _full-scale input_. Per i calcoli lo *span* è la differenza $x_b-x_a$. Per una caratteristica crescente il fondo scala di uscita (_full-scale output_, FSO) è $y_0(x_b)-y_0(x_a)$. Per decrescenza si usa il modulo se interessa l'escursione positiva. L'uscita massima coincide con l'escursione solo se quella minima è nulla.

Il *sovraccarico ammissibile* è il massimo ingresso applicabile senza degradare la prestazione. Dopo la rimozione può servire un tempo di recupero per tornare entro tolleranza. Una saturazione a monte del convertitore può verificarsi ben prima di un danno meccanico. Aumentare il guadagno a fondo scala elettrico fissato riduce infatti l'intervallo di ingressi rappresentabili.

La *gamma dinamica* (_dynamic range_, DR) confronta la massima ampiezza misurabile con la minima rilevabile in modo affidabile. Nell'esempio delle pp. 42–43 $F_min>0$ è stabilita da rumore, risoluzione e soglia di rivelazione. Per una forza e una tensione legate linearmente il guadagno, indicato con $K$ a p. 43, e i due modi di esprimere il rapporto sono
$ G=(Delta V)/(Delta F), quad "DR"=F_max/F_min, quad "DR"_"dB"=20 log_10 ("DR") . $ <dinamica>
Il rapporto è adimensionale. Per ampiezze si usa il fattore 20, coerente con $10 log_10 (r^2)=20 log_10 r$ quando le potenze sono proporzionali ai quadrati delle ampiezze con lo stesso coefficiente.

*Esempio delle slide.* A 0 e 1000 N corrispondono 0 e 10 V. Sottraendo gli estremi si hanno 1000 N di span e 10 V di FSO, perciò $G=10/1000="0,01"$ V/N. La minima forza distinguibile, 0,1 N, produce 1 mV. Dividendo 1000 N per 0,1 N si ottiene $10^4$, ossia $20 dot 4=80$ dB. Il controllo in uscita dà lo stesso rapporto, $(10 " V")/(1 " mV")=10^4$. Se il rumore della catena porta il minimo distinguibile a 2 mV, il rapporto utile scende a 5000, circa 74 dB. La pendenza della retta è rimasta invariata.

=== Quanto altera la misura il circuito di lettura?

La @fig-carico mostra due modelli equivalenti di uscita lineare. La parte grigia rappresenta l'interfaccia. Indichiamo con $Z_s$ l'impedenza di uscita $Z_"out"$ e con $Z_i$ l'impedenza di ingresso $Z_"in"$, in ohm. In regime sinusoidale le impedenze possono essere complesse e dipendere dalla pulsazione.

#ill("carico", 36%, [Generatore di tensione in serie e generatore di corrente in parallelo con l'impedenza interna. Fonte 02-01, p. 44.]) <fig-carico>

*Ricostruzione dai nodi.* Nel modello superiore $V_s$ è la tensione a vuoto, con morsetto superiore positivo. La corrente $I$ attraversa in serie $Z_s$ e $Z_i$. Dalla legge di maglia $V_s=I Z_s+I Z_i$ si ricava $I=V_s/(Z_s+Z_i)$. Moltiplicando per $Z_i$ otteniamo $V_i$. Nel modello inferiore il generatore immette $I_s$ nel nodo comune. La corrente si divide fra i due rami. Scrivendo $I_s=V_i/Z_s+V_i/Z_i$ e dividendo la tensione così ottenuta per $Z_i$ si ricava $I_i$ verso il basso. Per denominatori non nulli,
$ V_i=V_s Z_i/(Z_s+Z_i), quad I_i=I_s Z_s/(Z_s+Z_i) . $ <carico>

Per leggere la tensione quasi a vuoto occorre $abs(Z_s/Z_i) << 1$. Per raccogliere quasi tutta la corrente occorre $abs(Z_i/Z_s) << 1$. Con impedenze uguali si perde metà del segnale rispetto al riferimento di ciascun modello. La verifica va fatta nell'intera banda utile. Una capacità in parallelo all'ingresso può rendere piccolo il modulo di $Z_i$ alle frequenze elevate e introdurre anche uno sfasamento.

*Dimensionamento didattico.* Poniamo $Z_s=R_s=1$ kΩ e carico puramente resistivo. Si richiede una perdita relativa al più dell'1% sulla tensione. Sottraendo il rapporto di @carico da uno otteniamo $R_s/(R_s+R_i)<="0,01"$. Poiché le resistenze sono positive, $"0,99" R_s<="0,01" R_i$ e dunque $R_i>=99$ kΩ. Con 100 kΩ arrivano $100/101$ della tensione a vuoto, circa il 99,01%. Con 1 kΩ arriverebbe il 50%. Un inseguitore ad alta impedenza serve proprio a separare il comportamento della sorgente da quello del carico successivo.


== Come leggere una calibrazione
#fonte("02-01_Force_Sensing_pp001-063.pdf · orig. e loc. 45–56")

Colleghiamo ora il sensore alla sua interfaccia e applichiamo carichi noti. La *calibrazione* mette in relazione i valori di riferimento e le indicazioni ottenute. La regolazione dello zero o del guadagno è un eventuale intervento successivo. Per poter interpretare gli scarti bisogna fissare la velocità della prova, il verso di applicazione del carico, i tempi di attesa e le condizioni ambientali.

La caratterizzazione *statica* usa ingressi variati abbastanza lentamente da rendere trascurabili i transitori. La p. 46 prende come condizioni normali 25 ± 10 °C, umidità relativa al più 90% e pressione atmosferica fra 88 e 100 kPa, senza urti, accelerazioni o vibrazioni esterne. Sono le condizioni di riferimento dell'esempio. Se la pinza opera su un braccio accelerato, occorre una prova aggiuntiva.

=== Perché la retta ideale ha pendenza uno?

Leggiamo la @fig-scale prima in unità fisiche. La pressione $P$ sull'asse superiore varia da 0 a 1000 psi. La tensione continua $V$ sull'asse destro varia da 0 a 5 V. La pendenza è $5/1000="0,005"$ V/psi. A 600 psi ci si aspetta quindi 3 V. Sulla scala inferiore e su quella sinistra lo stesso punto è (60%, 60%).

#ill("scale", 45%, [Un'unica caratteristica con due coppie di scale, fisiche e percentuali. Fonte 02-01, p. 47.]) <fig-scale>

*Derivazione ricostruita.* Prendiamo come origine di ogni asse l'estremo inferiore della rispettiva scala e come unità la sua escursione. Per una retta crescente $y_0=G x + O$, poniamo $y_a=G x_a+O$ e $y_b=G x_b+O$. I valori percentuali di ingresso e di uscita sono
$ X=100 (x-x_a)/(x_b-x_a), quad Y=100 (y-y_a)/(y_b-y_a) . $ <scale>
Sostituendo $y=y_0$ nel numeratore di $Y$ l'offset si cancella e rimane $G(x-x_a)$. Al denominatore rimane $G(x_b-x_a)$. Per $G!=0$ e campo non degenere si trova $Y=X$. Se la legge nominale è curva, la stessa operazione sovrappone gli estremi alle coordinate (0,0) e (100,100), ma lascia in generale una pendenza variabile fra essi.

=== Errore, accuratezza e precisione

La @fig-scarto distingue la diagonale ideale, la retta di riferimento scelta per rappresentare il dispositivo e la risposta reale. Dal punto rosso si può procedere verticalmente verso la diagonale per misurare lo scarto in uscita oppure orizzontalmente per trovare l'ingresso ideale che avrebbe prodotto quell'uscita. I due scarti hanno lo stesso valore assoluto nelle coordinate normalizzate della diagonale. In unità fisiche sono legati dalla sensibilità.

#ill("scarto", 53%, [Scarto dalla diagonale e scarto dalla retta di riferimento, entrambi a ingresso fissato. Fonte 02-01, p. 48.]) <fig-scarto>

A p. 48 l'errore è l'indicazione meno il valore vero. Per applicare la definizione si usa un riferimento noto, tenendo presente la sua incertezza. Nelle coordinate di @scale il confronto con la diagonale è lecito. In volt e psi si deve prima ricondurre tutto alla stessa unità. Con guadagno nominale $G!=0$ si ricava
$ e=Y-X, quad e_y=y-(G x+O), quad e_x=(y-O)/G-x=e_y/G . $ <errore>
Il segno dipende dalla convenzione. Per il sensore di pressione, 3,05 V a 600 psi danno uno scarto di +0,05 V, pari a +1% del FSO. La stima è $"3,05"/"0,005"=610$ psi, con errore di +10 psi. Rispetto alla lettura di riferimento è circa +1,67%. Il denominatore cambia. A pressione di riferimento nulla quest'ultima percentuale sarebbe indefinita.

L'*accuratezza* esprime vicinanza al riferimento. La *precisione* riguarda l'accordo fra risultati ripetuti in condizioni specificate. Se a 600 psi si ottengono ripetutamente indicazioni vicine a 610 psi con pochissima dispersione, la misura è precisa ma conserva uno scostamento sistematico. Una media su molte ripetizioni riduce l'effetto di rumore indipendente a media nulla. Lascia invariato un errore costante.

La p. 49 usa una banda indicata con ± una percentuale del FSO per descrivere la massima deviazione dalla retta di riferimento. Per esempio ±1% su 5 V corrisponde a ±0,05 V lungo tutto il campo. Questa specifica non assegna da sola una distribuzione di probabilità o un livello di confidenza. Il massimo osservato durante una singola prova dipende anche dagli ingressi esplorati.

=== Come separare gli effetti di zero, guadagno e forma

Scriviamo la risposta effettiva come $y=(G+delta G)x+O+delta O+r(x)$, dove $r$ raccoglie lo scostamento residuo dalla retta adottata. Sottraendo $G x+O$ si ottiene $e_y=delta O+x delta G+r(x)$. Se $r$ è trascurabile, una misura a zero isola $delta O$. La differenza fra due letture elimina il termine costante. Posti $x_1!=x_2$,
$ hat(G)=(y_2-y_1)/(x_2-x_1), quad hat(O)=y_1-hat(G)x_1, quad hat(x)=(y-hat(O))/hat(G) . $ <taratura>
Questa ricostruzione richiede $hat(G)!=0$ per l'inversione. Due punti fissano esattamente la retta. Solo altri punti consentono di valutarne l'adeguatezza. Se le due uscite presentano errori $eta_1,eta_2$, a ingressi esatti l'errore di pendenza è $(eta_2-eta_1)/(x_2-x_1)$. Estremi troppo vicini amplificano gli errori. Con molti punti la scelta della retta diventa parte del problema di stima del @cap-C.

Per una calibrazione completa la p. 49 richiede almeno due cicli. In ciascuno si attraversa tutto il campo in salita e in discesa. Nella @fig-cicli entrambe le ascisse rappresentano la percentuale del campo di ingresso e le ordinate la percentuale del FSO. In alto le frecce seguono i due versi. In basso le diverse tracce consentono di confrontare lo stesso ramo su cicli successivi.

#ill("cicli", 47%, [Confronti verticali a ingresso fissato per isteresi e ripetibilità. Fonte 02-01, p. 50.]) <fig-cicli>

Sia $y_(k,s) (x)$ l'uscita del ciclo $k$ nel verso $s$, con $u$ per la salita e $d$ per la discesa. Per l'*isteresi* (_hysteresis_) confrontiamo nello stesso ciclo i due valori allo stesso ingresso. Per la *ripetibilità* (_repeatability_) teniamo fermo anche il verso e confrontiamo cicli diversi. Dalle distanze verticali in figura, con FSO positivo, si ricavano gli indici percentuali
$ H_k=100 (max_x abs(y_(k,u) (x)-y_(k,d) (x)))/"FSO", quad
 R_s=100 (max_(x,k,l) abs(y_(k,s) (x)-y_(l,s) (x)))/"FSO" . $ <ist>
Il secondo indice è uno scarto, quindi un valore minore corrisponde a una ripetibilità migliore. Su una griglia discreta il massimo riguarda soltanto le ascisse comuni. Un ritardo di risposta, richiamato dalla p. 50, può produrre un ciclo apparente. Per capire se lo scarto dipenda dalla velocità si ripete la prova più lentamente e con soste. La persistenza dello scarto richiede di esaminare anche storia del materiale e deriva dello zero.

*Esempio didattico di due cicli.* Usiamo il sensore 0–1000 N con FSO di 10 V. La @tab-cicli riporta letture costruite per distinguere i due indici. Le righe sono ordinate per ingresso per facilitare il confronto. In prova si percorrerebbe la colonna di discesa dal basso verso l'alto.

#figure(table(columns:(1.2fr,1fr,1fr,1fr,1fr),
  table.header([Forza (N)],[Salita 1 (V)],[Discesa 1 (V)],[Salita 2 (V)],[Discesa 2 (V)]),
  [0],[0,00],[0,00],[0,00],[0,00],
  [250],[2,48],[2,54],[2,49],[2,55],
  [500],[4,96],[5,08],[4,98],[5,09],
  [750],[7,49],[7,54],[7,50],[7,55],
  [1000],[10,00],[10,00],[10,00],[10,00]),
  caption: [Dati sintetici per il calcolo di isteresi e ripetibilità.]) <tab-cicli>

Nel primo ciclo gli scarti assoluti sono 0, 0,06, 0,12, 0,05 e 0 V. Si trova $H_1=100 dot "0,12"/10="1,2"$% del FSO. Nel secondo il massimo vale 0,11 V, quindi $H_2="1,1"$%. Fra le due salite il massimo è $"4,98"-"4,96"="0,02"$ V, ossia 0,2%. Fra le discese il massimo è 0,01 V, ossia 0,1%. Il sensore riproduce bene ciascun ramo, pur dando letture diverse secondo la storia del carico. Sul ramo di salita del primo ciclo a 500 N l'errore nominale è $"4,96"-5=-"0,04"$ V, cioè −4 N. Lo scarto fra rami equivale invece a 12 N. Confondere questi due valori porterebbe a correggere anche una parte della storia del carico come se fosse un errore fisso.

=== Quale retta usare e quanto piccolo può essere il passo?

Nella parte superiore della @fig-gradini si sceglie una retta intermedia fra due parallele che racchiudono il ciclo. La massima distanza verticale rispetto alla retta centrale è metà della distanza verticale fra i limiti. Questa è la costruzione della linearità indipendente. La linearità terminale fissa invece la retta per gli estremi. I minimi quadrati minimizzano la somma dei quadrati degli scarti, attribuendo peso a tutti i punti. Non garantiscono lo scarto massimo più piccolo.

#ill("gradini", 44%, [Linearità indipendente e caratteristica a gradini. Gli assi sono in percentuale del campo e del FSO. Fonte 02-01, p. 51.]) <fig-gradini>

La linearità valutata sull'intero ciclo comprende l'isteresi. Nel primo ciclo della @tab-cicli la retta terminale assegna 5 V a 500 N. Dei due scarti, −0,04 e +0,08 V, il massimo in modulo è 0,08 V, ossia 0,8% del FSO. Nessun altro punto campionato lo supera. Usare la media fra i rami ridurrebbe artificialmente questo indice. Se la caratteristica teorica è curva, la *conformità* valuta lo scostamento rispetto a quella curva.

Nel pannello inferiore della @fig-gradini un salto verticale è la *risoluzione* di uscita. La distanza orizzontale fra soglie successive rappresenta il passo d'ingresso. Un cambiamento d'ingresso più piccolo può bastare se si parte a ridosso di una soglia. Con passo di tensione $q_y$ e pendenza costante $G$ della caratteristica sottostante, il passo equivalente d'ingresso è $q_x=q_y/abs(G)$. Questo ragionamento si applica al quantizzatore del @cap-B. Rumore e instabilità possono rendere il minimo cambiamento affidabile maggiore di un passo.

#pagebreak(weak:true)
=== Quando la misura arriva in ritardo

La caratterizzazione *dinamica* considera ingressi che cambiano rapidamente. Il tempo di riscaldamento (_warm-up time_) decorre dall'applicazione dell'eccitazione di alimentazione fino al rispetto dell'accuratezza specificata. Il tempo di risposta a un gradino di carico si misura invece su un sensore già operativo. Si specifica la frazione raggiunta, per esempio 95% o 98% della variazione finale. Il tempo di salita è la differenza tra due istanti di attraversamento, tipicamente 10–90% oppure 5–90%.

*Approfondimento matematico.* La p. 54 associa la costante di tempo al 63%. Per capire da dove venga il numero ipotizziamo un sensore lineare del primo ordine e indichiamo con $u$ e $z$ le variazioni di ingresso e uscita rispetto all'equilibrio iniziale. Con costante $tau>0$ in secondi, guadagno statico $G>0$ e gradino $u=U>0$,
$ tau dot(z)+z=G u, quad z(0)=0, quad z(t)=G U(1-e^(-t/tau)) . $ <gradino>
Infatti lo scarto dal valore finale $a=G U-z$ soddisfa $dot(a)=-a/tau$. Separando le variabili e integrando fra 0 e $t$ si trova $ln(a(t)/a(0))=-t/tau$. Con $a(0)=G U$ si ottiene @gradino. Dopo una costante di tempo la frazione raggiunta è $1-e^(-1) approx "0,632"$. Per una frazione $0<q<1$ si impone $e^(-t_q/tau)=1-q$ e quindi
$ t_q=-tau ln(1-q), quad t_(90)-t_(10)=tau ln 9, quad t_(90)-t_5=tau ln 9.5 . $ <tempi>
Gli indici interi indicano percentuali. Si ottengono circa $3 tau$ al 95% e $"3,91" tau$ al 98%. Con $tau=10$ ms, esempio costruito, il tempo di salita 10–90% vale 21,97 ms e il tempo al 98% vale 39,12 ms. Un sistema oscillante può attraversare per la prima volta il 98% e poi allontanarsene. In quel caso si deve specificare anche quando entra stabilmente nella fascia di tolleranza.

A condizioni iniziali nulle, trasformando @gradino si trova $(1+s tau) Z(s)=G U(s)$, dove $U(s)$ ora indica la trasformata dell'ingresso. Per la sinusoide a pulsazione $omega=2 pi f$ si pone $s=j omega$. Il modulo del denominatore si ottiene dai cateti $1$ e $omega tau$, la sua fase dall'arcotangente del loro rapporto. L'inversione cambia il segno della fase.
$ H(j omega)=G/(1+j omega tau), quad abs(H)=G/sqrt(1+(omega tau)^2), quad arg H=-arctan(omega tau) . $ <banda>
Nel limite di frequenza nulla si ritrova il guadagno statico. Per $omega tau=1$ il modulo scende a $G/sqrt(2)$ e la fase a −45°. Per $tau=10$ ms si ottiene $f=1/(2 pi tau) approx "15,9"$ Hz. La banda ammessa entro una percentuale di errore più stretta può essere molto inferiore. In retroazione il ritardo di fase si somma a quello degli altri componenti. Una correzione basata su una forza ormai superata può favorire oscillazioni, problema centrale nel @cap-G.

=== Ambiente e durata di servizio

Le specifiche *ambientali* distinguono la prestazione durante l'esposizione in esercizio da quella dopo l'esposizione a condizioni di trasporto o immagazzinamento. Un protocollo possibile misura zero e pendenza a temperatura normale, ripete durante l'esposizione e infine al ritorno nelle condizioni iniziali. La seconda misura rivela la sensibilità ambientale, la terza un eventuale cambiamento residuo. Si applica lo stesso principio a umidità, pressione, vibrazioni, accelerazioni e urti, precisando il limite tollerato.

L'*affidabilità* è la probabilità di svolgere la funzione richiesta nelle condizioni previste per un tempo o un numero di cicli assegnato. La p. 56 distingue la durata minima di servizio senza variazioni significative e il numero minimo di escursioni sull'intero campo. Una scheda che dichiari soltanto il numero di cicli non determina la probabilità di guasto per ogni istante. Occorrono il criterio di guasto e dati statistici, che la fonte indica come raramente disponibili. Per una pinza che lavora a turni contano sia l'invecchiamento durante le soste sia la fatica per ripetizione del gesto.


#pagebreak(weak:true)
== Due classificazioni indipendenti
#fonte("02-01_Force_Sensing_pp001-063.pdf · orig. e loc. 57–63 · classificazione di Dahiya et al.")

Una prima domanda riguarda lo scopo del movimento. Nella *percezione per l'azione* (_perception for action_) il robot usa la stima del punto di contatto, della forza o dello slittamento per decidere come manipolare. Nell'*azione per la percezione* (_action for perception_) sceglie una traiettoria o una storia di carico per riconoscere un oggetto, esplorarne la superficie o stimarne durezza, morbidezza, rigidezza o risposta termica.

Una seconda domanda riguarda il modo in cui l'interazione diventa osservabile. Il rilevamento *intrinseco* sfrutta misure interne, come angoli articolari o forze e momenti trasmessi alla struttura. Per risalire al contatto occorre un modello. Il rilevamento *estrinseco* campiona grandezze presso la superficie, per esempio pressione, forza locale, sforzo o temperatura. Una telecamera all'interno di un dito che osserva le deformazioni distribuite della sua superficie appartiene a questa seconda famiglia. La posizione fisica del chip da sola può trarre in inganno.

La @tab-compiti incrocia le due domande. Il sensore può rimanere lo stesso mentre l'obiettivo cambia durante la presa.

#figure(table(columns:(1fr,1.5fr,1.5fr),
  table.header([Compito],[Indizio intrinseco],[Indizio estrinseco]),
  [Trattenere il frutto],[Risultante al polso per controllare il carico globale.],[Moto locale della pelle per riconoscere l'inizio dello scorrimento.],
  [Esplorare il frutto],[Forza durante un affondamento imposto per confrontare due risposte.],[Estensione dell'area di contatto al crescere della forza.]),
  caption: [Scelte di misura costruite a partire dalle due classificazioni di 02-01, pp. 57–63.]) <tab-compiti>

=== Una risultante che nasconde la presa

Seguiamo il carico nella @fig-guscio. Il guscio esterno è collegato al membro precedente attraverso un sensore a sei assi. Nell'ipotesi statica, sottratti peso e altre azioni note, la forza applicata al guscio e il suo momento devono essere equilibrati dal collegamento. Se il guscio toccasse direttamente il telaio, parte dell'azione aggirerebbe la cella di carico e il modello di misura perderebbe validità.

#ill("guscio", 45%, [Percorso del carico dal guscio al sensore di forza e momento. Fonte 02-01, p. 61, Bicchi, Salisbury e Brock, 1993.]) <fig-guscio>

Consideriamo invece una misura comune a monte di due dita. Applichiamo all'oggetto le forze $f$ e $-f$ in due punti di posizione $r_1$ e $r_2$ rispetto allo stesso polo. La somma delle forze è nulla. Per bilinearità del prodotto vettoriale la somma dei momenti vale
$ m=r_1 times f+r_2 times (-f)=(r_1-r_2) times f . $ <serraggio>
Se la congiungente è parallela alla forza, anche $m$ è nullo per qualunque intensità del serraggio. Spostare il polo aggiunge lo stesso vettore ai due bracci e lascia invariata la differenza. È possibile schiacciare il frutto senza cambiare la lettura globale dovuta al suo peso. Se le rette d'azione sono parallele e distinte, resta invece una coppia. La collinearità è l'ipotesi decisiva. Nel @cap-D ritroveremo il primo caso nello spazio nullo della matrice di presa.

=== Due usi del polpastrello ottico

La p. 58 associa alla Shadow Dextrous Hand un esperimento di controllo del tocco leggero (Lepora et al., 2021). Tre prismi a sezione quadrata da 20, 30 e 40 mm e un oggetto irregolare morbido presentano geometrie diverse. Il controllore regola una misura di deformazione basata sulla similarità strutturale dell'immagine rispetto all'assenza di contatto (SSIM, @ssim), con riferimento $r="0,7"$. È un set point sul segnale ottico. Il fotogramma non specifica una conversione in newton né permette di scegliere tra l'indice grezzo e una trasformazione dell'indice. A parità di riferimento, rigidezze e geometrie diverse possono richiedere forze diverse.

Nella @fig-sonda cambia il problema. Si porta il dito a contatto con un campione per osservarne la risposta. A sinistra si vede la configurazione esterna, a destra il motivo di punti disponibile per la misura.

#ill("sonda", 61%, [Polpastrello e marcatori interni durante l'esplorazione. Fonte 02-01, p. 59, Pagnanelli et al., 2023.]) <fig-sonda>

Un solo fotogramma dà posizioni. Con un riferimento a riposo e una sequenza temporale si possono stimare spostamenti. Per confrontare la crescita della regione di contatto per unità di forza bisogna sincronizzare il campo di moto e il carico. Il passaggio è sviluppato in @div e @casr. La distinzione fra regolare una deformazione e usarla per discriminare un materiale riguarda il compito, anche se in entrambe le prove si osserva una pelle.

=== Che cosa si può trasferire dalla mano biologica

La @fig-campi affianca il campo esplorato con una sonda e la densità di afferenze. Leggiamo le righe dall'alto in basso. È importante conservare lo stimolo usato per tracciare il campo perché un tocco puntiforme e una vibrazione che si propaga nei tessuti interrogano strutture diverse.

#figure(grid(columns:(.32fr,.68fr),gutter:12pt,
  image("../figure/campi.png",width:100%),
  align(horizon)[
    *FA I, Meissner.* Un tocco puntiforme debole individua zone piccole. La risposta dinamica intorno a 5–50 Hz evidenzia discontinuità come bordi e rilievi tipo Braille. La forza statica non mantiene la risposta.

    *SA I, Merkel.* Con la stessa sonda si riconoscono dettagli locali. La forza statica e deformazioni lente, sotto circa 5 Hz nel riquadro, mantengono informazione sul profilo.

    *FA II, Pacini.* Un picchiettamento leggero interessa regioni più ampie. I transitori e le vibrazioni di circa 40–400 Hz possono propagarsi anche da un oggetto impugnato. Una forza costante non dà lo stesso indizio.

    *SA II, terminazioni tipo Ruffini.* Tocco e stiramento evidenziano la direzione della tensione nelle fibre di collagene dermiche e sottocutanee. Sono possibili attività senza stimolo esterno e risposta a stiramento applicato a distanza. La sensibilità dinamica è bassa.
  ]),
  kind:image,
  caption:[Campi a sinistra e densità di afferenze per cm² a destra in ciascuna coppia. Fonte 02-01, p. 62, Vallbo e Johansson, 1984. Testo rielaborato dalla stessa figura.]) <fig-campi>

Gli intervalli della figura caratterizzano stimoli ai quali le unità sono sensibili. La @tab-rec riporta intervalli più estesi e, per Meissner, anche un limite inferiore diverso. Le due fonti non precisano una stessa soglia di risposta, ampiezza dello stimolo e procedura di misura. Perciò è utile confrontare il comportamento relativo delle classi e mantenere separati i numeri.

Un progettista può prevedere molti punti di misura dove servono dettagli spaziali e pochi canali veloci dove le vibrazioni si propagano. Un canale rapido può avvertire di un urto lontano ma non localizzarlo da solo. Un'immagine ad alta risoluzione può perdere l'istante di inizio dello scorrimento se acquisita troppo lentamente. È un'analogia funzionale con i recettori. Per scegliere passo e banda occorre misurare la propagazione nella pelle artificiale e definire l'errore tollerabile sul compito.

== Preparazione all'esame orale
#fonte("Domande proposte per lo studio del capitolo. I casi numerici aggiuntivi sono costruiti a scopo didattico.")

=== Dalla definizione al confronto

*Che cosa rende attivo il tatto?* Inizierei mostrando una superficie periodica. A contatto fermo si può studiare il profilo di pressione, ma per osservare la periodicità come vibrazione bisogna attraversare le creste. Disegnerei la normale nel piano e proietterei la velocità come in @creste. Un cambiamento del segnale può dipendere dalla traiettoria oltre che dall'oggetto. Per verificare l'ipotesi ripeterei la prova controllando il carico e variando una sola componente della velocità.

*Perché la visione ammette una descrizione a sette variabili mentre il tatto può richiedere una descrizione infinita?* Per la funzione plenottica conto posizione, direzione, lunghezza d'onda e tempo. Per il contatto deformabile devo specificare anche la configurazione dei corpi. Disegnerei i profili iniziali e deformati della @fig-profili, poi due distribuzioni di pressione con uguale integrale. Il primo disegno spiega la complessità dello stimolo, il secondo il prezzo della riduzione a una risultante. Anche una funzione di sette variabili richiede in generale infiniti valori per essere descritta esattamente.

*Come distinguerei un campo piccolo da una risposta rapida?* Muoverei una sonda su una griglia e, in ogni posizione, imporrei un carico con salita, mantenimento e rilascio. La mappa dei siti attivi riguarda lo spazio, la persistenza della risposta a sonda ferma riguarda il tempo. Disegnerei Merkel e Meissner vicino all'interfaccia cutanea. I loro campi relativamente piccoli non implicano lo stesso adattamento. Perché la postura può alterare la misura? Lo stiramento della pelle cambia anche senza uno spostamento dell'oggetto rispetto al mondo.

=== Derivazioni da ricostruire alla lavagna

*Come controllare una specifica di 80 dB?* Scriverei per prima cosa i due estremi del campo e la soglia affidabile. Lo zero della scala non può essere usato come denominatore. Con 1000 N massimi il rapporto $10^(80/20)=10^4$ richiede di distinguere 0,1 N. Con 10 V di FSO occorre distinguere 1 mV. Disegnerei poi i due circuiti della @fig-carico per mostrare in quale caso un ingresso ad alta impedenza conserva il segnale. Dimezzare la soglia migliora la gamma di $20 log_10 2 approx "6,02"$ dB soltanto se il resto della catena conserva quel miglioramento.

*Da dove viene il 63%?* Imposterei il bilancio differenziale di @gradino, passerei allo scarto dal valore finale e integrerei. Mostrerei poi come il medesimo parametro compare nel denominatore di @banda. Se nella prova il segnale oscilla, la frazione attraversata una volta non basta a riconoscere una dinamica del primo ordine. Verificherei anche fase, sovraelongazione e permanenza nella fascia richiesta.

=== Scelte di progetto e domande successive

*Un sensore ripetibile è sufficiente per controllare la presa?* Nella @tab-cicli il ramo crescente si ripete entro lo 0,2% del fondo scala, ma a metà scala il cambio di verso nel primo ciclo cambia l'indicazione di 12 N equivalenti. Se il controllore alterna apertura e chiusura, una sola retta di taratura può generare errori diversi nei due versi. Ripeterei le prove a più velocità per distinguere il contributo del ritardo. Chiederei poi se la misura scelta osserva davvero il serraggio.

*Come dimostrare che una cella a sei assi può perdere un'informazione essenziale?* Disegnerei due dita con azioni opposte e userei @serraggio. Allontanare le rette d'azione lasciandole parallele rende osservabile una coppia. Aumentare il serraggio lungo la stessa retta lascia invece nulla la variazione della risultante complessiva. In questo caso si può strumentare separatamente un dito oppure misurare la pressione distribuita. Per progettare la prima soluzione occorre ora ricavare come la piccola deformazione di un elemento elastico generi una tensione leggibile.

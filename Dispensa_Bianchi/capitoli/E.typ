#import "../stile.typ": *
#pagebreak(weak: true)
= Leggere il moto della pelle <cap-E>

La misura intrinseca del @cap-D riassume tutto il contatto in un torsore e in un centroide. Due oggetti diversi possono produrre la stessa risultante e deformare la pelle in modo del tutto differente. Per distinguere forma, scorrimento e cedevolezza bisogna osservare la zona di contatto, cioè passare al rilevamento estrinseco. Questo capitolo segue un percorso in quattro tappe: i sensori che trasformano la meccanica del contatto in immagini, la stima del movimento in quelle immagini, l'uso del movimento per discriminare cedevolezza e direzione, infine l'uso dei segnali tattili per reagire e controllare.

== Quali sensori osservano il contatto dall’esterno? <sec-estrinseci>
#fonte("04-01_Extrinsic_Tactile_Sensors_pp001-079.pdf · orig. e loc. 1–8.")

La p. 2 colloca il rilevamento estrinseco nella classificazione di Dahiya e altri: rispetto alla posizione del trasduttore si distinguono sensori intrinseci ed estrinseci, rispetto allo scopo si distinguono percezione per l'azione (controllo della presa, stima del contatto, rilevazione dello scorrimento) e azione per la percezione (esplorazione, riconoscimento, proprietà superficiali, durezza, temperatura). Le pp. 3–5 riprendono dal _Springer Handbook of Robotics_ un quadro delle tecnologie, riassunto nella tabella seguente.

#figure(table(columns:(1.5fr,1.7fr,1.8fr),
table.header([Tecnologia],[Vantaggi indicati],[Limiti indicati]),
[Matrice piezoresistiva in elastomero],[Elettronica e progetto semplici, producibile in serie],[Sensibile alla temperatura, fragile, deriva e isteresi],
[Matrice capacitiva],[Buona sensibilità, isteresi moderata],[Circuiteria complessa],
[MEMS piezoresistivi],[Adatti alla produzione in serie],[Fragili],
[Ottico con marcatori e modello],[Nessun collegamento elettrico nella pelle],[Richiede calcolo per ottenere le forze],
[Membrana ottica riempita di fluido],[Cedevole, senza collegamenti da danneggiare],[Calcolo complesso, difficile da personalizzare],
[Magnetico a effetto Hall],[Misura la deformazione],[Calcolo complesso],
[Tomografia resistiva],[Costruzione robusta],[Problema inverso mal posto],
[Estensimetri di curvatura],[Misura diretta della curvatura],[Collegamenti fragili, isteresi],
[Piezoelettrico (PVDF)],[Banda elevata],[Giunzioni fragili],
[Accelerometro sulla pelle],[Semplice],[Nessuna localizzazione, risonanze strutturali]),
caption:[Sintesi delle modalità di trasduzione. Fonte 04-01, pp. 3–5.]) <tab-tecnologie>

Le ultime due righe appartengono al rilevamento _dinamico_. Un film piezoelettrico genera carica al variare della sollecitazione e un accelerometro risponde alle vibrazioni: entrambi vedono bene gli eventi, come l'inizio di un contatto o di uno scorrimento, e male lo stato statico.

I sensori ottici morbidi convertono la meccanica del contatto in immagini di una telecamera interna. La slide ne mostra due famiglie: quella GelSight/DIGIT, che legge l'ombreggiatura di una superficie riflettente, e quella TacTip, che segue perni interni a una pelle cedevole. La versione DigiTac monta la pelle di tipo TacTip sulla base DIGIT (p. 7). Il vantaggio comune è una risoluzione spaziale molto alta con un solo collegamento elettrico, quello della telecamera. Il prezzo è il volume necessario al cammino ottico, la banda limitata dalla frequenza dei fotogrammi e il calcolo.

== Come si ricostruisce una superficie dalle ombre? <sec-fotometrico>
#fonte("04-01 · orig. e loc. 9–14. Yuan, Dong e Adelson, Sensors, 2017. Il modello fotometrico è un approfondimento aggiunto.")

GelSight e DIGIT usano un elastomero con un rivestimento riflettente, illuminato dall'interno da LED di colori diversi provenienti da direzioni diverse. La @fig-fotometrico mostra la disposizione: oggetto, elastomero, lastra di supporto, LED e telecamera.

#ill("e-fotometrico", 92%, [Schema di illuminazione e base di un sensore della famiglia GelSight. Fonte 04-01, p. 12.]) <fig-fotometrico>

Poiché il rivestimento ha riflettanza uniforme, la luminosità di un pixel non dipende più dal colore dell'oggetto ma dall'orientamento locale della membrana. Combinando le ombreggiature di almeno tre direzioni si stima la normale in ogni pixel e integrando le normali si ricostruisce la forma. Le slide si fermano a questa frase. Il modello minimo che la giustifica è quello lambertiano. Con $bold(n)$ normale unitaria, $rho$ albedo e $bold(l)_k$ direzione unitaria della $k$-esima sorgente lontana,
$ I_k=rho thin bold(l)_k^T bold(n), quad bold(I)=L bold(g), quad bold(g)=rho bold(n) . $ <lambert>
Le righe di $L$ sono le direzioni delle luci. Con tre direzioni non complanari $L$ è invertibile e $bold(g)=L^(-1) bold(I)$, quindi $rho=norm(bold(g))$ e $bold(n)=bold(g)\/rho$. Due direzioni non bastano: resta un grado di libertà, perché le incognite indipendenti sono tre. Con più di tre luci si usano i minimi quadrati di @ls. Le ipotesi sono riflessione diffusa, assenza di ombre portate e di riflessioni multiple, sorgenti uniformi. Nei dispositivi reali la relazione fra colore e gradiente si ottiene spesso per taratura, premendo una sfera di raggio noto.

Se la superficie è $z(x,y)$, la normale è proporzionale a $(-z_x,-z_y,1)^T$, quindi le pendenze sono $p=-n_x\/n_z$ e $q=-n_y\/n_z$. Il campo misurato, rumoroso, in generale non è il gradiente di alcuna funzione. Si cerca allora la $z$ più vicina,
$ min_z integral.double [(z_x-p)^2+(z_y-q)^2] dif x dif y quad => quad nabla^2 z=p_x+q_y . $ <poisson-z>
L'equazione di Poisson si ottiene con la condizione di Eulero–Lagrange che useremo fra poco per il flusso ottico. Serve fissare una quota di riferimento, perché il gradiente non determina la costante additiva.

*Esempio costruito.* Siano $bold(l)_1=(0,0,1)^T$, $bold(l)_2=("0,8",0,"0,6")^T$, $bold(l)_3=(0,"0,8","0,6")^T$ e le intensità normalizzate $bold(I)=("0,80","0,96","0,48")^T$. La prima dà $g_z="0,8"$. La seconda $g_x=("0,96"-"0,6" dot "0,8")\/"0,8"="0,6"$. La terza $g_y=0$. Allora $rho=1$, $bold(n)=("0,6",0,"0,8")^T$ e $p="-0,75"$: la membrana scende di 0,75 unità per unità di avanzamento lungo $x$. La normale ha norma uno e le tre intensità sono riprodotte, il che controlla il conto.

#ill("e-oreo", 90%, [Contatto con un biscotto, immagine interna e superficie ricostruita. Fonte 04-01, p. 13.]) <fig-oreo>

La @fig-oreo mostra il risultato, una _mappa di altezza_: per ogni pixel lo spostamento della membrana lungo $z$. La geometria fine è riprodotta con grande dettaglio. La mappa però non dice nulla sugli spostamenti tangenziali. Per questo si stampano marcatori sulla membrana e se ne segue il moto in $x$ e $y$.

#ill("e-marker", 100%, [Campi di spostamento dei marcatori per forza normale, forza di taglio, coppia nel piano e coppia di inclinazione. Le barre rosse indicano la scala, 0,5 o 0,1 mm. Fonte 04-01, p. 14.]) <fig-marker>

Nella @fig-marker ogni freccia è lo spostamento di un marcatore. La forza normale produce un campo radiale, la forza di taglio frecce circa parallele, la coppia attorno alla normale un campo rotante, la coppia di inclinazione uno spostamento asimmetrico fra i due lati. Si osservi che anche un carico puramente normale muove i marcatori in direzione tangenziale, perché l'elastomero si espande lateralmente. Altezza e moto dei marcatori sono informazioni complementari, da cui si stimano geometria tridimensionale, forze, coppie e scorrimento. Il passaggio a forze in newton richiede una taratura o un modello elastico.

== Che cosa rende biomimetico il TacTip? <sec-tactip>
#fonte("04-01 · orig. e loc. 15–21. Ward-Cherrier e altri, 2018; Lepora, 2021; James, Pestell e Lepora, RA-L, 2018.")

Un sensore è detto biomimetico quando combina l'acquisizione ottica con principi presi dalla percezione cutanea umana. Nel TacTip (@fig-tactip) lo strato esterno gommoso imita l'epidermide, il gel soffice interno il derma e una matrice di perni e creste imita le papille dermiche. La telecamera vede le estremità dei perni, illuminate da un anello di LED.

#ill("e-tactip", 100%, [Struttura del TacTip, confronto con la pelle glabra e integrazione in una mano. Fonte 04-01, p. 17.]) <fig-tactip>

I perni funzionano da leve: quando la superficie si inflette, il perno ruota e la sua estremità si sposta lateralmente di un tratto maggiore di quello del punto di attacco. Il movimento amplifica l'indentazione in uno spostamento leggibile nel piano immagine. Le slide propongono poi due analogie con i meccanocettori del @cap-B.

#table(columns:(1.2fr,1.5fr,1.5fr),
table.header([],[Dischi di Merkel],[Corpuscoli di Meissner]),
[Grandezza del sensore associata],[Spostamento dei marcatori],[Velocità dei marcatori],
[Adattamento],[Lento, risposta sostenuta],[Rapido, risponde alle variazioni],
[Sensazioni indicate],[Tocco leggero, pressione, forma, cedevolezza],[Contatto e scorrimento incipienti, vibrazioni lente],
[Campo recettivo indicato],[circa 0,5 mm],[3–4 mm],
[Banda indicata],[0 – oltre 100 Hz],[10 – oltre 300 Hz])

#ill("e-merkel", 95%, [Spostamenti dei perni colorati secondo il taglio lungo $x$ e $y$, campi a curve di livello e leva dei perni su un bordo. Fonte 04-01, p. 18.]) <fig-merkel>

Nella @fig-merkel rosso e blu indicano spostamenti di segno opposto. Attorno a un'indentazione il taglio lungo $x$ cambia segno attraversando il centro da sinistra a destra, quello lungo $y$ dall'alto al basso: è l'impronta di un campo radiale.

#ill("e-slip", 95%, [Rilevazione dell'inizio dello scorrimento: prova sperimentale, campi prima e all'inizio dello scorrimento, spostamenti (px) e velocità (px per fotogramma) dei perni contro il numero di fotogramma. Fonte 04-01, p. 19.]) <fig-slip>

Nel grafico in alto della @fig-slip ogni curva è un perno: gli spostamenti crescono lentamente mentre la membrana si carica, poi saltano insieme attorno al fotogramma 1250. In basso la velocità resta rumorosa attorno a zero e presenta un picco netto nello stesso istante. La derivata temporale è quindi un rivelatore di transizioni, mentre lo spostamento descrive lo stato. Il confronto vale per la prova mostrata: una soglia sulla velocità va scelta in base a rumore e frequenza di acquisizione. Le pp. 20–21 citano infine applicazioni alla discriminazione di cedevolezza basata su modelli e flusso ottico e al controllo dello scorrimento robotico con modelli computazionali del tatto umano (Pagnanelli, Bianchi e altri).

== Che cos’è il flusso ottico? <sec-flusso>
#fonte("04-01 · orig. e loc. 22–32. Rassegna di Chao e altri, 2014.")

Il _campo di moto_ è la proiezione sull'immagine delle velocità dei punti fisici. Il _flusso ottico_ è la velocità apparente dei motivi di luminosità, calcolata dalle variazioni di intensità. È un campo bidimensionale $bold(w)=(u,v)^T$ in pixel al secondo, o in pixel per fotogramma se si pone $Delta t=1$. I due campi possono differire. Una sfera uniforme che ruota ha campo di moto non nullo e flusso nullo, una luce che si sposta su un oggetto fermo produce flusso senza moto. Sia il moto dell'oggetto sia quello della camera generano flusso, e la sola velocità in immagine non determina la velocità tridimensionale della scena.

Le slide distinguono tre famiglie di metodi.

- *Corrispondenza di caratteristiche* (_feature matching_). Si rilevano in un fotogramma strutture distintive, come angoli o macchie, per esempio con SIFT (_Scale Invariant Feature Transform_), e si cercano le corrispondenti nel successivo. Segue spostamenti grandi, ma produce un campo sparso e costa.
- *Corrispondenza di blocchi* (_block matching_). Si divide l'immagine in regioni e per ciascuna si cerca quella più simile nel fotogramma seguente. Non richiede moto piccolo, ma il costo cresce con l'area di ricerca e i motivi ripetuti o poveri di tessitura rendono la scelta ambigua. La p. 28 ne ricorda l'uso con misure inerziali su piccoli velivoli.
- *Metodi differenziali*. Usano le derivate spaziali e temporali dell'intensità, senza ricerca di corrispondenze. Sono compatti e subpixel per piccoli spostamenti, ma richiedono moto piccolo, luminosità costante e derivate affidabili.

Nessuna famiglia è superiore in assoluto. I metodi differenziali sono attraenti quando il moto fra fotogrammi è piccolo e i gradienti si stimano bene, condizioni frequenti in un sensore tattile ripreso ad alta frequenza.

== Come nasce il vincolo di luminosità costante? <sec-vincolo>
#fonte("04-01 · orig. e loc. 33–37.")

La p. 33 restringe il dominio: superficie piana, illuminazione incidente uniforme, luminosità proporzionale alla riflettanza, riflettanza che varia con regolarità. Allora $E(x,y,t)$, l'intensità nel pixel $(x,y)$ all'istante $t$, è differenziabile. L'ipotesi centrale riguarda un *punto seguito lungo la sua traiettoria*, non un pixel fisso,
$ E(x+delta x,y+delta y,t+delta t)=E(x,y,t), quad (d E)/(d t)=0 . $ <costanza>
Per spostamenti piccoli sviluppiamo il primo membro al primo ordine,
$ E(x,y,t)+E_x delta x+E_y delta y+E_t delta t+epsilon=E(x,y,t), $
dove $epsilon$ raccoglie i termini di ordine superiore. Semplificando, dividendo per $delta t$ e passando al limite $delta t->0$, con $u=d x\/d t$ e $v=d y\/d t$, si ha
$ E_x u+E_y v+E_t=0, quad "cioè" quad nabla E^T bold(w)+E_t=0 . $ <flusso>
$E_x,E_y$ hanno unità di intensità per pixel, $E_t$ di intensità per unità di tempo. È la derivata totale della luminosità: la parte $E_t$ è ciò che si osserva restando fermi su un pixel, la parte $nabla E^T bold(w)$ è il cambiamento dovuto allo scorrere del motivo. L'errore di linearizzazione non è nullo, e lo quantifichiamo nel @sec-limiti-of.

== Che cos’è il problema dell’apertura? <sec-apertura>
#fonte("04-01 · orig. e loc. 37–43.")

L'equazione @flusso è una sola per due incognite. Nel piano $(u,v)$ definisce una retta, ortogonale al gradiente, a distanza $abs(E_t)\/norm(nabla E)$ dall'origine (@fig-vincolo).

#ill("e-vincolo", 34%, [Retta di vincolo nel piano delle velocità. Ogni suo punto spiega la stessa osservazione locale. Fonte 04-01, p. 37.]) <fig-vincolo>

Il punto della retta più vicino all'origine è il _flusso normale_, parallelo al gradiente,
$ bold(w)_n=-E_t/(E_x^2+E_y^2) vec(E_x,E_y), quad bold(w)=bold(w)_n+beta vec(-E_y,E_x), quad beta in RR . $ <apertura>
Verifichiamo come alle pp. 39–40: $nabla E^T bold(w)_n=-E_t$, quindi il vincolo è soddisfatto, e $nabla E^T (-E_y,E_x)^T=-E_x E_y+E_y E_x=0$, quindi aggiungere la componente tangente non cambia nulla. La componente scalare lungo il gradiente è $-E_t\/norm(nabla E)$. Attraverso una piccola apertura un bordo rettilineo rivela solo il moto perpendicolare a sé, mentre quello lungo il bordo è invisibile.

#ill("e-normale", 40%, [Decomposizione in componente di norma minima e componente libera. Fonte 04-01, p. 39.]) <fig-normale>

Due casi degeneri completano il quadro. Se $nabla E=bold(0)$ e $E_t=0$ qualunque moto è compatibile. Se $nabla E=bold(0)$ ed $E_t!=0$ nessuno lo è, segno che la luminosità è cambiata per una causa diversa dal moto. Con gradiente debole la divisione in @apertura amplifica il rumore di $E_t$.

*Esempio costruito.* Con $E_x=3$, $E_y=4$ livelli/px e $E_t=-10$ livelli/fotogramma, $bold(w)_n=10\/25 thin (3,4)^T=("1,2","1,6")^T$ px/fotogramma, di modulo 2. Anche $(2,1)^T$ soddisfa $6+4-10=0$: corrisponde a $beta="-0,2"$. Una sola osservazione non può scegliere fra i due.

Per ricostruire il vettore completo serve una seconda informazione. Horn–Schunck la prende dalla regolarità *globale* del campo, Lucas–Kanade dalla costanza del moto in un *intorno locale*.

== Come Horn–Schunck regolarizza il campo? <sec-hs>
#fonte("04-01 · orig. e loc. 44–53. Horn e Schunck, Artificial Intelligence, 1981 (04c).")

Se ogni punto potesse muoversi indipendentemente non ci sarebbe speranza di ricostruire le velocità. Gli oggetti opachi di dimensione finita, però, si muovono o si deformano in modo che punti vicini abbiano velocità simili. Horn e Schunck traducono questa osservazione in una penalità sul gradiente del flusso, $epsilon_c^2=u_x^2+u_y^2+v_x^2+v_y^2$. Il vincolo di luminosità, che per rumore e quantizzazione non è mai esatto, diventa il residuo $epsilon_b=E_x u+E_y v+E_t$. Si minimizza su tutto il dominio $Omega$
$ cal(E)[u,v]=integral.double_Omega [(E_x u+E_y v+E_t)^2+alpha^2 (u_x^2+u_y^2+v_x^2+v_y^2)] dif x dif y . $ <hs>
Il primo addendo chiede fedeltà ai dati, il secondo regolarità. Il coefficiente $alpha^2$ ne fissa il rapporto e ha le dimensioni di $abs(nabla E)^2$. Con $alpha$ grande il campo diventa quasi uniforme, con $alpha$ piccolo segue i dati e il loro rumore.

=== Equazioni di Eulero–Lagrange

L'incognita è una coppia di funzioni, quindi non basta annullare derivate ordinarie. Richiamiamo il principio. Per $integral.double F(u,u_x,u_y) dif x dif y$ si perturba $u$ con $epsilon eta$, si deriva rispetto a $epsilon$ in zero e si integra per parti. All'interno del dominio, per l'arbitrarietà di $eta$, deve valere
$ (partial F)/(partial u)-partial/(partial x) (partial F)/(partial u_x)-partial/(partial y) (partial F)/(partial u_y)=0 . $
Sul bordo resta il termine $integral.cont eta thin (partial F\/partial u_x, partial F\/partial u_y) dot bold(nu) dif ell$, con $bold(nu)$ normale al contorno, che per @hs impone la condizione naturale $partial u\/partial nu=0$. Le slide danno le sole equazioni interne. Con $F$ integrando di @hs si ha $partial F\/partial u=2E_x epsilon_b$, $partial F\/partial u_x=2 alpha^2 u_x$, $partial F\/partial u_y=2 alpha^2 u_y$ e analogamente per $v$. Quindi
$ E_x^2 u+E_x E_y v=alpha^2 nabla^2 u-E_x E_t, quad E_x E_y u+E_y^2 v=alpha^2 nabla^2 v-E_y E_t . $ <el>
Sono due equazioni differenziali accoppiate. Il termine laplaciano collega ogni punto ai vicini ed è ciò che risolve l'apertura.

=== Discretizzazione delle derivate

Le immagini sono campioni $E_(i,j,k)$ con $i$ riga, $j$ colonna, $k$ fotogramma e passi unitari. Ogni derivata al centro di un cubo di otto campioni è la media delle quattro differenze parallele al relativo asse (@fig-cubo).

#ill("e-cubo", 58%, [Cubo di campioni per la stima delle derivate. Fonte 04-01, p. 47, da Horn e Schunck, 1981, Fig. 2.]) <fig-cubo>

$ E_x approx 1/4 sum_(a,b in {0,1}) (E_(i+a,j+1,k+b)-E_(i+a,j,k+b)), \
  E_y approx 1/4 sum_(a,b in {0,1}) (E_(i+1,j+a,k+b)-E_(i,j+a,k+b)), \
  E_t approx 1/4 sum_(a,b in {0,1}) (E_(i+a,j+b,k+1)-E_(i+a,j+b,k)) . $ <cubo>
Le tre derivate sono così riferite allo stesso punto dello spazio-tempo, al centro del cubo. Per il laplaciano si usa lo scarto fra una media pesata dei vicini e il valore centrale,
$ nabla^2 u approx kappa (overline(u)-u), quad overline(u)=1/6 sum_"4 assiali" u+1/12 sum_"4 diagonali" u, quad kappa=3 . $ <laplaciano>
I pesi sommano a uno. La maschera 3 × 3 ha $1\/12$ agli angoli, $1\/6$ sui lati e $-1$ al centro.

*Controllo su un polinomio.* Per $u=x^2$ i vicini assiali valgono $1,1,0,0$ e i diagonali $1,1,1,1$, quindi $overline(u)=1\/3+1\/3=2\/3$ al centro, dove $u=0$. Si ottiene $3 dot 2\/3=2$, il laplaciano esatto. Questo spiega il valore $kappa=3$.

=== Il sistema per ogni pixel

Inserendo @laplaciano in @el si ha, posto $a^2=kappa alpha^2$,
$ (a^2+E_x^2) u+E_x E_y v=a^2 overline(u)-E_x E_t, quad E_x E_y u+(a^2+E_y^2) v=a^2 overline(v)-E_y E_t . $ <hs-sistema>
Il determinante è $(a^2+E_x^2)(a^2+E_y^2)-E_x^2 E_y^2=a^2 (a^2+E_x^2+E_y^2)$. Risolvendo con Cramer e semplificando $a^2$,
$ (a^2+E_x^2+E_y^2)(u-overline(u))=-E_x (E_x overline(u)+E_y overline(v)+E_t), \
  (a^2+E_x^2+E_y^2)(v-overline(v))=-E_y (E_x overline(u)+E_y overline(v)+E_t) . $ <hs-scarto>
#nota("Notazione del coefficiente")[A p. 53 il fattore $kappa$ compare nell'approssimazione del laplaciano ma non nel sistema algebrico che segue. I due passaggi sono coerenti se nel sistema discreto si chiama $alpha^2$ il prodotto $kappa alpha^2$, qui indicato con $a^2$. È la convenzione dell'articolo originale, dove il fattore è assorbito. La soluzione ha la stessa forma, cambia il valore numerico del parametro.]

== Perché la soluzione si calcola iterando? <sec-hs-iter>
#fonte("04-01 · orig. e loc. 54–64.")

Le medie $overline(u),overline(v)$ dipendono dalle incognite dei vicini: @hs-sistema è un sistema sparso di $2N$ equazioni per $N$ pixel. Eliminarlo con Gauss–Jordan sarebbe troppo costoso, mentre un metodo iterativo sfrutta la sparsità. Da @hs-scarto si ottiene
$ u^(n+1)=overline(u)^n-E_x (E_x overline(u)^n+E_y overline(v)^n+E_t)/(a^2+E_x^2+E_y^2), \
  v^(n+1)=overline(v)^n-E_y (E_x overline(u)^n+E_y overline(v)^n+E_t)/(a^2+E_x^2+E_y^2) . $ <hsiter>
L'indice $n$ conta le iterazioni. La p. 55 parla di metodi come Gauss–Seidel. A rigore la formula con tutte le medie al passo $n$ è uno schema di tipo Jacobi; Gauss–Seidel usa subito i valori appena aggiornati durante la scansione.

*Lettura geometrica.* Il nuovo valore parte dalla media dei vicini $(overline(u),overline(v))$ e si sposta lungo il gradiente verso la retta di vincolo. La frazione percorsa della distanza è $(E_x^2+E_y^2)\/(a^2+E_x^2+E_y^2)$. Con $a=0$ si arriva sulla retta, cioè si impone il dato. Con $a$ grande si resta vicini alla media. Il coefficiente conta soprattutto dove il gradiente è piccolo, e la p. 54 suggerisce di sceglierlo dell'ordine del rumore atteso nella stima di $E_x^2+E_y^2$.

*Un passo a mano (esempio costruito).* Con i dati precedenti $E_x=3$, $E_y=4$, $E_t=-10$, medie nulle e $a^2=25$: il rapporto vale $-10\/50="-0,2"$ e $(u,v)=("0,6","0,8")$, metà del flusso normale. Con $a=0$ si otterrebbe $("1,2","1,6")$.

*Zone uniformi.* Dove $E_x=E_y=0$ la formula si riduce a $u^(n+1)=overline(u)^n$. Con gradiente nullo non c'è alcuna misura locale: il valore è la media dei vicini, e al limite risolve $nabla^2 u=0$. L'informazione si propaga dai bordi tessiti verso l'interno, circa un anello di pixel per iterazione (@fig-riempi). È il _filling-in_, che rende denso il campo.

#ill("e-filling", 100%, [Propagazione schematica dal bordo all'interno: in verde il flusso vincolato dai dati, in blu quello dedotto dalla regolarità. Fonte 04-01, p. 59.]) <fig-riempi>

La velocità in una regione uniforme non è misurata, è *dedotta* dall'ipotesi di regolarità. Se oggetti diversi si muovono indipendentemente il risultato può essere errato e la penalità quadratica sfuma le discontinuità. L'iterazione continua finché la stima si stabilizza. In un video si può inizializzare con il campo del fotogramma precedente, fino a una sola iterazione per fotogramma che affina la stima nel tempo.

#ill("e-risultati", 100%, [Traslazione di un motivo di (0,5; 1,0) pixel per intervallo: stime dopo 1, 4, 16 e 64 iterazioni (A–D). Fonte 04-01, p. 61, da Horn e Schunck, Fig. 6.]) <fig-risultati>

Nella @fig-risultati il campo dopo una iterazione è disordinato e a macchie, dopo 64 è quasi uniforme e inclinato secondo il moto imposto. Le pp. 62–64 sovrappongono il campo stimato a un paesaggio sintetico, dove la direzione è meno regolare nelle zone di cielo poco tessute.

== Come Lucas–Kanade usa un intorno? <sec-lk>
#fonte("04-01 · orig. e loc. 65–76. Lucas e Kanade, 1981 (04d).")

La regolarizzazione globale accoppia tutti i pixel, costa e sbaglia vicino ai confini di moto (@fig-bordo): due oggetti che vanno in versi opposti vengono raccordati con vettori intermedi inesistenti.

#ill("e-bordo", 82%, [Campo vero e campo stimato con vincolo globale di regolarità presso il confine fra due oggetti. Fonte 04-01, p. 66.]) <fig-bordo>

Lucas–Kanade non impone regolarità su tutta l'immagine. Assume che in una piccola finestra, per esempio di 5 × 5 pixel, tutti i pixel abbiano la stessa velocità $bold(w)$. Ogni pixel $i$ fornisce un'equazione, e con $N$ pixel
$ A bold(w) approx bold(b), quad A=mat(E_(x,1),E_(y,1);dots.v,dots.v;E_(x,N),E_(y,N)), quad bold(b)=-vec(E_(t,1),dots.v,E_(t,N)) . $ <lk-sistema>
Per $N>2$ il sistema è sovradeterminato e, per rumore, errori di derivazione e moto non costante, in genere incompatibile. Si minimizza il residuo,
$ J(bold(w))=sum_(i=1)^N (E_(x,i) u+E_(y,i) v+E_(t,i))^2=norm(A bold(w)-bold(b))^2, \
  M bold(w)=A^T bold(b), quad M=A^T A=mat(sum E_x^2,sum E_x E_y;sum E_x E_y,sum E_y^2) . $ <lk>
Le equazioni normali si ottengono annullando $partial J\/partial u=2 sum E_(x,i) r_i$ e $partial J\/partial v=2 sum E_(y,i) r_i$. È la stessa algebra di @ls: là le righe erano prove di taratura, qui sono gradienti. Se $"rank" A=2$ la soluzione è unica, $hat(bold(w))=M^(-1) A^T bold(b)$.

=== Il tensore di struttura

$M$ si chiama tensore di struttura, o matrice dei momenti secondi del gradiente. È simmetrica e semidefinita positiva, perché $bold(z)^T M bold(z)=sum_i (nabla E_i^T bold(z))^2>=0$. Questa identità dice anche quando è singolare: esiste una direzione $bold(z)$ ortogonale a tutti i gradienti della finestra. Gli autovalori $lambda_max>=lambda_min>=0$ misurano l'informazione lungo la direzione meglio e peggio vincolata.

#table(columns:(1.4fr,1.2fr,2fr),
table.header([Contenuto della finestra],[Autovalori],[Conseguenza]),
[Regione uniforme],[entrambi quasi nulli],[Moto indeterminato],
[Bordo rettilineo],[uno grande, uno quasi nullo],[Solo il flusso normale],
[Angolo o tessitura in più direzioni],[entrambi grandi],[Vettore completo])

#ill("e-rango", 95%, [Finestra con soli bordi verticali: gradienti paralleli, rango uno, infinite soluzioni su una retta. Fonte 04-01, p. 71.]) <fig-rango>

La @fig-rango mostra che aggiungere pixel non serve se portano la stessa informazione: tutte le righe di $A$ sono proporzionali e la componente $v$ resta libera. Servono moto condiviso *e* gradienti sufficientemente indipendenti. Si accetta la stima solo se $lambda_min (M)>tau$, con una soglia che dipende dalla scala delle intensità, dal calcolo delle derivate, dalla finestra e dalla normalizzazione dei pesi.

*Perché proprio $lambda_min$ (approfondimento).* Se gli errori su $E_t$ sono indipendenti, a media nulla e varianza $sigma^2$, e i gradienti sono noti, allora $"Cov"(hat(bold(w)))=sigma^2 M^(-1)$. La varianza nella direzione peggiore è $sigma^2\/lambda_min$.

*Esempio costruito.* Tre pixel hanno gradienti $(2,0)$, $(0,1)$, $(1,1)$ ed $E_t=(-2,1,0)$. Allora $M=mat(5,1;1,2)$ e $A^T bold(b)=(4,-1)^T$. Con $det M=9$ si trova $hat(bold(w))=1\/9 thin (2 dot 4+1, -4-5 dot 1)^T=(1,-1)^T$ px/fotogramma, che annulla tutti i residui. Gli autovalori sono $(7 plus.minus sqrt(13))\/2$, circa 5,30 e 1,70: entrambe le direzioni sono informative.

== Come pesare la finestra e scegliere il metodo? <sec-lk-pesi>
#fonte("04-01 · orig. e loc. 77–79.")

I pixel vicini al centro $(x_c,y_c)$ rappresentano meglio il moto che interessa. Con pesi non negativi $q_i$ e $D="diag"(q_1,dots,q_N)$ il costo è $(A bold(w)-bold(b))^T D (A bold(w)-bold(b))$. Annullandone il gradiente resta $A^T D (A bold(w)-bold(b))=bold(0)$, da cui
$ q_i=exp(-((x_i-x_c)^2+(y_i-y_c)^2)/(2 sigma_w^2)), quad hat(bold(w))=(A^T D A)^(-1) A^T D bold(b) . $ <lkpeso>
Il parametro $sigma_w$ fissa la scala di integrazione. Una finestra piccola può non contenere direzioni indipendenti, una grande può includere moti diversi o deformazioni. Il peso riduce l'influenza della periferia ma non crea un gradiente che non c'è.

#figure(table(columns:(1.3fr,1.7fr,1.7fr),
table.header([Caratteristica],[Horn–Schunck],[Lucas–Kanade]),
[Formulazione],[Variazionale globale],[Minimi quadrati locali],
[Ipotesi aggiunta],[Campo regolare],[Velocità costante nella finestra],
[Incognite],[Un vettore per pixel, accoppiati],[Un vettore per finestra],
[Parametri],[Peso della regolarità],[Ampiezza della finestra e pesi],
[Zone poco tessute],[Moto dedotto dai vicini],[Moto indeterminato],
[Confini di moto],[Sfumati],[Finestra che mescola moti],
[Uscita],[Densa],[Di solito filtrata per affidabilità],
[Calcolo],[Grande sistema, iterativo],[Molti sistemi 2 × 2],
[Criticità],[Regolarizzazione e bordi],[Gradienti, derivate, validità locale]),
caption:[Confronto fra i due metodi differenziali. Fonte 04-01, p. 79.]) <tab-hs-lk>

La slide di p. 32 riassume che Lucas–Kanade è più robusto al rumore ma non denso, Horn–Schunck denso ma più sensibile. È un'indicazione di massima: dipende da finestra, peso di regolarizzazione e immagine.

== Quando le ipotesi cedono <sec-limiti-of>

*Variazioni di luminosità.* Se tutta l'immagine si schiarisce di $delta_E$ per fotogramma senza muoversi, $E_t=delta_E$ e @apertura restituisce un flusso apparente di modulo $abs(delta_E)\/norm(nabla E)$. Nei sensori con illuminazione interna la stabilità dei LED è quindi parte della misura, e la deformazione stessa può modificare la luminosità di un marcatore.

*Rumore.* Le derivate amplificano il rumore. Si filtra l'immagine prima di derivare, al prezzo di attenuare i dettagli.

*Spostamenti grandi (analisi costruita).* Prendiamo $E=sin(k(x-d t))$ con $k=2 pi\/lambda$, due fotogrammi a $t=0$ e $t=1$, derivata spaziale mediata sui due fotogrammi come in @cubo ma con derivata spaziale esatta in ciascuno. Si ha $E_t=-2 sin(k d\/2) cos(k x-k d\/2)$ ed $E_x=k cos(k d\/2) cos(k x-k d\/2)$, quindi
$ hat(d)=-E_t/E_x=2/k tan((k d)/2) . $ <errore-grande>
Per $lambda=8$ px e $d=1$ px si ottiene 1,05 px, per $d=3$ px ben 6,15 px. Avvicinandosi a mezza lunghezza d'onda la stima diverge e oltre cambia segno. La linearizzazione è affidabile per spostamenti piccoli rispetto alla scala della tessitura. I rimedi sono l'aumento della frequenza di acquisizione, l'iterazione con ricampionamento del secondo fotogramma nella posizione stimata e l'approccio piramidale, che risolve prima su immagini ridotte.

*Occlusioni e deformazioni rapide.* Un punto che scompare non ha corrispondente e il vincolo perde significato.

== Che cosa misura la divergenza del flusso? <sec-div>
#fonte("04-02_Extrinsic_Tactile_Sensors_pp080-142.pdf · orig. 80–86 / loc. 1–7. Cipolla e Blake, 1997.")

Un corpo che si avvicina all'osservatore appare crescere. Il paradigma del tempo al contatto (_Time-to-Contact_) legge questa espansione. Lo stesso strumento si applica alla zona di contatto di un sensore morbido premuto contro un oggetto. Sia $A(t)$ una regione dell'immagine, $c(t)=partial A$ il suo contorno chiuso, $bold(Phi)=(u,v)$ il campo di velocità e $bold(nu)$ la normale uscente. In un tempo $dif t$ l'arco $dif l$ spazza l'area con segno $(bold(Phi) dot bold(nu)) dif t dif l$. Sommando lungo il contorno e applicando il teorema della divergenza (teorema di Green nel piano),
$ (d A)/(d t)=integral.cont_(c(t)) bold(Phi) dot bold(nu) dif l=integral.double_A (partial u)/(partial x)+(partial v)/(partial y) dif A . $ <div>
Contribuisce solo la componente normale del moto del contorno: positiva se il bordo si allontana dal centro, negativa se rientra, nulla per il moto tangenziale. Il tasso di variazione dell'area è l'espansione totale del campo al suo interno. Servono un campo differenziabile nella regione e un contorno abbastanza regolare.

*Tre campi da riconoscere (esempi costruiti).* Una traslazione $bold(Phi)=(a,b)$ ha divergenza nulla: tutti i marcatori si muovono e l'area non cambia. Una rotazione $bold(Phi)=omega (-y,x)$ ha anch'essa divergenza nulla. Un'espansione $bold(Phi)=a(x,y)$ ha divergenza $2a$, quindi $dot(A)=2 a A$ e, per $a$ costante, $A=A_0 e^(2 a t)$. In un disco di raggio $r$ si controlla il contorno: $bold(Phi) dot bold(nu)=a r$, che per $2 pi r$ dà $2 a pi r^2$.

La divergenza è quindi il modo di isolare, dal moto complessivo dei marcatori, la parte che corrisponde al _premere_, separandola da scorrimento e torsione. Non fornisce da sola una distanza o una forza.

== Come si stima la cedevolezza? <sec-casr>
#fonte("04-02 · orig. 87–91 / loc. 8–12. Bicchi e altri, 2000; Pagnanelli, Ciotti, Lepora, Bicchi e Bianchi, RA-L, 2023.")

=== Il modello percettivo

Premendo il polpastrello contro un materiale cedevole l'area di contatto cresce con la forza più rapidamente che contro uno rigido. Il modello del _Contact Area Spread Rate_ (CASR) assume che il tatto discrimini la cedevolezza tramite la derivata $d A_c\/d F$, in area per newton. A parità di forza, un materiale più morbido avvolge di più il dito. L'idea è trasferirla al TacTip: un attuatore preme il sensore su un provino di silicone, una cella sotto il provino misura la forza, il flusso ottico fornisce la divergenza.

#ill("e-apparato", 92%, [Contatto sul polpastrello e apparato di indentazione con TacTip, provino e cella a sei assi. Fonte 04-02, p. 89.]) <fig-apparato>

=== Dalla divergenza al CASR

Indichiamo con $cal(D)$ la divergenza del flusso, mediata sull'area. La p. 90 scrive $dot(a)(t)=a(t) cal(D)$, che è @div con divergenza uniforme, e poi
$ (d A_c)/(d F)=integral.double_(A_c) cal(D) dif A=A_c cal(D)_"cum", quad A_(c i)=A_(c 0) exp(cal(D)_"cum" F_i), \
  (d A_(c i))/(d F_i)=sum_(j=1)^i (A_(c j)-A_(c,j-1))/(F_j-F_(j-1)) . $ <casr>
L'esponenziale è la soluzione di $d A_c\/A_c=cal(D) thin d F$ quando $cal(D)$, espressa per unità di forza, è costante. Si noti il cambio di variabile: la divergenza del flusso è per unità di *tempo* (o per fotogramma), e per avere una derivata rispetto alla forza occorre dividere per $dot(F)$, con forza monotona e sincronizzata alle immagini. La somma cumulativa accumula le pendenze dei passi successivi: ha ancora le unità di area per newton, ma non coincide con la pendenza locale all'istante $i$. Incrementi di forza nulli rendono indefinito il quoziente, quindi nella pratica si filtrano o si ricampiona.

#ill("e-casr", 100%, [CASR in funzione della forza (N), distribuzione dei valori per provino e curva di taratura fra $d A\/d F$ e rigidezza. Fonte 04-02, p. 91.]) <fig-casr>

Nella @fig-casr le curve del primo grafico restano piatte fino a circa 3 N e poi salgono, con ordinate dell'ordine di $10^5$ (unità di immagine per newton). La curva del provino S3 è la più alta, quella di S1 la più bassa. Il terzo grafico mostra una taratura monotona decrescente: a $d A\/d F$ maggiore corrisponde rigidezza minore. Il provino nuovo, di rigidezza nominale 5,3, è collocato fra S1 e S2 con stima 4,99, cioè uno scarto del 6%. Le unità della rigidezza non sono indicate.

#nota("Errore nella slide")[Sotto i grafici la p. 91 scrive $(d A\/d F)_"S1">(d A\/d F)_"Snew">(d A\/d F)_"S2">(d A\/d F)_"S3"$. Il verso è opposto a quello di tutti e tre i grafici: S1 ha la curva più bassa, i valori centrali minori e la rigidezza maggiore. L'ordine corretto è $"S1"<"Snew"<"S2"<"S3"$, coerente con il fatto che il più rigido si spande meno. Nel secondo grafico l'ultima etichetta ripete S2 al posto di S3, e a p. 90 la divergenza è scritta $nabla dot n$ invece di $nabla dot bold(Phi)$.]

== Regolare l’impedenza del dito o apprendere dai dati? <sec-vsa>
#fonte("04-02 · orig. 92–105 / loc. 13–26. Pagnanelli e altri, T-RO, 2025; Susini e altri, RA-L, 2025.")

=== Impedenza ispirata all’uomo

Mentre esplorano la morbidezza gli esseri umani modulano l'impedenza del dito co-contraendo muscoli antagonisti. Il lavoro mostrato registra con l'elettromiografia (EMG) l'estensore comune delle dita e il flessore superficiale, e ripete la strategia su un attuatore a rigidezza variabile (VSA, _Variable Stiffness Actuator_) che porta il TacTip. Due motori agiscono in antagonismo su molle non lineari (@fig-vsa): la somma degli angoli comanda la posizione, la differenza la rigidezza,
$ "pos"_"des"=(theta_1+theta_2)/2, quad k_"vsa"=(theta_1-theta_2)/2 . $ <vsa>
$k_"vsa"$ è un comando angolare di precarico, non una rigidezza in N·m/rad: per la conversione serve la caratteristica del dispositivo.

#ill("e-vsa", 90%, [Muscoli antagonisti e attuatore a rigidezza variabile. Fonte 04-02, p. 94.]) <fig-vsa>

La catena proposta è: dall'EMG in funzione della forza si adatta $V_"emg"=a+b log F_z$; dal valore medio si ricava il comando $k_"vsa"=p_1 V_"emg,mean"+p_2$; il dito robotico indenta il provino con quella legge. La legge logaritmica indica che la co-contrazione cresce con la forza ma sempre meno. Il coefficiente $b$ diminuisce passando dai provini più rigidi a quelli più morbidi nel grafico mostrato.

#ill("e-casr2", 92%, [CASR con regolazione dell'impedenza: curve in funzione della forza e quartili per provino. Fonte 04-02, p. 96.]) <fig-casr2>

Nella @fig-casr2 le distribuzioni dei quattro provini sono molto più separate di quelle della @fig-casr, e l'errore di stima sul provino nuovo passa dal 6% al 3%. La scala delle ordinate è diversa e non è dichiarata, quindi i valori assoluti dei due grafici non vanno confrontati; la legenda chiama S5 la quarta curva che il secondo pannello indica come S2 o S3.

=== L’approccio basato sui dati

Il modello è interpretabile e robusto in condizioni controllate, ma dipende da ipotesi. L'alternativa è apprendere direttamente la durezza dalle immagini, rinunciando in parte all'interpretabilità per una possibile generalizzazione. Il lavoro citato considera reti convoluzionali (CNN) 2D e 3D e ibride con memoria LSTM (_Long Short-Term Memory_), che tengono conto della successione dei fotogrammi. L'insieme di dati comprende oltre 3500 sequenze video su nove siliconi fra 10 e 90 Shore 00, e l'uscita è una regressione sulla scala Shore. I fotogrammi sono selezionati a partire dal primo contatto, usando fra l'altro la similarità strutturale fra immagini,
$ "SSIM"(x,y)=((2 mu_x mu_y+C_1)(2 sigma_(x y)+C_2))/((mu_x^2+mu_y^2+C_1)(sigma_x^2+sigma_y^2+C_2)), $ <ssim>
con $mu$ medie, $sigma^2$ varianze, $sigma_(x y)$ covarianza e $C_1,C_2$ costanti che stabilizzano il rapporto. Vale 1 per immagini identiche e diminuisce quando cambiano luminanza, contrasto o struttura: un calo rispetto al primo fotogramma segnala il contatto. La durezza Shore è una proprietà convenzionale di indentazione, diversa dalla rigidezza in N/m di un provino.

#figure(table(columns:(1.3fr,1fr,1fr,1fr,1fr,1fr,1fr,1fr,1fr,1fr),
table.header([Rete],table.cell(colspan:3)[S1 (90)],table.cell(colspan:3)[S2 (76)],table.cell(colspan:3)[S3 (50)]),
[mm/s],[5],[10],[15],[5],[10],[15],[5],[10],[15],
[Conv-2D],[1,2],[3,5],[4,6],[2,7],[3,5],[1,4],[1,2],[2,2],[2,1],
[Conv3D-LSTM],[6,5],[3,3],[3,0],[5,2],[1,4],[3,5],[2,9],[3,8],[4,9]),
caption:[Errori percentuali riportati per tre durezze e tre velocità di indentazione. Fonte 04-02, p. 103.]) <tab-dl>

La rete più semplice è migliore in sei celle su nove e peggiore nelle altre tre: non c'è un vincitore per ogni condizione. Il metodo basato sul modello richiede posizione, forza, immagini e indentazione non oltre 5 mm/s per restare nel quadro di Hertz; quello appreso, in esercizio, usa le immagini. La slide riporta però l'identico elenco di requisiti nelle due colonne, con il grassetto a indicare quello essenziale, e una tabella con prove fino a 15 mm/s: il limite di velocità va inteso riferito al modello. La proposta finale è un approccio ibrido, che unisca fisica interpretabile e apprendimento. La generalizzazione a materiali non visti resta da dimostrare.

== Perché il palo del barbiere sembra salire? <sec-barbiere>
#fonte("04-02 · orig. 106–111 / loc. 27–32.")

Un cilindro con strisce a elica ruota attorno all'asse verticale. Il campo di moto è orizzontale, eppure le strisce sembrano salire: il flusso percepito è verticale (@fig-barbiere).

#ill("e-barbiere", 100%, [Rotazione del cilindro, campo di moto e flusso apparente. Fonte 04-02, p. 108.]) <fig-barbiere>

In una finestra interna il motivo si scrive $E(x,y,t)=F(x+y-t)$. Posto $s=x+y-t$, si ha $E_x=E_y=F'(s)$ ed $E_t=-F'(s)$, e il vincolo diventa $F' (u+v-1)=0$. Tutti i gradienti sono paralleli a $(1,1)$ e la matrice di Lucas–Kanade ha rango uno. Per le tre righe usate a p. 111,
$ A=mat(1,1;2,2;-1,-1), quad bold(b)=vec(1,2,-1), quad M=mat(6,6;6,6), quad A^+ bold(b)=vec(1\/2,1\/2) . $ <barbiere>
Poiché $M$ è singolare, $(A^T A)^(-1) A^T bold(b)$ non esiste. La pseudoinversa di Moore–Penrose $A^+$ sceglie, fra tutte le soluzioni dei minimi quadrati, quella di norma minima: su $u+v=1$ la quantità $u^2+(1-u)^2$ è minima per $u=1\/2$. È il flusso normale di @apertura, scelto per convenzione e non misurato: anche il moto orizzontale $(1,0)$ spiega gli stessi dati. La percezione del moto verticale dipende dalle terminazioni delle strisce ai bordi del cilindro, che sono più lunghi in verticale: dentro la finestra il segnale non contiene quella informazione.

== Il tatto soffre della stessa illusione? <sec-illusione-tattile>
#fonte("04-02 · orig. 112–124 / loc. 33–45. Bicchi e altri, Brain Research Bulletin 75, 2008; Moscatelli e altri, Science Advances 5, 2019.")

Se si fa scorrere una superficie a creste parallele sotto un polpastrello fermo, la direzione percepita è quella *perpendicolare alle creste*, qualunque sia la direzione reale: è il palo del barbiere tattile. Il polpastrello è una piccola apertura e il flusso tattile è soggetto alla stessa ambiguità del flusso ottico.

#ill("e-tattile", 90%, [Apparato e direzione percepita, in gradi rispetto al moto reale, in funzione dell'orientamento delle creste (30°–150°). Fonte 04-02, p. 113.]) <fig-tattile>

Nel grafico della @fig-tattile le barre seguono la retta che corrisponde alla perpendicolare alle creste: circa $-60 degree$ per creste a 30°, zero a 90°, circa $+60 degree$ a 150°. A 75° e 105° non ci sono dati.

L'esperimento di Moscatelli e colleghi rovescia la situazione: ora è il dito a muoversi. Partecipanti bendati devono scorrere in linea retta su un disco a creste. La propriocezione $P$ indica correttamente il movimento, il tatto $T$ lo riporta ruotato verso la normale alle creste. La direzione percepita è una combinazione
$ delta=w_T T+w_P P, quad w_T=1-w_P . $
Credendo di deviare, il partecipante corregge il comando motorio nel verso opposto, e la traiettoria reale devia sistematicamente in funzione dell'orientamento.

#ill("e-deviazione", 95%, [Traiettorie di un partecipante e deviazione angolare (gradi) per orientamento delle creste. Fonte 04-02, p. 121.]) <fig-deviazione>

Nella @fig-deviazione ogni orientamento produce una traiettoria curvata diversamente e le rette di regressione dei partecipanti hanno pendenza negativa, con entità molto variabile fra soggetti. La slide riporta l'effetto come statisticamente significativo.

Se il modello è corretto, peggiorare il segnale tattile deve ridurne il peso e quindi l'errore sistematico. È ciò che accade indossando un guanto.

#ill("e-guanto", 78%, [A: angolo di moto medio per orientamento. B: pendenze individuali e di gruppo. Fonte 04-02, p. 123.]) <fig-guanto>

Senza guanto (azzurro) l'angolo medio va da circa $+22 degree$ a $-9 degree$; con il guanto (arancio) l'escursione si riduce e la pendenza di gruppo si avvicina a zero.

#nota("Didascalie invertite")[A p. 122 il testo associa azzurro e arancio rispettivamente a «con e senza guanto», mentre l'etichetta nella figura accanto indica «con guanto» sulla freccia arancio e il grafico di p. 123 conferma la riduzione per l'arancio. Il testo di p. 123 chiude con «than with it» dove il senso richiede «than without it». Si adotta: arancio con guanto, azzurro senza.]

== Come si modella la stima della direzione? <sec-kalman>
#fonte("04-02 · orig. 125–137 / loc. 46–58. Wolpert e altri, 2013; Pagnanelli e altri, TMRB 7(4), 2025.")

=== Modello di stato

I modelli a osservatore descrivono il controllo motorio come un filtro di Kalman: una copia del comando alimenta un modello diretto che predice lo stato, il confronto fra sensazione prevista e ricevuta corregge la predizione (@fig-kalman).

#ill("e-kalman", 88%, [Schema di predizione e correzione con misura visuo-tattile combinata. Fonte 04-02, p. 125.]) <fig-kalman>

Lo stato $theta_k$ è la direzione percepita del movimento. Il modello nominale $dot(theta)=u$, $h=theta$, discretizzato con Eulero in avanti e $Delta t=1$, con rumori di processo e di misura indipendenti, è
$ theta_(k+1)=theta_k+u_k+eta_k, quad h_k=theta_k+nu_k, quad eta_k tilde cal(N)(0,Q_k), quad nu_k tilde cal(N)(0,R_k) . $ <kfmod>
La misura somatosensoriale combina i due canali, $h_k=w_T T_k+(1-w_T) P_k$. Il comando motorio è proporzionale all'errore rispetto alla direzione istruita $G$, con guadagno unitario, $u_k=G-hat(theta)_k$.

=== Predizione e correzione

Si parte da $hat(theta)_0$ e varianza $C_0$. La predizione propaga media e incertezza,
$ hat(theta)_(k+1)^-=hat(theta)_k+u_k=G, quad C_(k+1)^-=C_k+Q_k . $
Il soggetto _prevede_ di andare esattamente dove intendeva. Arrivata la misura, si calcolano innovazione, guadagno e correzione,
$ z_(k+1)=h_(k+1)-hat(theta)_(k+1)^-, quad K_(k+1)=C_(k+1)^-/(C_(k+1)^-+R_(k+1)), $ <innov>
$ hat(theta)_(k+1)=(1-K_(k+1)) hat(theta)_(k+1)^-+K_(k+1) h_(k+1), quad C_(k+1)=(1-K_(k+1)) C_(k+1)^-=(C_(k+1)^- R_(k+1))/(C_(k+1)^-+R_(k+1)) . $ <kalman>

#nota("Derivazione ricostruita del guadagno")[Si cerca la stima lineare $hat(theta)=hat(theta)^-+K (h-hat(theta)^-)$. L'errore è $theta-hat(theta)=(1-K)(theta-hat(theta)^-)-K nu$. I due addendi sono indipendenti, quindi la varianza è $C=(1-K)^2 C^-+K^2 R$. Derivando rispetto a $K$ e annullando, $-2(1-K)C^-+2 K R=0$, da cui $K=C^-\/(C^-+R)$. Sostituendo si ottiene $C=C^- R\/(C^-+R)$, minore di entrambe le varianze.]

Il guadagno sta fra zero e uno. Se $R->0$ si crede alla misura, se $C^-->0$ si conserva la predizione. Il peso $w_T$ e il guadagno $K$ hanno ruoli diversi: il primo fonde due canali in un'unica misura, il secondo decide quanto quella misura corregga la predizione. La propriocezione simulata evolve come $P_(k+1)=P_k+u_k+epsilon_k$, con $epsilon_k$ somma di rumore motorio di varianza $sigma_u^2$ ed errore di stima di varianza $C_k$, quindi di varianza $sigma_u^2+C_k$.

*Un passo numerico (costruito).* Siano $G=0 degree$, $C_k=4$, $Q_k=2$, $R_(k+1)=6$ (in gradi quadrati) e $w_T="0,2"$, con $T=60 degree$ e $P=0 degree$. La misura è $h=12 degree$, la predizione $0 degree$, $C^-=6$ e $K="0,5"$. La stima è $6 degree$ con varianza 3. Il comando successivo $u=-6 degree$ fa deviare la mano dalla parte opposta alla percezione, proprio l'effetto osservato.

== Si può guidare il movimento sfruttando l’illusione? <sec-mpc>
#fonte("04-02 · orig. 138–142 / loc. 59–63; 04-03 · orig. 143–146 / loc. 1–4. Bettelani e altri, WHC 2021; Pagnanelli e altri, 2025.")

Se l'orientamento delle creste determina $T$, ruotando il disco si può condurre il dito verso un bersaglio reale $P_R$ facendo credere al soggetto di andare verso un bersaglio virtuale $theta_V$. Il controllo predittivo (MPC, _Model Predictive Control_) sceglie gli orientamenti futuri su un orizzonte di tre istanti,
$ min_(T_k,T_(k+1),T_(k+2)) sum_(i=k)^(k+2) [(hat(theta)_i-theta_V)^2+(P_i-P_R)^2], quad -90 degree<=T_i<=90 degree, $ <mpc>
con $T_0=0 degree$. Il primo addendo è l'errore percettivo, il secondo quello fisico, con uguale peso. A ogni passo si applica il primo comando dell'orizzonte e si ripete l'ottimizzazione con le nuove stime: è il principio a orizzonte mobile (precisazione generale sul MPC).

Nella versione robotica (@fig-robot) un braccio Franka Emika Panda sostituisce il dito, la sua cinematica la propriocezione, un DIGIT il polpastrello. La rete RAFT, che affina il flusso con aggiornamenti ricorrenti, stima il moto nelle immagini tattili e ne ricava la direzione $T$; il filtro di Kalman fornisce $hat(theta)$, il MPC comanda un motore che ruota le creste, e il controllo di posizione del braccio riceve $u_k=-K(hat(theta)_k-G)$. In questo schema $K$ è un guadagno di controllo, da non confondere con quello di Kalman, e il comando compare indicizzato $k+1$ nella predizione invece di $k$ come nelle pagine precedenti: si tratta di una diversa convenzione di indice.

#ill("e-robot", 100%, [Architettura robotica: braccio, stima del flusso tattile, filtro di Kalman e controllo predittivo. Fonte 04-02, p. 142.]) <fig-robot>

=== I risultati sul robot

#fonte("04-03_Extrinsic_Tactile_Sensors_pp143-205.pdf · orig. 143–146 / loc. 1–4.")

Per addestrare la rete servono campi di riferimento, che nelle immagini tattili non sono noti. La p. 143 li genera con EpicFlow, che parte da corrispondenze sparse e contorni, interpola un campo denso e lo affina minimizzando un'energia; la slide lo definisce una rete neurale robusta a confini, occlusioni e grandi spostamenti (il metodo originale è piuttosto un'interpolazione seguita da raffinamento variazionale, precisazione esterna alla dispensa). Ne segue un limite da ricordare: la "verità" di riferimento è essa stessa una stima, quindi la rete può al più eguagliarla. RAFT estrae caratteristiche dai due fotogrammi, ne costruisce le correlazioni e aggiorna il campo con un blocco ricorrente, che conserva uno stato interno fra un'iterazione e l'altra, a differenza di una rete puramente alimentata in avanti.

#ill("e-traiettoria", 68%, [Traiettoria dell'organo terminale nel piano orizzontale: ascisse $Y$ e ordinate $X$ in metri, con le direzioni del bersaglio reale (rosso) e virtuale (verde). Fonte 04-03, p. 146.]) <fig-traiettoria>

Con $P_R=-10 degree$, $theta_V=10 degree$ e $w_T="0,15"$ il braccio raggiunge $-9","82 degree$, errore riportato 1,79% (con i valori arrotondati $"0,18"\/10="1,8"%$). La traiettoria della @fig-traiettoria segue quasi la retta verso il bersaglio reale mentre quella virtuale è speculare. È il risultato di una singola condizione mostrata, non una statistica.

== Che cosa dicono le accelerazioni della pelle? <sec-accelerazioni>
#fonte("04-03 · orig. 147–148 / loc. 5–6. Tummala e altri, IEEE Haptics Symposium, 2024.")

Il rilevamento dinamico sfrutta il fatto che un contatto genera vibrazioni che si propagano lontano dal punto toccato. SkinSource raccoglie le risposte impulsive misurate sull'arto superiore: 20 punti di ingresso, 72 punti di uscita su tre assi, quattro soggetti. Per una forza arbitraria la vibrazione prevista in ogni punto è la convoluzione dell'ingresso con la risposta impulsiva, $a_j (t)=integral h_(i j)(tau) F_i (t-tau) dif tau$, se la pelle si comporta linearmente.

#ill("e-skinsource", 100%, [Punti di stimolo e misura, risposte nel tempo (0–100 ms) e in frequenza (fino a 800 Hz), mappe di attenuazione in dB e struttura dello strumento. Fonte 04-03, p. 148.]) <fig-skinsource>

Nella @fig-skinsource le risposte si ritardano e si attenuano allontanandosi dallo stimolo, e le mappe in dB mostrano che il segnale decade dalla mano verso il braccio. Un accelerometro lontano dal contatto può quindi rivelarlo: non localizza con la precisione di una matrice di taxel, ma richiede pochi elementi e non occupa la superficie di presa.

== Perché una presa morbida ha bisogno di riflessi? <sec-primitive>
#fonte("04-03 · orig. 149–158 / loc. 7–16. Bianchi e altri, ICRA, 2018.")

Una mano morbida si adatta alla forma dell'oggetto, quindi una stima approssimativa delle sue proprietà e della posa può bastare. La cedevolezza permette anche di usare l'ambiente, tavolo e pareti, come vincolo che moltiplica i gradi di libertà effettivi. Resta da decidere la posa del polso, e correggerla dopo il primo contatto.

L'approccio registra persone che usano la mano robotica montata sull'avambraccio per afferrare un oggetto, con un guanto di IMU. Si registrano posa del polso, direzione di avvicinamento, istante e velocità di chiusura e si correlano ai segnali inerziali. Il comportamento imparato ha tre fasi: contatto di un dito, rotazione del polso, chiusura.

#ill("e-imu", 75%, [Accelerazioni, posizione e orientamento del polso in funzione del tempo; la finestra ingrandita mostra contatto e rimbalzo. Fonte 04-03, p. 155.]) <fig-imu>

Nella @fig-imu il contatto appare come un impulso breve nell'accelerazione, seguito da un rimbalzo. Su una finestra $[0,T]$ il profilo misurato $bold(a)(tau)$ viene confrontato con i profili di riferimento $bold(alpha)_i$, e si esegue il riassetto $Delta_j$ associato al più simile,
$ j=arg max_i integral_0^T bold(a)^T (tau) bold(alpha)_i (tau) dif tau . $ <reattiva>
È una correlazione senza ritardo, cioè un prodotto scalare fra segnali. Il confronto è equo solo se i profili di riferimento hanno energia paragonabile: altrimenti il più intenso vince indipendentemente dalla forma, ed è ragionevole normalizzarli (osservazione aggiunta). Serve inoltre allineare la finestra all'istante di contatto.

#ill("e-primitive", 95%, [Le 13 primitive di riassetto (D1–D13) per dito e direzione di contatto sulle falangi distali. Fonte 04-03, p. 157.]) <fig-primitive>

La @fig-primitive ordina le 13 direzioni per dito (colonne) e asse (righe). Nelle prove di consegna da persona a robot, con la mano su un braccio KUKA, la p. 158 riporta l'86% di prese riuscite, generalizzando a dita, oggetti e direzioni diverse. La slide non indica il numero di tentativi.

== Come si passa dalla visione alla presa autonoma? <sec-autonoma>
#fonte("04-03 · orig. 159–189 / loc. 17–47. Della Santina e altri, IEEE ICRA e RA-L, 2019.")

L'architettura distribuisce l'intelligenza su tre livelli. In alto una rete profonda decide, da un'immagine in prima persona, quale strategia userebbe una persona. In mezzo un insieme di primitive realizza l'avvicinamento e la reazione innescata dai sensori. In basso la mano, con 19 gradi di libertà e un solo motore, assorbe le incertezze locali per via meccanica.

#ill("e-architettura", 68%, [Classificatore (YOLOv2, selettore, Inception-v3, strati densi, SoftMax), primitive anticipatorie e reattive e sistema fisico con IMU e webcam. Fonte 04-03, p. 167.]) <fig-architettura>

=== Dati e classificatore

L'insieme di dati contiene 6336 video di un oggetto su un tavolo: 11 soggetti destrimani, 36 oggetti, quattro ripetizioni da quattro punti di vista, e infatti $11 dot 36 dot 4 dot 4=6336$. Le etichette sono dieci: Top, Top Left, Top Right, Bottom, Pinch, Pinch Left, Pinch Right, Slide, Flip, Lateral. YOLOv2 individua gli oggetti; si scartano i riquadri etichettati come persona, si prende quello più vicino al centro e lo si ritaglia. Inception-v3, preaddestrata al riconoscimento di oggetti, fornisce descrittori di alto livello; due strati completamente connessi li combinano e SoftMax produce una distribuzione sulle primitive,
$ p_k=e^(z_k)/(sum_j e^(z_j)), quad cal(L)=-sum_k y_k log p_k . $ <softmax>
Il secondo termine è l'entropia incrociata indicata a p. 176, con $y_k$ uguale a uno per la classe vera. Si usano tassi di apprendimento diversi per strato, piccoli sui pesi preaddestrati, e _dropout_ contro il sovradattamento. La ripartizione 70/20/10 è fatta *per oggetti*, così la prova riguarda oggetti non visti; 30 configurazioni sono confrontate e si sceglie quella con il punteggio F1 più alto.

#ill("e-confusione", 55%, [Matrice di confusione normalizzata: righe etichetta vera, colonne predetta. Fonte 04-03, p. 177.]) <fig-confusione>

La diagonale della @fig-confusione va da 0,86 (Pinch Left) a 1,00 (Top Left). La media dei dieci valori è 0,945, coerente con il 95% dichiarato. La confusione maggiore è fra Pinch Left e Pinch Right.

=== Primitive sul robot

#table(columns:(1.1fr,3fr),table.header([Primitiva],[Azione mostrata (pp. 184–186)]),
[Top],[Avvicinamento dall'alto, palmo parallelo al tavolo; al contatto le dita si chiudono insieme],
[Top Left / Right],[Come Top con il palmo ruotato in senso orario / antiorario],
[Pinch e varianti],[Come le corrispondenti Top ma la presa finale è di precisione],
[Bottom],[Avvicinamento dal lato destro, palmo quasi verticale; il pollice si oppone alle quattro dita],
[Slide],[La mano spinge l'oggetto fino a farlo sporgere dal bordo, poi il pollice passa sotto],
[Lateral],[Come Top ma con il palmo perpendicolare all'oggetto])

Le traiettorie di avvicinamento usano componenti principali funzionali del movimento umano. Il segnale delle IMU innesca le reazioni (le 13 precedenti più Bottom, prese di precisione e Slide).

#nota("Come leggere i risultati")[La p. 187 riporta l'81,1% di successo su 111 prese con 20 oggetti, cioè 90 successi, e l'88% escludendo gli oggetti afferrati a pinza. La posizione varia entro un cerchio di 100 mm e l'orientamento sull'intero angolo giro. La dicitura «tre volte per 20 oggetti» darebbe 60 prove, non 111: la slide non permette di ricostruire il protocollo. L'accuratezza del classificatore (95%) e il successo della presa (81%) misurano cose diverse, perché il secondo include percezione, avvicinamento e meccanica.]

== Si può prevedere il fallimento di una presa? <sec-fallimento>
#fonte("04-03 · orig. 190–205 / loc. 48–63. Arapi e altri, RoboSoft, 2020; Averta e altri, Advanced Intelligent Systems 4, 2022.")

La cedevolezza non garantisce il successo: anche una mano morbida può mancare la presa. Perché il controllore avvii un recupero deve saperlo *in tempo*. I sensori di forza dedicati sono difficili da integrare in mani morbide continue; dedurre le forze da video o postura richiede un modello dell'interazione mano–oggetto, difficile quando tutto si deforma. La proposta è apprendere direttamente dai segnali grezzi all'evento, sfruttando l'evoluzione temporale. L'ispirazione viene dalle vibrazioni che nella mano umana si distribuiscono sul dorso durante tocco e presa (p. 194).

Il dispositivo è un guanto con 16 IMU applicabile a mani diverse (RBO Hand continua e Pisa/IIT SoftHand articolata). Accelerazioni e velocità angolari entrano in due reti: un _classificatore_ (strati convoluzionali e densi) che riconosce a posteriori il fallimento, e un _predittore_ (strati convoluzionali e LSTM) che lo anticipa.

#ill("e-arapi", 100%, [Flusso dei segnali, architetture del classificatore e del predittore, apparato e oggetti. Fonte 04-03, p. 198.]) <fig-arapi>

La p. 198 riporta che il predittore rileva il 100% dei fallimenti con entrambe le mani, in media 1,96 s prima. Il dato riguarda la sensibilità: senza il numero di falsi allarmi non dice quanto il sistema sia utilizzabile, perché un rivelatore sempre attivo avrebbe anch'esso sensibilità del 100%.

#ill("e-bimano", 100%, [Predizione con rete ricorrente, ripresa bimanuale e tipi di scorrimento (centrale e laterale) per presa dall'alto e laterale. Fonte 04-03, p. 202.]) <fig-bimano>

Nel lavoro successivo (@fig-bimano) la rete prevede anche la *direzione* dello scorrimento e innesca la primitiva di ripresa con il secondo braccio. Sono provati anticipi di 1, 2 e 3 s: più è lungo più tempo resta per reagire, ma meno informativo è il segnale. Addestrata su sole sfere e cilindri, su 12 oggetti comuni indica la direzione corretta nel 75% dei casi e recupera la presa nell'85%. Le pp. 203–205 illustrano successi e fallimenti: fra questi ultimi compaiono prese dall'alto e laterali in cui una persona manipola l'oggetto per provocare la caduta.

== Laboratorio del 10 novembre <sec-lab-10>
#fonte("Appunti_Utili/04a_Optical_Flow: README, main.py, horn_schunck.py, lucas_kanade.py, draw_utils.py, video forniti e cartella da-completare. Teoria: 04-01, pp. 44–79.")

*Obiettivo.* Implementare e confrontare Horn–Schunck (denso) e Lucas–Kanade (sparso) sugli stessi video, uno di traffico (`slow_traffic_small.mp4`) e uno di perni TacTip in espansione (`tactip_pin_expansion.mp4`).

*Strumenti e ingressi.* Python con NumPy e OpenCV. `main.py` legge il video, ridimensiona (580 × 360 predefinito), converte in grigio e visualizza tre finestre: frecce, modulo, divergenza. Da tastiera si cambiano i parametri. La cartella `da-completare` contiene le versioni con parti da scrivere.

*Horn–Schunck nel codice.* Immagini in $[0,1]$; `compute_gradients` realizza @cubo estendendo il bordo; `compute_local_mean` usa i pesi 1/6 e 1/12 con zeri fuori dall'immagine; `compute_flow` itera @hsiter con $a="0,5"$ e 50 passi, con inizializzazione opzionale dal fotogramma precedente. Si noti che gli zeri esterni sono una condizione al bordo diversa da quella naturale $partial u\/partial nu=0$: riducono il flusso vicino alla cornice.

*Lucas–Kanade nel codice.* `detect_corners` usa il criterio di Shi–Tomasi (massimo 120 punti, qualità 0,3, distanza 7, blocco 7), cioè seleziona punti in cui $lambda_min$ è grande. `compute_flow` chiama la versione piramidale di OpenCV (finestra 15, livello massimo 2). `compute_flow_scratch` calcola $M$, scarta i punti con $lambda_min<=10^(-4) dot 15^2$, risolve il sistema 2 × 2 con l'inversa esplicita e itera fino a 10 volte ricalcolando $E_t$ nella posizione spostata per interpolazione bilineare. Con una sola iterazione è esattamente la formula @lk.

*Procedura.* Eseguire `python main.py video.mp4 --method hs` e `--method lk`; variare $alpha$ e iterazioni, poi qualità, finestra e livelli piramidali; confrontare vettori, modulo e divergenza. Le frecce sono scalate e la mappa del modulo è normalizzata immagine per immagine, quindi i colori non sono valori assoluti.

*Prova riprodotta in questa revisione (dati costruiti).* Due immagini 64 × 64 nere con un quadrato bianco 9 × 9 (righe e colonne 28–36), spostato nella seconda di un pixel verso destra. Esecuzione delle funzioni del laboratorio senza rilevazione automatica dei punti:

#table(columns:(1.1fr,1.5fr,1.5fr),table.header([Punto $(x,y)$],[LK, un passo],[LK, fino a 10 passi]),
[centro (32; 32)],[(1; 0)],[(1; 0)],
[angolo (28; 28)],[(0,996; 0,063)],[(0,99999; 0,00025)],
[sfondo (14; 14)],[scartato],[scartato])

Il centro è uniforme ma la finestra 15 × 15 contiene tutti i bordi del quadrato; quella sullo sfondo è tutta nera. Horn–Schunck con $a="0,5"$ e 50 passi dà al centro circa $(0","707; 0)$ pixel: un valore che arriva dalla regolarizzazione ed è ancora lontano da quello vero.

*Due difetti del codice da conoscere.* La funzione `compute_divergence` usa $(u_(j+2)-u_(j-2))\/2$: la distanza fra i due campioni è 4 pixel, quindi il divisore corretto è 4 e il risultato è doppio. La verifica con $u=x$, $v=y$ restituisce 4 invece di 2. La funzione `draw_sparse_divergence` colora secondo $u+v$, lo spostamento sommato, che non è una divergenza: una traslazione pura appare come espansione. Per usare queste mappe con @div o @casr vanno corrette.

*Errori e limiti.* Compressione video, variazioni di luminosità e spostamenti grandi violano le ipotesi. I video forniti non hanno un campo vero noto, quindi il confronto è qualitativo. L'interfaccia grafica non è stata eseguita in questa revisione; sono state provate le funzioni di calcolo.

*Domanda tipica.* Perché sul TacTip il metodo sparso è naturale? I perni sono punti ad alto contrasto, ottimi per LK; lo sfondo uniforme non dà informazione, e HS lo riempirebbe per regolarità.

== Preparazione all'esame orale

=== Che cosa saper esporre, ricostruire e disegnare

Concetti: intrinseco ed estrinseco, GelSight e TacTip, campo di moto e flusso ottico, costanza di luminosità, apertura, regolarità globale e costanza locale, divergenza, CASR, fusione sensoriale, riflessi. Formule: @flusso, @apertura, @hs, @el, @hsiter, @lk, @lkpeso, @div, @kalman, @mpc. Dimostrazioni: vincolo da Taylor, Eulero–Lagrange di HS, equazioni normali di LK, semidefinitezza di $M$, divergenza e area, guadagno di Kalman. Figure: retta di vincolo, cubo dei campioni, finestra con bordi paralleli, palo del barbiere, anello predizione–correzione.

=== Percorso alla lavagna

Si parta da $E$ costante lungo la traiettoria e si arrivi a @flusso. Si disegni la retta nel piano $(u,v)$ e si spieghi l'apertura. Si distinguano poi le due chiusure: per HS si scriva il funzionale, le equazioni di Eulero–Lagrange e l'iterazione; per LK il sistema sovradeterminato, le equazioni normali e gli autovalori. Si chiuda con l'uso: divergenza, area e cedevolezza.

=== Errori concettuali frequenti

- Confondere $E_t$ con $d E\/d t$: la seconda è nulla per ipotesi, la prima no.
- Dire che il flusso normale è il moto vero: è la soluzione di norma minima.
- Credere che in una zona uniforme HS misuri il moto.
- Dire che più pixel risolvono sempre l'apertura: servono gradienti di direzioni diverse.
- Usare $d A\/d t$ come $d A\/d F$ senza dividere per $d F\/d t$.
- Identificare il peso tattile $w_T$ con il guadagno di Kalman.

=== Domande introduttive e di comprensione

*Che cos'è il flusso ottico e in che cosa differisce dal campo di moto?* Il campo di moto è la proiezione delle velocità reali; il flusso è la velocità apparente dei motivi di luminosità. Coincidono quando la luminosità di ciascun punto è conservata e c'è tessitura sufficiente. Una sfera liscia rotante o una luce mobile li separano.

*Perché il problema è mal posto?* Ogni pixel dà un'equazione scalare per due incognite: si determina solo la componente lungo il gradiente. Occorre un'ipotesi aggiuntiva. *Domanda successiva: e se il gradiente è nullo?* Non si ha alcuna informazione locale.

*A che cosa servono i marcatori in GelSight, se la stereometria dà già la forma?* La mappa di altezza descrive lo spostamento normale; lo scorrimento e la torsione richiedono punti materiali riconoscibili sulla membrana.

=== Domande matematiche e di confronto

*Derivi le equazioni di Horn–Schunck.* Si scrive il funzionale con residuo di luminosità e penalità sui gradienti, si applica Eulero–Lagrange a $u$ e $v$, si discretizza il laplaciano come differenza fra media e valore centrale e si risolve il sistema 2 × 2 in ogni pixel, ottenendo l'iterazione. *Che ruolo ha il parametro di regolarizzazione?* Bilancia dati e regolarità; conta dove il gradiente è piccolo; troppo grande cancella le discontinuità.

*Quando Lucas–Kanade fallisce, e come lo si vede dalla matrice?* Finestra uniforme: due autovalori nulli. Bordo rettilineo: uno nullo. Spostamento grande o moti diversi nella finestra: $M$ può essere ben condizionata ma il modello è falso, e lo rivelano i residui.

*Confronti i due metodi.* HS è globale, denso, iterativo, sfuma i confini; LK è locale, di solito sparso, economico, indeterminato nelle zone povere. Entrambi usano la stessa linearizzazione e ne condividono il limite sui piccoli spostamenti.

=== Domande applicative, di approfondimento e trasversali

*Come stimerebbe la cedevolezza con un sensore ottico?* Premo con forza crescente misurata, calcolo il flusso, ne ricavo la divergenza o l'area, sincronizzo con la forza e calcolo $d A\/d F$; taro contro provini di rigidezza nota. *Quali errori?* Forza non monotona, velocità diverse in materiali viscoelastici, soglia del contorno, divergenza calcolata male.

*Che cosa insegna il palo del barbiere tattile per un robot?* Che il flusso tattile su creste dà la sola componente normale: un controllore deve fonderlo con la cinematica. La stessa ambiguità può essere sfruttata per guidare un utente.

*Perché non basta un'alta percentuale di rilevazione dei fallimenti?* Mancano i falsi positivi e il costo delle riprese inutili.

*Domanda trasversale: che cosa hanno in comune la taratura multiasse, Lucas–Kanade e il filtro di Kalman?* Sono stime che pesano informazioni ridondanti: minimi quadrati sulle prove, sui pixel, e ricorsivamente nel tempo con pesi dati dalle varianze. In tutti il condizionamento, cioè la ricchezza dei dati, fissa l'affidabilità.

#ripasso

*Perché cento pixel possono non bastare?* Con gradienti paralleli il rango resta uno.

*Quando un'area che cresce non misura la cedevolezza?* Quando non si sa come varia il carico.

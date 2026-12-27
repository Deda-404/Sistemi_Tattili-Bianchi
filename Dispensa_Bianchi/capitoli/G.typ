#import "../stile.typ": *
#pagebreak(weak: true)
= Teleoperazione bilaterale e stabilità <cap-G>

Il capitolo risponde a una domanda: come si può far sentire a un operatore un ambiente lontano senza che il sistema diventi instabile? Si parte dalle architetture di comando, si passa all'analisi di un anello con ambiente noto (Nyquist e margini), poi all'energia e alle reti a due porte, che permettono di garantire la stabilità per operatori e ambienti non noti.

== Chi chiude l'anello? <sec-tele-anello>
#fonte("08_Bianchi_Telerobotics_part_1.pdf · orig. e loc. 1–12. Niemeyer e altri, Springer Handbook of Robotics, 2016; Bianchi, 2016.")

La telerobotica è «robotica a distanza» (dal greco _tele_) con l'uomo nell'anello: una barriera separa l'utente dall'ambiente e si supera comandando un robot. La barriera può essere pericolo (impianti chimici o nucleari), costo di accesso (spazio), scala (micromanipolazione, chirurgia mininvasiva, amplificazione di potenza) o ambiente ostile (fondali).

#ill("anello", 92%, [Postazione operatore, barriera e postazione remota; _master_ e _slave_. Fonte 08, p. 6.]) <fig-anello>

Nella @fig-anello l'operatore impugna il dispositivo locale (_master_) e riceve informazioni visive, acustiche e aptiche; il canale trasporta il comando al robot remoto (_slave_), che agisce sull'ambiente e rimanda misure. La teleoperazione è *bilaterale* quando l'informazione meccanica torna all'operatore: non è soltanto un indicatore, perché la forza restituita muove la mano e quindi modifica il comando successivo. L'anello è chiuso anche attraverso il corpo umano. Lo stesso dispositivo può agire su un ambiente virtuale: nella definizione di p. 7 un dispositivo aptico ha sensori, attuatori e controllo per rilevare l'interazione e restituirla come stimolo.

I dispositivi *cinestetici* sono manipolatori: catene di membri (_link_) e giunti che applicano forze per guidare o impedire il moto; una sensazione cutanea arriva comunque dall'impugnatura. In una catena *seriale* una sola successione di membri collega le estremità; in una *parallela* esistono anelli chiusi. Il tipo a *impedenza* misura il moto e genera forza: la p. 11 scrive
$ Z_x (s)=F(s)/X(s) , $
e richiede attuazione in forza, retroazionabilità (_backdrivability_), basso attrito e bassa inerzia. Il tipo duale, ad ammettenza, misura la forza e impone il moto (complemento).

#nota("Due convenzioni di impedenza")[Qui $Z_x=F\/X$ ha unità N/m. Nelle reti a due porte si usa $Z=F\/V$, in N s/m. Con condizioni iniziali nulle $V=s X$, quindi $Z_x=s Z$. Una molla $k$ ha $Z_x=k$ e $Z=k\/s$; uno smorzatore $b$ ha $Z_x=s b$ e $Z=b$. Controllare sempre quale variabile di moto compare.]

== Come distribuire il controllo fra uomo e robot? <sec-tele-arch>
#fonte("08 · orig. e loc. 13–27. Hayward e Maclean, 2007; Abbott e altri, 2007; Ferrell e Sheridan, 1967; Hirzinger e altri, 1992.")

L'ideale è un utensile legato alla mano da un'asta senza massa e infinitamente rigida: toccare a distanza equivarrebbe a impugnare l'utensile. La *telepresenza* è la sensazione di essere sul posto; la *trasparenza* è la sua controparte meccanica, cioè la fedeltà con cui le relazioni forza–moto arrivano all'operatore.

#ill("g-architetture", 82%, [Dal controllo diretto al controllo supervisivo: l'autonomia del teleoperatore cresce da sinistra a destra. Fonte 08, p. 15.]) <fig-g-arch>

- Nel *controllo diretto* non c'è autonomia: tutto il moto dello slave è comandato dal master, con comando unilaterale oppure bilaterale.
- Nel *controllo condiviso* il moto nasce dalla combinazione di comandi dell'utente e retroazione sensoriale locale o ausili: il robot può correggere comandi, regolare sotto-compiti, sovrapporre moti autonomi. È utile con ritardi grandi (l'operatore dà comandi di alto livello, lo slave rifinisce con i sensori di bordo) e in chirurgia per compensare il moto fisiologico.
- Nel *controllo supervisivo* l'operatore assegna compiti e sorveglia; il robot chiude localmente gli anelli di basso livello e si scambiano stato, aggiornamenti del modello e dati di compito.

Un *vincolo virtuale* (_virtual fixture_) è una guida programmabile, visiva o aptica, che vincola o indirizza il moto come un righello: rende il disegno di una linea più rapido, diritto e meno faticoso.

=== Programmazione mediante telesensori

Con ritardi di secondi (missioni spaziali, esperimento ROTEX) la retroazione diretta non è praticabile. L'operatore interagisce con un *gemello predittivo* del sistema remoto, non con il robot.

#ill("g-telesensore", 100%, [Anello predittivo in simulazione (in alto), base comune del modello del mondo (al centro) e anello reale con autonomia locale (in basso). Fonte 08, p. 22.]) <fig-g-tsp>

Nella @fig-g-tsp le due catene hanno la stessa struttura: controllore, robot, sensori, ambiente. La simulazione differisce in due punti. Il ritardo di comunicazione *non* è riprodotto, per cui anticipa il sistema reale; variabili interne non misurabili nel reale vi possono essere visualizzate. Il collegamento passa per una base di dati del modello: fornisce conoscenza _a priori_ per l'esecuzione remota e riceve conoscenza _a posteriori_ per correggere il mondo simulato. Servono un simulatore accurato, che simuli anche la percezione, e un'interfaccia per definire compiti, scegliere sensori e algoritmi e fare il debug. Il limite è ovvio: se il modello è sbagliato, l'operatore programma per un mondo che non esiste. Questa impostazione, detta anche teleoperazione mediata da modello, è l'antenata dei gemelli digitali (p. 26).

Gli obiettivi del controllo diretto bilaterale, sul quale si concentra il resto, sono due: *trasparenza* e *stabilità*.

== Perché un contatto rigido può far rimbalzare il robot? <sec-tele-loop>
#fonte("08 · orig. e loc. 28–42 e 48.")

La trasparenza ideale richiede che all'operatore arrivi la stessa relazione forza–moto dell'ambiente,
$ F_h=F_e, quad V_h=V_e quad => quad Z_t=F_h/V_h=F_e/V_e=Z_e . $
L'instabilità si presenta come vibrazione, rimbalzo o divergenza.

#ill("g-rimbalzo", 100%, [Rimbalzo al contatto: la forza arriva in ritardo, l'operatore corregge troppo, il robot si stacca e urta di nuovo. Fonte 08, p. 48.]) <fig-g-rimbalzo>

Nella @fig-g-rimbalzo il ciclo è: urto, forza riflessa, reazione ritardata, sovracorrezione, nuovo urto. La causa non è il ritardo da solo, ma ritardo unito a guadagno d'anello alto e smorzamento insufficiente. La commutazione contatto–distacco è non lineare e amplifica il fenomeno; la sua origine si studia però nella dinamica linearizzata *durante* il contatto (p. 79).

=== L'anello linearizzato

#ill("g-blocchi", 68%, [$G_1$ trasmette il moto, $G_2$ la forza; $Z_e$ è l'ambiente, $Z_h$ l'operatore. Fonte 08, p. 38.]) <fig-g-blocchi>

Con impedenze riferite alla posizione, la @fig-g-blocchi dà
$ X_e=G_1 X_h, quad F_e=Z_e X_e, quad F_h=G_2 F_e, quad X_h=X_"ref"-Z_h^(-1) F_h . $ <loop>
Sostituendo a ritroso, $X_h=X_"ref"-Z_h^(-1) G_2 Z_e X_e$ e quindi $X_e=G_1 X_"ref"-G_1 Z_h^(-1) G_2 Z_e X_e$. Raccogliendo $X_e$,
$ G_L=G_1 G_2 Z_e/Z_h, quad X_e/X_"ref"=G_1/(1+G_L) . $ <gl>
La stabilità è decisa dagli zeri di $1+G_L$: il sistema è stabile ingresso limitato–uscita limitata (BIBO) se e solo se tutti i poli della funzione ad anello chiuso hanno $"Re"(p_i)<0$. Un ambiente rigido ($Z_e$ grande) alza il guadagno d'anello; una presa ferma ($Z_h$ grande) lo abbassa.

== Come si legge il criterio di Nyquist? <sec-tele-nyquist>
#fonte("08 · orig. e loc. 43–47.")

Il diagramma completo è la curva di $G_L (j omega)$ per $omega$ da $-infinity$ a $+infinity$; con coefficienti reali il ramo negativo è il coniugato del positivo, simmetrico rispetto all'asse reale. *Se l'anello aperto è stabile*, l'anello chiuso è stabile se e solo se la curva non circonda il punto $-1$ e non vi passa. Con poli instabili in anello aperto il criterio va usato nella forma generale, con il conteggio dei giri.

#ill("nyquist", 100%, [Margine di guadagno (a sinistra, attraversamento del semiasse reale negativo) e margine di fase (a destra, punto di modulo unitario). Assi: parte reale e immaginaria. Fonte 08, p. 45.]) <fig-nyquist>

Il *margine di guadagno* è il massimo fattore di aumento del guadagno che conserva la stabilità; il *margine di fase* il massimo ritardo di fase aggiuntivo. Con $omega_pi$ tale che $arg G_L=-pi$ e $omega_c$ tale che $abs(G_L)=1$,
$ "GM"=1/abs(G_L (j omega_pi)), quad "PM"=pi+arg G_L (j omega_c) . $ <margini>

=== Esempio delle slide: effetto del guadagno

Per $G(s)=10 K\/(s^3+6 s^2+11 s+6)=10 K\/((s+1)(s+2)(s+3))$, ponendo $s=j omega$ il denominatore è $(6-6 omega^2)+j omega (11-omega^2)$. La parte immaginaria si annulla per $omega_pi=sqrt(11)$ rad/s, dove la parte reale vale $6-66=-60$: $G=-K\/6$. Dunque $"GM"=6\/K$; per $K=1$ sono 15,56 dB, il valore scritto nella figura. A $omega=1$ il denominatore è $10j$, per cui $G=-j K$: con $K=1$ il modulo è unitario e $"PM"=90 degree$. Il criterio di Routh su $s^3+6s^2+11s+(6+10K)$ conferma: stabile se e solo se $6 dot 11>6+10K$, cioè $K<6$.

#ill("g-guadagno", 88%, [Due guadagni a confronto; la curva più grande circonda $-1$. Fonte 08, p. 46.]) <fig-g-guadagno>

#nota("Etichetta della legenda")[La legenda scrive $K=10$ e $K=100$, ma le ampiezze delle curve ($G(0) approx "1,7"$ e 16,7) corrispondono a numeratori 10 e 100: con la formula soprastante sono $K=1$ (stabile) e $K=10$ (instabile, attraversamento in $-"1,67"$).]

=== Il ritardo puro

Un ritardo $T$ ha trasferimento $e^(-s T)$ e
$ e^(-j omega T)=cos(omega T)-j sin(omega T), quad abs(e^(-j omega T))=1, quad arg=-omega T . $
Non cambia il modulo, ruota ogni punto in senso orario di un angolo proporzionale alla frequenza. Se c'è un solo attraversamento unitario, il massimo ritardo è
$ T_max="PM"/omega_c quad ("PM in radianti") . $ <tmax>
Per l'esempio con $K=1$: $T_max=(pi\/2)\/1 approx "1,57"$ s. La figura di p. 47 confronta $T=0$ con $T=2$ s, che supera la soglia: la curva si avvolge a spirale e circonda $-1$.

#ill("g-ritardo", 90%, [$G(s)=10 e^(-s T)\/((s+1)(s+2)(s+3))$ per $T=0$ (blu) e $T=2$ s (arancio). Fonte 08, p. 47.]) <fig-g-ritardo>

Nella teleoperazione andata e ritorno stanno in serie: il ritardo che conta nell'anello è la somma $T_1+T_2$.

=== Esempio costruito: rigidezza e ritardo ammissibile <sec-tele-esempio>

Siano $G_1=e^(-s T_1)$, $G_2=e^(-s T_2)$, $Z_e=k_e$ e operatore con dispositivo $Z_h=m s^2+b s+k_h$, con $m=1$ kg, $b=20$ N s/m, $k_h=100$ N/m. Allora $G_L=k_e e^(-s (T_1+T_2))\/(s+10)^2$. La condizione $abs(G_L)=1$ dà $omega_c^2+100=k_e$; la fase senza ritardo è $-2 arctan(omega_c\/10)$.

#figure(table(columns:(1fr,1fr,1fr,1.2fr),
table.header([$k_e$, N/m],[$omega_c$, rad/s],[PM],[$(T_1+T_2)_max$]),
[50],[—],[—],[qualsiasi],
[200],[10],[90°],[157 ms],
[1000],[30],[36,9°],[21,4 ms],
[5000],[70],[16,3°],[4,1 ms]),
caption:[Ritardo totale massimo al crescere della rigidezza dell'ambiente (dati costruiti).]) <tab-g-ritardo>

Con $k_e=50$ il modulo è sempre minore di uno e nessun ritardo destabilizza. Moltiplicando la rigidezza il ritardo tollerato crolla da centinaia a pochi millisecondi: è il «guadagno d'anello molto alto» di p. 72, in numeri.

== Che cosa fa il ritardo alla percezione? <sec-tele-percezione>
#fonte("08 · orig. e loc. 49. Colonnese e altri, IEEE Transactions on Haptics, 2015.")

Il ritardo degrada sia la stabilità sia la trasparenza. Strategie basate sulla passività possono conservare la stabilità anche con ritardi lunghi, pagando inevitabilmente in trasparenza. La slide indica che sotto circa 30 ms l'influenza sulla rigidezza percepita è limitata, per interazione continua con ambienti elastici, e che i sistemi sperimentali puntano a ritardi di andata e ritorno sotto 20–50 ms. Sono indicazioni percettive e di progetto: non sono soglie di stabilità, che dipendono da $Z_e$ e $Z_h$ come mostra @tab-g-ritardo.

== Che cosa garantisce la passività? <sec-tele-passivita>
#fonte("08 · orig. e loc. 50–55 e 91. 08a, pp. 1.")

Nyquist richiede di conoscere $Z_h$ e $Z_e$. La passività ragiona invece sull'energia e non richiede un modello esplicito dell'ambiente. Si sceglie una porta con variabili di ingresso $bold(u)$ e uscita $bold(y)$ e si chiama potenza il prodotto $P=bold(u)^T bold(y)$; ha significato fisico solo se le due grandezze sono forza e velocità *nello stesso punto e lungo gli stessi assi*. Con energia immagazzinata $E>=0$ e potenza dissipata $P_"diss">=0$,
$ P=(dif E)/(dif t)+P_"diss" quad => quad integral_0^T bold(u)^T bold(y) thin dif t=E(T)-E(0)+integral_0^T P_"diss" dif t>=-E(0) . $ <passiva>
La potenza entrante si può solo immagazzinare o dissipare: nessun termine la crea. La potenza istantanea può essere negativa (il sistema restituisce energia); è l'integrale a essere limitato.

#ill("g-molla", 100%, [La molla restituisce al più l'energia immagazzinata: con $E(0)=10$ J sono ammessi 2, 5 o 10 J, non 15. Fonte 08, p. 53.]) <fig-g-molla>

*Verifica con la molla.* $F=k x$, $P=k x dot(x)$, $integral_0^T P dif t=k (x(T)^2-x(0)^2)\/2>=-k x(0)^2\/2$. Con $k=1000$ N/m, 10 J corrispondono a una compressione di $sqrt(20\/1000) approx "0,141"$ m.

*Proprietà usate (pp. 54–55).* La connessione di due sistemi passivi è passiva, e la retroazione di due sistemi passivi è stabile. La dimostrazione della prima è una somma: nell'interconnessione le potenze interne si scambiano con segni opposti e si cancellano, e restano le due disuguaglianze di energia. La passività è condizione *sufficiente, non necessaria, e conservativa*: molti anelli stabili non sono passivi. «Stabile» va inteso nel senso di segnali limitati; la convergenza asintotica richiede ipotesi ulteriori, per esempio dissipazione stretta.

*Perché il caso peggiore è senza operatore.* Lo slave tocca ambienti passivi (senza motori). Dall'altro lato c'è il braccio umano, modellabile come massa–molla–smorzatore: una presa ferma aumenta $Z_h$, riduce $G_L$ e stabilizza. Per un'interfaccia a impedenza la situazione peggiore è quindi il dispositivo lasciato libero. Se il teleoperatore è passivo, resta stabile con ogni terminazione passiva, con o senza utente.

== Come si accoppiano spazi di lavoro diversi? <sec-tele-mapping>
#fonte("08 · orig. e loc. 56–65.")

=== Meccanismi simili: giunto per giunto

Con indici $m,s$ per master e slave, $d$ per il riferimento desiderato e un offset memorizzato all'aggancio,
$ bold(q)_(s d)=bold(q)_m+bold(q)_"off", quad bold(q)_(m d)=bold(q)_s-bold(q)_"off", quad bold(q)_"off"=bold(q)_s-bold(q)_m . $ <giunti>
L'offset evita che al collegamento i robot scattino per raggiungere configurazioni diverse.

=== Meccanismi diversi: punta per punta

Quando il confronto giunto per giunto non ha senso si accoppiano le estremità:
$ bold(x)_(s d)=mu bold(x)_m+bold(x)_"off", quad bold(x)_(m d)=(bold(x)_s-bold(x)_"off")/mu, \ bold(R)_(s d)=bold(R)_m bold(R)_"off", quad bold(R)_(m d)=bold(R)_s bold(R)_"off"^T, quad bold(R)_"off"=bold(R)_m^T bold(R)_s . $ <scala>
Le due relazioni di orientamento sono inverse coerenti: $bold(R)_(s d) bold(R)_"off"^T=bold(R)_m$. La trasposta basta perché le rotazioni sono ortogonali; l'ordine dei prodotti conta. Il fattore $mu$ scala la traslazione per far corrispondere al meglio i volumi di lavoro o per il comfort; *l'orientamento non si scala* (moltiplicare una matrice di rotazione non dà una rotazione).

Il disaccoppiamento temporaneo (_clutching_) permette di ricentrare il master a slave fermo. Al nuovo aggancio si ricalcola $bold(x)_"off"=bold(x)_s-mu bold(x)_m$: senza questo passo lo slave salterebbe di $mu$ volte lo spostamento del master.

=== Quale scala di forza?

Se la forza mostrata è $F_h=lambda F_e$, il moto è $x_s=mu x_m$ (offset costante) e l'ambiente è $F_e=k_e x_s$, l'operatore percepisce
$ F_h/x_m=lambda mu k_e . $
Per conservare rigidezza e smorzamento occorre $lambda=1\/mu$. La slide parla di una scala di forza «equivalente» per non distorcere l'ambiente: va intesa in questo senso. La conservazione della potenza $F_h dot(x)_m=F_e dot(x)_s$ richiede invece $lambda=mu$. Le due condizioni coincidono solo per $mu=1$: con scale diverse da uno un teleoperatore che conserva la rigidezza apparente scambia potenza. In micromanipolazione ($mu="0,1"$) conservare la rigidezza richiede $lambda=10$, conservare la potenza $lambda="0,1"$.

== Posizione–posizione <sec-tele-pp>
#fonte("08 · orig. e loc. 66–69.")

Entrambi i robot inseguono il riferimento dell'altro con un controllore proporzionale–derivativo (PD):
$ bold(F)_m=-bold(K)_m (bold(x)_m-bold(x)_(m d))-bold(B)_m (dot(bold(x))_m-dot(bold(x))_(m d)), \ bold(F)_s=-bold(K)_s (bold(x)_s-bold(x)_(s d))-bold(B)_s (dot(bold(x))_s-dot(bold(x))_(s d)) . $ <pp>
Con $mu=1$, gli errori sono $bold(e)_m=bold(x)_m-bold(x)_s+bold(x)_"off"=-bold(e)_s$. Se $K_m=K_s=K$ e $B_m=B_s=B$ segue $bold(F)_m=-bold(F)_s$: le due forze hanno uguale modulo e *verso opposto* (la slide dice «le stesse»). È una molla con smorzatore tesa fra le punte.

#ill("g-mollasmorz", 66%, [Accoppiamento posizione–posizione come molla $K$ e smorzatore $B$ fra le estremità. Fonte 08, p. 68.]) <fig-g-pp>

L'utente sente le forze del controllore dello slave, *comprese la sua inerzia e il suo attrito*, anche nel moto libero. Con guadagni diversi le forze sono scalate o distorte. Se lo slave non è retroazionabile l'ambiente non riesce a spostarlo, l'errore non cresce e la forza esterna può restare nascosta: si rimedia con un controllo di forza locale o passando a posizione–forza. L'architettura è in genere stabile.

== Posizione–forza <sec-tele-pf>
#fonte("08 · orig. e loc. 70–72.")

Un sensore di forza sulla punta dello slave fornisce direttamente il segnale al master, mentre lo slave resta in PD:
$ bold(F)_m=bold(F)_"sensor", quad bold(F)_s=-bold(K)_s (bold(x)_s-bold(x)_(s d))-bold(B)_s (dot(bold(x))_s-dot(bold(x))_(s d)) . $
Il segno di $bold(F)_"sensor"$ va scelto in modo che il master si opponga alla penetrazione. L'operatore sente solo le forze fra slave e ambiente, con una percezione più chiara, ma la stabilità peggiora: l'anello passa da moto del master a moto dello slave, forza ambientale, forza del master, con il ritardo dell'inseguimento, quello di comunicazione e un guadagno molto alto quando l'ambiente è rigido.

== Trasparenza e matrice ibrida <sec-tele-ibrida>
#fonte("08 · orig. e loc. 73–87. Lawrence, IEEE Transactions on Robotics and Automation, 1993; Hashtrudi-Zaad e Salcudean, IJRR, 2001.")

Una funzione di trasparenza è definita solo se l'intero sistema, operatore e compito compresi, è stabile. Condizione necessaria per una buona trasparenza complessiva è che il comportamento linearizzato in contatto abbia buone proprietà: si lavora quindi con le trasformate di Laplace. La rete a due porte ha al lato operatore $(F_h,V_h)$ e al lato ambiente $(F_e,V_e)$, con
$ vec(F_h,V_h)=mat(H_11,H_12;H_21,H_22) vec(V_e,-F_e) , $ <ibrida>
cioè $F_h=H_11 V_e-H_12 F_e$ e $V_h=H_21 V_e-H_22 F_e$. Ogni parametro si legge annullando un ingresso.

#figure(table(columns:(.5fr,1fr,.8fr,2fr),
table.header([],[Definizione],[Unità],[Significato]),
[$H_11$],[$F_h\/V_e$, con $F_e=0$],[N s/m],[accoppiamento indesiderato: forza sentita muovendosi senza contatto],
[$H_12$],[$-F_h\/F_e$, con $V_e=0$],[—],[canale principale di riflessione della forza],
[$H_21$],[$V_h\/V_e$, con $F_e=0$],[—],[trasmissione del moto],
[$H_22$],[$-V_h\/F_e$, con $V_e=0$],[m/(N s)],[moto del lato operatore prodotto direttamente dalla forza ambientale]),
caption:[Parametri ibridi (pp. 82–87).]) <tab-h>

== Qual è l'impedenza che l'operatore sente? <sec-tele-zt>
#fonte("08 · orig. e loc. 88–90.")

Terminando con $F_e=Z_e V_e$, @ibrida diventa
$ F_h=(H_11-H_12 Z_e) V_e, quad V_h=(H_21-H_22 Z_e) V_e . $
Se il secondo operatore è invertibile si ricava $V_e$ e si sostituisce:
$ F_h=Z_t V_h, quad Z_t=(H_11-H_12 Z_e)(H_21-H_22 Z_e)^(-1) . $ <zt>
*Condizioni di trasparenza perfetta.* In una dimensione, imporre $Z_t=Z_e$ per ogni $Z_e$ significa $H_11-H_12 Z_e=H_21 Z_e-H_22 Z_e^2$ come identità in $Z_e$: uguagliando i coefficienti,
$ H_11=0, quad H_22=0, quad H_21=-H_12!=0 . $
Sono necessarie e sufficienti per l'uguaglianza delle impedenze. Si noti che $H_21=-H_12=c$ con $c!=1$ darebbe ancora $Z_t=Z_e$, ma con $F_h=c F_e$ e $V_h=c V_e$: per avere anche le stesse forze e velocità serve $H_21=1$, $H_12=-1$.

#nota("Ordine dei prodotti")[La p. 88 scrive $H_21 Z_e=Z_e (-H_12)$. Da @zt con diagonali nulle si ha invece $Z_t=-H_12 Z_e H_21^(-1)$, e $Z_t=Z_e$ equivale a $-H_12 Z_e=Z_e H_21$. Le due scritture coincidono nel caso scalare; per matrici sono diverse. È corretta quella derivata qui.]

I quattro parametri dipendono dalle dinamiche di master e slave, dal canale e dall'architettura di controllo: progettare un teleoperatore trasparente significa modellarli.

== Le quattro rappresentazioni di immittenza <sec-tele-immittenza>
#fonte("08 · orig. e loc. 92–95. Hashtrudi-Zaad e Salcudean, 2001; Lawrence, 1993.")

#ill("porte", 100%, [Rete master–canale–slave con sorgenti esogene e impedenze di operatore e ambiente. Fonte 08, p. 92.]) <fig-porte>

Le terminazioni di @fig-porte sono
$ F_h=F_h^*-Z_h V_h, quad F_e=F_e^*+Z_e V_e , $
con $F_h^*$ e $F_e^*$ forze generate attivamente. Impedenza $Z$, ammettenza $Y$, ibrida $H$ e inversa-ibrida $G$ (l'insieme delle «immittenze») scelgono in modi diversi ingressi $bold(I)$ e uscite $bold(O)$:
$ vec(F_h,F_e)=Z vec(V_h,-V_e), quad vec(V_h,-V_e)=Y vec(F_h,F_e), $ <imm>
$ vec(F_h,-V_e)=mat(h_11,h_12;h_21,h_22) vec(V_h,F_e), quad vec(V_h,F_e)=G vec(F_h,-V_e) . $ <ibridabis>
In tutte vale $bold(O)^T bold(I)=F_h V_h-F_e V_e$, la potenza istantanea netta che entra nella rete: il segno meno di $V_e$ rende positiva la potenza *entrante* anche alla porta remota. $Y=Z^(-1)$ e $G=H^(-1)$ quando le inverse esistono.

=== Legame fra le due matrici ibride (derivazione aggiunta)

La matrice maiuscola di @ibrida e la minuscola di @ibridabis hanno variabili indipendenti diverse: non si copiano gli elementi. Dalla seconda riga di @ibrida, $V_e=(V_h+H_22 F_e)\/H_21$; sostituendo nella prima,
$ h_11=H_11/H_21, quad h_12=(H_11 H_22-H_12 H_21)/H_21, quad h_21=-1/H_21, quad h_22=-H_22/H_21 . $
*Controllo:* il caso ideale $H_11=H_22=0$, $H_21=1$, $H_12=-1$ dà $h_11=h_22=0$, $h_12=1$, $h_21=-1$, come alle pp. 111–112.

=== Due architetture, calcolate (esempio costruito)

Sia $Z_m=m_m s$, $Z_s=m_s s$ (masse dei due robot) e $C=B+K\/s$ il PD scritto in velocità, scale unitarie, senza ritardi. Per *posizione–posizione*
$ F_h=Z_m V_h+C (V_h-V_e), quad C (V_h-V_e)=Z_s V_e+F_e . $
Ricavando $V_e$ dalla seconda si ottiene
$ h_11=Z_m+(C Z_s)/(C+Z_s), quad h_12=C/(C+Z_s), quad h_21=-C/(C+Z_s), quad h_22=1/(C+Z_s) . $ <h-pp>
Per *posizione–forza* cambia solo il master, $F_h=Z_m V_h+F_e$:
$ h_11=Z_m, quad h_12=1, quad h_21=-C/(C+Z_s), quad h_22=1/(C+Z_s) . $ <h-pf>
Per $C arrow infinity$ entrambe danno $h_12=1$, $h_21=-1$, $h_22=0$; resta $h_11=Z_m+Z_s$ nel primo caso (si sentono le due inerzie) e $h_11=Z_m$ nel secondo (solo quella del master): è il confronto qualitativo delle pp. 69–71, ottenuto con un calcolo.

== Come si scrive la passività di una rete lineare? <sec-tele-pr>
#fonte("08 · orig. e loc. 97–100. 08a, pp. 1–3.")

Si scrive $bold(O)(s)=bold(P)(s) bold(I)(s)$ con variabili coniugate. Passività con energia iniziale nulla:
$ integral_0^T bold(I)^T (t) bold(O)(t) dif t>=0 quad "per ogni" T>=0 "e ogni ingresso." $

=== Potenza media in regime sinusoidale

Per una porta, con fasori di picco, $u=A cos(omega t+alpha)$ e $y=B cos(omega t+beta)$ danno
$ p(t)=(A B)/2 [cos(alpha-beta)+cos(2 omega t+alpha+beta)] . $
Il termine a frequenza doppia ha media nulla: $overline(p)="Re"(hat(u)^* hat(y))\/2$. Con fasori efficaci il fattore $1\/2$ non compare. Per due porte, $hat(bold(O))=bold(P)(j omega) hat(bold(I))$ e $overline(p)="Re"(hat(bold(I))^H bold(P) hat(bold(I)))\/2$. Poiché per uno scalare $"Re" z=(z+z^*)\/2$ e $z^*=hat(bold(I))^H bold(P)^H hat(bold(I))$,
$ overline(p)=1/2 hat(bold(I))^H bold(H)_P hat(bold(I)), quad bold(H)_P=(bold(P)+bold(P)^H)/2=mat("Re" p_11,(p_12+overline(p_21))/2;(p_21+overline(p_12))/2,"Re" p_22) . $ <herm>
La potenza media è non negativa per ogni eccitazione se e solo se $bold(H)_P$ è semidefinita positiva:
$ "Re" p_11>=0, quad "Re" p_22>=0, quad 4 "Re" p_11 "Re" p_22>=abs(p_12+overline(p_21))^2 . $ <prmat>
La parte hermitiana non è la parte reale elemento per elemento. Senza accoppiamento ($p_12=p_21=0$) restano le due condizioni sulle diagonali (p. 100).

== Che cosa significa realtà positiva? <sec-tele-realta>
#fonte("08a_Positive_Realness_Notes.pdf · orig. e loc. 3–6. 08, p. 100.")

Le condizioni su $j omega$ non bastano: servono anche condizioni sui poli. Una funzione reale-razionale $G(s)$ è *reale positiva* (PR) se è analitica in $"Re" s>0$ e $"Re" G(s)>=0$ in tutto quel semipiano. «Positiva reale» non vuol dire che $G$ sia un numero reale positivo. Occorre distinguere il piano $s$, dove stanno i poli, dal piano dei valori $G(s)$, dove si traccia Nyquist.

*Test scalare equivalente* (funzione propria, dopo le cancellazioni): nessun polo in $"Re" s>0$; ogni polo sull'asse immaginario, origine compresa, è semplice con residuo reale e strettamente positivo; $"Re" G(j omega)>=0$ dove $G$ è finita. Per matrici: analiticità, $bold(H)_P (s)$ semidefinita positiva in $"Re" s>0$, poli sull'asse semplici con residuo hermitiano semidefinito positivo. Per parlare di stabilità interna serve inoltre una realizzazione senza modi instabili nascosti.

=== Perché il semipiano aperto?

Con $E(0)=0$ l'energia $W(t)=integral_0^t p$ è non negativa. Per $sigma>0$ si integra per parti con $p=dot(W)$:
$ J_sigma (T)=integral_0^T e^(-2 sigma t) p(t) dif t=e^(-2 sigma T) W(T)+2 sigma integral_0^T e^(-2 sigma t) W(t) dif t>=0 . $ <pesata>
I segnali pesati $u_sigma=e^(-sigma t) u(t)$ hanno trasformata $U_sigma (j omega)=U(sigma+j omega)$. Se il limite esiste e il termine al bordo svanisce, Parseval dà
$ J_sigma=1/(2 pi) integral_(-infinity)^infinity U_sigma^H bold(H)_P (sigma+j omega) U_sigma dif omega>=0 . $ <parseval>
La disuguaglianza energetica controlla così la parte hermitiana lungo ogni retta verticale del semipiano destro. Un integrale non negativo per un solo ingresso *non* dimostra la condizione puntuale: questa viene dal teorema passività–realtà positiva, che richiede tutti gli ingressi. Per $sigma<0$ il secondo termine cambia segno e le trasformate possono non esistere.

=== Perché niente poli a destra, e solo poli semplici sull'asse?

Vicino a un polo $s_0$ di ordine $m$, con $s=s_0+r e^(j theta)$ e coefficiente principale $abs(a) e^(j phi)$,
$ "Re" G approx abs(a)/r^m cos(phi-m theta) . $
Se $"Re" s_0>0$, $theta$ percorre il giro completo e il coseno diventa negativo: contraddizione. Se $s_0=j omega_0$ è ammesso solo il semicerchio $-pi\/2<theta<pi\/2$; per $m>=2$ la fase spazza almeno $2 pi$ e il segno cambia ancora. Per $m=1$, con residuo $R=a+j b$, la parte dominante è $(a cos theta+b sin theta)\/r$: essere non negativa fino agli estremi impone $b=0$ e $a>0$.

#figure(table(columns:(1fr,1.2fr,2.2fr),
table.header([$G(s)$],[Esito],[Motivo]),
[$1\/s$],[PR],[$"Re" G=sigma\/(sigma^2+omega^2)>0$; polo semplice, residuo 1],
[$1\/s^2$],[non PR],[polo doppio],
[$-1\/s$],[non PR],[residuo negativo, benché $"Re" G(j omega)=0$],
[$1\/(s+1)^2$],[stabile ma non PR],[$"Re" G(j omega)=(1-omega^2)\/(1+omega^2)^2<0$ per $abs(omega)>1$]),
caption:[Esempi delle note 08a: la stabilità dei poli non implica la passività.]) <tab-pr>

== Quando è stabile per qualsiasi operatore e ambiente? <sec-tele-llew>
#fonte("08 · orig. e loc. 96 e 101–109.")

Una rete è *assolutamente* (incondizionatamente) *stabile* se resta stabile con ogni operatore e ogni ambiente passivi. Il criterio di *Llewellyn*, per una due-porte lineare scalare, richiede: (1) $p_11$ e $p_22$ reali positive, cioè master e slave passivi quando disaccoppiati (liberi o bloccati); (2) per ogni $omega$
$ eta(omega)=-("Re"(p_12 p_21))/abs(p_12 p_21)+2 ("Re" p_11 "Re" p_22)/abs(p_12 p_21)>=1 . $ <llew>
Con $z=p_12 p_21=abs(z) e^(j phi)$ il primo termine è $-cos phi$. Moltiplicando per $abs(z)$, la condizione diventa $2 "Re" p_11 "Re" p_22>=abs(z)+"Re" z$, che ha senso anche per $z=0$, mentre $eta$ non è definito. Le slide enunciano il criterio senza dimostrarlo: qui è assunto.

*Lettura.* Il primo termine dipende dalla fase dello scambio bidirezionale fra master e slave; il secondo dalla dissipazione disponibile sui due lati, divisa per l'intensità dell'accoppiamento. Più accoppiamento favorisce la trasparenza e riduce il margine; la dissipazione deve compensare l'energia che circola.

- $eta>1$ a ogni frequenza: stabile con margine (la slide dice «robustamente»; se $eta$ è appena sopra uno il margine è però piccolo).
- $eta=1$ a qualche frequenza: formalmente stabile, senza margine.
- $eta<1$ anche a una sola frequenza: _potenzialmente_ instabile, cioè esiste una coppia di terminazioni passive che destabilizza. Non significa che il sistema sia instabile con un operatore dato.

=== Passività contro stabilità assoluta (derivazione aggiunta)

Sviluppando @prmat, $abs(p_12+overline(p_21))^2=abs(p_12)^2+abs(p_21)^2+2 "Re" z$. Poiché $abs(p_12)^2+abs(p_21)^2>=2 abs(z)$, la passività implica $4 d_1 d_2>=2 abs(z)+2 "Re" z$, cioè Llewellyn (con $d_i="Re" p_(i i)$). Il viceversa vale se $abs(p_12)=abs(p_21)$ e fallisce in generale. *Controesempio:* $p_11=p_22=0$, $p_12=10$, $p_21=-"0,1"$. È lo scalamento di forza $lambda=10$ e moto $mu="0,1"$: $z=-1$, $eta=1$, quindi marginalmente stabile; ma $abs(p_12+overline(p_21))^2 approx 98>0$, quindi non passivo. Scalare forza e moto in modo da conservare la rigidezza crea potenza, pur senza destabilizzare terminazioni passive.

=== Posizione–posizione e posizione–forza con Llewellyn (esempio costruito)

Con $m_m="0,2"$ kg, smorzamento del master 2 N s/m, $m_s=1$ kg, $B=40$ N s/m, $K=800$ N/m si inseriscono @h-pp e @h-pf in @llew.

#figure(table(columns:(1.3fr,1fr,1fr,1fr,1fr),
table.header([$omega$, rad/s],[3],[10],[30],[100]),
[$eta$, posizione–posizione],[1,002],[1,020],[1,069],[1,096],
[$eta$, posizione–forza],[1,002],[1,021],[0,866],[0,250]),
caption:[Parametro di stabilità per i due schemi, senza ritardi (dati costruiti).]) <tab-llew>

Posizione–posizione è una rete di masse, molle e smorzatori: passiva, e infatti $eta>=1$. Posizione–forza scende sotto uno alle alte frequenze: esistono terminazioni passive che la destabilizzano. È la versione quantitativa di «meno stabile».

== Trasparenza perfetta: perché è al limite? <sec-tele-perfetta>
#fonte("08 · orig. e loc. 110–112.")

Con $F_e^*=0$ si ha $F_e=Z_e V_e$. La seconda riga di @ibridabis dà $(1+h_22 Z_e) V_e=-h_21 V_h$; nella prima,
$ F_h=(h_11-(h_12 h_21 Z_e)/(1+h_22 Z_e)) V_h quad => quad Z_"to"=F_h/V_h=(h_11+Delta_h Z_e)/(1+h_22 Z_e), \ Delta_h=h_11 h_22-h_12 h_21 . $ <zto>
*Casi limite.* In moto libero ($Z_e=0$) si sente $h_11$; a slave bloccato ($Z_e arrow infinity$) si sente $Delta_h\/h_22$. Per @h-pp quest'ultimo vale $Z_m+C$: la massima rigidezza percepibile in posizione–posizione è il guadagno $K$, qualunque sia il muro.

La trasparenza perfetta, $h_11=h_22=0$, $h_12=1$, $h_21=-1$, dà $Z_"to"=Z_e$. Allora $"Re" p_11="Re" p_22=0$ e $angle(h_12 h_21)=pi$, quindi
$ eta=-cos pi=1 . $
Il teleoperatore è solo *marginalmente* assolutamente stabile: non ha dissipazione, tutta l'energia passa nei termini di accoppiamento. In questo caso $bold(H)_P=0$: la rete è senza perdite, passiva al limite. Da qui il compromesso di p. 112: più trasparenza significa accoppiamento più forte e meno robustezza; più robustezza richiede dissipazione e toglie trasparenza.

=== Che cosa succede con un ritardo? (approfondimento)

Si aggiunga a un teleoperatore ideale un ritardo $T$ in ciascun verso: $h_12=e^(-s T)$, $h_21=-e^(-s T)$. Allora $(h_12+overline(h_21))\/2=-j sin omega T$ e $det bold(H)_P=-sin^2 omega T<0$: la rete *non è passiva*. In Llewellyn, $z=-e^(-2 j omega T)$ e
$ eta=cos(2 omega T) , $
minore di uno salvo frequenze isolate: potenzialmente instabile. Il canale ritardato, da solo, può produrre energia. Aggiungere smorzamento aiuta solo dove $2 d_1 d_2$ compensa $1-cos 2 omega T$. Serve un modo di sorvegliare e dissipare l'energia mentre il sistema funziona: è il controllo di passività del @cap-H.

== Preparazione all'esame orale

=== Che cosa saper esporre, ricostruire e disegnare

Concetti: controllo diretto, condiviso e supervisivo; vincoli virtuali; telepresenza e trasparenza; rimbalzo; margini; passività; immittenze; realtà positiva; stabilità assoluta. Formule: @gl, @margini, @tmax, @passiva, @scala, @pp, @ibrida, @zt, @ibridabis, @herm, @prmat, @llew, @zto. Dimostrazioni: funzione ad anello chiuso, $Z_t$, parametri di trasparenza, parte hermitiana dalla potenza media, niente poli doppi sull'asse, $Z_"to"$, $eta=1$ nel caso ideale. Figure: anello master–slave, schema a blocchi, Nyquist con i margini, rete a due porte, molla–smorzatore.

=== Errori concettuali frequenti

- Confondere $Z=F\/X$ con $Z=F\/V$.
- Applicare la regola «non circondare $-1$» con anello aperto instabile.
- Dire che il ritardo aumenta il guadagno: cambia solo la fase.
- Presentare la passività come necessaria per la stabilità.
- Controllare solo $"Re" p(j omega)>=0$ e dimenticare i poli.
- Leggere $eta<1$ come instabilità certa.
- Scambiare la matrice $H$ di Lawrence con quella di immittenza $h$.

=== Domande introduttive e di comprensione

*Che differenza c'è fra controllo condiviso e supervisivo?* Nel primo uomo e robot agiscono insieme sullo stesso moto; nel secondo l'uomo dà obiettivi e il robot chiude da sé gli anelli.

*Perché il caso senza operatore è il peggiore?* La mano aggiunge impedenza e smorzamento e riduce il guadagno d'anello. *E se l'operatore fosse attivo?* La passività non lo copre con la sola $Z_h$: la forza volontaria è l'ingresso esogeno $F_h^*$, supposto non dipendere in modo destabilizzante dallo stato.

*Perché lo slave non retroazionabile nasconde il contatto in posizione–posizione?* La forza riflessa nasce dall'errore di posizione; se l'ambiente non sposta lo slave, l'errore non lo rappresenta.

=== Domande matematiche e di confronto

*Ricavi il ritardo massimo dal margine di fase.* Il ritardo toglie $omega T$ alla fase senza toccare il modulo; al crossover la stabilità si perde quando $omega_c T="PM"$. Con più crossover si prende il minimo.

*Perché $1\/(s+1)^2$ è stabile ma non passiva?* I poli sono a sinistra, ma la fase supera $-90 degree$ e la parte reale diventa negativa: a quelle frequenze il sistema restituisce in media energia a un ingresso sinusoidale.

*Che relazione c'è fra passività e Llewellyn?* La prima implica la seconda; coincidono quando i due termini di accoppiamento hanno lo stesso modulo. *Un esempio in cui differiscono?* Lo scalamento $lambda=10$, $mu="0,1"$.

=== Domande applicative, di approfondimento e trasversali

*Un teleoperatore vibra contro una parete: che cosa proverebbe?* Smorzamento aggiunto, riduzione del guadagno di riflessione o della rigidezza del PD, riduzione del ritardo, filtri passivi; ciascuno costa trasparenza. Si verifica con Nyquist se l'ambiente è noto, con Llewellyn o passività se non lo è.

*Progetto chirurgico con $mu="0,2"$: quale scala di forza?* $lambda=5$ conserva la rigidezza, ma crea potenza: va verificata la stabilità con ritardo, o va ammessa una distorsione.

*Domanda trasversale: che cosa collega la viscoelasticità del @cap-F alla passività?* Entrambe si leggono nel ciclo di energia: un materiale passivo restituisce al più quanto ha immagazzinato, e l'area del ciclo è energia dissipata.

#ripasso

*Quale prova distingue ritardo e attenuazione?* A frequenza fissata il ritardo ruota il punto di Nyquist senza cambiarne il raggio; l'attenuazione cambia il raggio.

*Come si riconosce un errore di segno nella matrice ibrida?* Si scrivono prima ingressi e uscite, poi si impone $V_e=V_h$ e $F_h=F_e$.

*Che cosa garantiscono due diagonali PR?* La passività delle porte disaccoppiate; non basta per la rete.

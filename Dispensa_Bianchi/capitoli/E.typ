#import "../stile.typ": *
#pagebreak(weak: true)
= Leggere il moto della pelle <cap-E>

== Che cosa vede la telecamera?
#fonte("04-01_Extrinsic_Tactile_Sensors_pp001-079.pdf · orig. 1-21 / loc. 1-21")

Due oggetti possono generare la stessa risultante sul dito e deformare la membrana in modo diverso. Per distinguere geometria e scorrimento si osserva la zona di contatto. Le tecnologie estrinseche comprendono matrici resistive e capacitive per la pressione, sensori ottici, magnetici, tomografia resistiva e sensori di curvatura per la deformazione, film piezoelettrici e accelerometri per eventi dinamici. Un accelerometro fornisce un segnale semplice, ma risente delle risonanze della struttura e non localizza da solo il contatto.

GelSight e DIGIT usano un elastomero riflettente illuminato dall’interno. Con la stereometria fotometrica (_photometric stereo_) si combinano ombreggiature da almeno tre direzioni per stimare normali locali. Integrando le pendenze si risale a una mappa di altezza lungo $z$. Il tracciamento di marcatori (_marker tracking_) aggiunge spostamenti tangenziali in $x,y$. La distinzione è importante perché anche una pressione normale può allontanare i marcatori dal centro.

Nel TacTip la pelle morbida trasmette il moto a perni interni. Si osservino la superficie esterna e la disposizione dei marcatori.
#ill("tactip", 83%, [Struttura biomimetica e immagine interna · 04-01, p. 17 · Ward-Cherrier et al., 2018]) <fig-tactip>
L’involucro simula l’epidermide, il materiale soffice interno il derma e la matrice di perni le papille. Gli spostamenti in regime persistente richiamano Merkel, la velocità dei marcatori richiama Meissner. Si tratta di analogie funzionali. Occorre un modello ulteriore per passare dai pixel alla forza.
== Il problema dell’apertura
#fonte("04-01_Extrinsic_Tactile_Sensors_pp001-079.pdf · orig. 22-43 / loc. 22-43")

Il campo di moto proietta in immagine il movimento dei punti fisici. Il flusso ottico (_optical flow_) è la velocità apparente dei motivi di luminosità. Può dipendere anche dalla camera. Le due componenti in pixel/s, o pixel per fotogramma, non bastano a ricavare una velocità tridimensionale.

Il confronto di caratteristiche (_feature matching_) cerca corrispondenze tra punti distintivi, per esempio mediante Scale Invariant Feature Transform (SIFT). Può seguire grandi spostamenti, ma è sparso e dipende dall’unicità dei descrittori. Il confronto di blocchi (_block matching_) cerca la regione più simile. Una ricerca ampia costa di più e motivi periodici danno più candidati. I metodi differenziali usano invece variazioni locali e richiedono un moto sufficientemente piccolo.

Sia $E(x,y,t)$ la luminosità differenziabile. Il dominio semplificato comprende superficie piana, illuminazione uniforme e luminosità proporzionale alla riflettanza regolare. La costanza della luminosità (_brightness constancy_) riguarda un punto seguito lungo la traiettoria, non un pixel fisso.
$ E(x+delta x,y+delta y,t+delta t)=E(x,y,t), quad (d E)/(d t)=0 . $ <costanza>
Lo sviluppo di Taylor dà $E_x delta x+E_y delta y+E_t delta t+o(delta t)=0$ per spostamenti dell’ordine di $delta t$. Dividendo per $delta t$ e passando al limite, con $u=dot(x)$ e $v=dot(y)$,
$ E_x u+E_y v+E_t=0, quad g=nabla E=vec(E_x,E_y), quad w=vec(u,v). $ <flusso>
Le derivate spaziali sono variazioni per pixel, quella temporale è calcolata a coordinate fisse. Se $g!=0$ si conosce la sola proiezione lungo $g$. Poiché $(-E_y,E_x)^T$ è ortogonale a $g$, tutte le soluzioni hanno forma
$ w_n=-E_t/(E_x^2+E_y^2) g, quad w=w_n+beta vec(-E_y,E_x), quad beta in RR . $ <apertura>
La componente scalare firmata è $-E_t/norm(g)$. Su un bordo rettilineo il movimento lungo il bordo rimane invisibile attraverso una piccola apertura. Se $g=0$ e $E_t=0$ ogni moto soddisfa il vincolo. Se $g=0$ e $E_t!=0$ nessuno lo soddisfa. Gradienti deboli amplificano gli errori. Ombre, occlusioni e rapide deformazioni possono violare le ipotesi.
== Horn–Schunck e propagazione nella regione uniforme
#fonte("04-01_Extrinsic_Tactile_Sensors_pp001-079.pdf · orig. 44-64 / loc. 44-64")

Oggetti vicini sulla stessa superficie tendono a muoversi in modo simile. Horn–Schunck (HS) penalizza le variazioni spaziali delle due componenti. Posto $r=E_x u+E_y v+E_t$, la funzione da minimizzare su un dominio di immagine $Omega$ è
$ cal(E)^2=integral.double_Omega [r^2+alpha^2(u_x^2+u_y^2+v_x^2+v_y^2)] dif x dif y . $ <hs>
Il termine di dati è piccolo se la traiettoria conserva luminosità. Il secondo rende costoso variare rapidamente il flusso. A dati fissati, un $alpha$ maggiore favorisce uniformità e può fondere movimenti distinti.

Con integrando $F$, la condizione interna di Eulero–Lagrange è $partial F/partial u-partial_x(partial F/partial u_x)-partial_y(partial F/partial u_y)=0$. Si ottengono rispettivamente $2E_x r$, $2 alpha^2 u_(x x)$ e $2 alpha^2 u_(y y)$. Ripetendo per $v$,
$ E_x r=alpha^2 nabla^2 u, quad E_y r=alpha^2 nabla^2 v . $ <el>
Le condizioni ai bordi influenzano la soluzione. Le slide danno le equazioni interne. Il laboratorio specifica il prolungamento discreto.

*Dai campioni alle derivate.* Con $i$ riga, $j$ colonna, $k$ tempo e passi unitari, si mediano le quattro differenze parallele a ciascun asse del cubo di otto campioni. Scrivendo $Delta_j E_(i j k)=E_(i,j+1,k)-E_(i,j,k)$ e analogamente sugli altri assi,
$ vec(E_x,E_y,E_t) approx 1/4 sum_(a,b in {0,1}) vec(Delta_j E_(i+a,j,k+b),Delta_i E_(i,j+a,k+b),Delta_k E_(i+a,j+b,k)). $ <cubo>
La media $overline(u)$ usa peso $1/6$ sui quattro vicini assiali e $1/12$ sulle quattro diagonali. La somma è uno. La p. 48 scrive $nabla^2 u approx kappa(overline(u)-u)$ con $kappa=3$. A p. 53 il fattore è ancora presente nei due riquadri in alto ma scompare dal sistema algebrico in basso. Per rendere equivalenti i passaggi definiamo $a^2=kappa alpha^2$ nella discretizzazione, mentre la notazione iterativa delle slide chiama direttamente $alpha^2$ il coefficiente discreto.

#nota("Derivazione ricostruita")[Da @el, $a^2(w-overline(w))=-g(g^T w+E_t)$. Moltiplicando per $g^T$ e aggiungendo $a^2 E_t$ ai termini opportuni si ricava $(a^2+g^T g)r=a^2(g^T overline(w)+E_t)$. Sostituiamo il residuo in entrambe le componenti.]
$ w^(k+1)=overline(w)^k-g (E_x overline(u)^k+E_y overline(v)^k+E_t)/(a^2+E_x^2+E_y^2). $ <hsiter>
Qui $k$ indica l’iterazione. La p. 54 suggerisce un coefficiente quadratico dell’ordine del rumore atteso nella stima di $E_x^2+E_y^2$. Nelle zone a piccolo gradiente il suo peso relativo aumenta. La p. 55 cita Gauss–Seidel come metodo iterativo. Usare valori già aggiornati durante una scansione differisce dal calcolare tutte le medie sul campo precedente. Si corregge la media lungo la normale alla retta di vincolo. In una zona uniforme con $a>0$ si eredita la media. La sequenza seguente mostra come l’informazione arrivi dai bordi.
#ill("riempi", 92%, [Riempimento progressivo del campo di velocità · 04-01, p. 59]) <fig-riempi>
Il riempimento (_filling-in_) produce un campo denso anche senza misura locale. Non prova che l’interno abbia quel moto. Attraverso discontinuità può estendere la velocità dell’oggetto sbagliato. Si può inizializzare a zero o con il campo precedente, anche con una sola iterazione per fotogramma. Le immagini del paesaggio alle pp. 62–64 illustrano la sovrapposizione del campo stimato.
== Lucas–Kanade e informazione locale
#fonte("04-01_Extrinsic_Tactile_Sensors_pp001-079.pdf · orig. 65-79 / loc. 65-79")

Lucas–Kanade (LK) assume un solo vettore $w$ in una finestra di $N$ pixel. Ogni pixel dà una riga $A_i=[E_(x i), E_(y i)]$, con termine noto $b_i=-E_(t i)$. La matrice ha dimensioni $N times 2$. Per $N>2$ l’incompatibilità è normale in presenza di rumore.
$ J(w)=norm(A w-b)^2, quad M=A^T A=mat(sum E_x^2,sum E_x E_y;sum E_x E_y,sum E_y^2). $ <lk>
Azzerando le derivate si ottengono $sum E_x r=0$ e $sum E_y r=0$, ossia $M w=-vec(sum E_x E_t,sum E_y E_t)$. È la stessa algebra di @ls. Qui le righe sono gradienti e l’incognita è una velocità locale. Nella calibrazione le righe erano prove con ingressi noti e i parametri descrivevano il sensore.

$M$ è simmetrica semidefinita positiva perché $z^T M z=sum (g_i^T z)^2$. Un’area uniforme dà due autovalori nulli, un bordo isolato uno solo significativo. Presso un angolo si possono avere due direzioni indipendenti. Serve rango due per invertire e si richiede $lambda_min(M)>tau$ per una stima affidabile. La soglia dipende anche dalla scala dell’immagine.

Per favorire il centro $(x_0,y_0)$ scegliamo pesi non negativi $d_i$ e $D="diag"(d_i)$. Il costo è $(A w-b)^T D(A w-b)$. Derivando resta $A^T D(A w-b)=0$.
$ d_i=exp(-((x_i-x_0)^2+(y_i-y_0)^2)/(2 sigma_w^2)), quad hat(w)=(A^T D A)^(-1) A^T D b . $ <lkpeso>
Con pesi unitari si torna a @lk. Una finestra piccola può mancare di direzioni indipendenti. Una grande può attraversare oggetti che si muovono diversamente. Aumentare il peso centrale riduce il contributo dei punti periferici ma non crea un gradiente mancante.
== Dall’espansione dell’immagine alla cedevolezza
#fonte("04-02_Extrinsic_Tactile_Sensors_pp080-142.pdf · orig. 80-92 / loc. 1-13")

Nel paradigma del tempo al contatto (_Time-to-Contact_, TTC), l’immagine di un corpo che si avvicina si espande. Interessa quanto rapidamente cambia la sua area apparente $A(t)$. In un intervallo $dif t$, un tratto di contorno $dif l$ con normale uscente $n$ spazza un’area firmata $(Phi dot n) dif t dif l$. Per un contorno trasportato dal campo $Phi=(u,v)$, il teorema della divergenza nel piano dà
$  (d A)/(d t)=integral.cont_(partial A) Phi dot n dif l=integral.double_A (partial_x u+partial_y v) dif A=A overline(cal(D)). $ <div>
La componente tangente non contribuisce. Una traslazione rigida ha divergenza nulla anche se tutti i marcatori si muovono. Un’espansione $Phi=(a x,a y)$ ha divergenza $2a$. L’equazione descrive espansione relativa, senza fissare da sola la distanza tridimensionale.

Premendo il TacTip si osserva una crescita della zona di contatto. Il tasso di espansione rispetto alla forza (_Contact Area Spread Rate_, CASR) è $d A_c/d F$, con unità di area per N. Per forza monotona e $dot(F)!=0$ vale $dot(A)_c/dot(F)$. Serve sincronizzare forza e immagini. Una derivata temporale non si può usare direttamente come derivata rispetto alla forza.
$ A_(c i)=A_(c 0) exp(cal(D)_"cum" F_i), quad (d A_c)/(d F_i)=sum_(j=1)^i (A_(c j)-A_(c,j-1))/(F_j-F_(j-1)). $ <casr>
La p. 90 scrive $d A_c/d F=A_c cal(D)_"cum"$. L’esponenziale segue integrando $d A_c/A_c=cal(D)_"cum" dif F$ a coefficiente costante e origine della forza nulla. La somma mostrata accumula pendenze successive. Va distinta dalla sola pendenza locale. Incrementi di forza nulli rendono indefinito il quoziente.

#nota("Lettura critica")[A p. 91 l’ordine scritto è S1 maggiore di Snew, poi S2 e S3 per $d A/d F$. Il grafico a sinistra mostra invece la curva arancione S3 più alta a forza elevata. Il grafico a destra associa pendenza crescente a rigidezza decrescente. L’ordine della disuguaglianza va verificato. Il campione di rigidezza 5,3 viene collocato fra S1 e S2, con stima 4,99 ed errore riportato del 6%.]
== Regolare l’impedenza o apprendere dai dati?
#fonte("04-02_Extrinsic_Tactile_Sensors_pp080-142.pdf · orig. 93-105 / loc. 14-26")

Durante l’esplorazione si può modificare anche la rigidezza del dito. Nel dispositivo ad attuazione a rigidezza variabile (_variable stiffness actuator_, VSA) due motori antagonisti separano il comando comune da quello differenziale. Con angoli $theta_1,theta_2$ la p. 94 pone
$ "pos"_"des"=(theta_1+theta_2)/2, quad k_"VSA"=(theta_1-theta_2)/2, quad V_"emg"=a+b log(F_z). $ <vsa>
La semidifferenza rappresenta il comando di rigidezza. Per convertirla in rigidezza fisica occorre la caratteristica del dispositivo. L’elettromiografia (EMG) di estensore e flessore suggerisce la coattivazione. La p. 95 usa $k_"VSA"=p_1 V_("emg,mean")+p_2$ e la p. 96 riporta riduzione dell’errore dal 6% al 3% in quel confronto.

Il metodo basato sul modello richiede posizione, forza e immagini, con velocità di affondamento limitata a 5 mm/s nel caso hertziano riportato. L’alternativa appresa considera immagini o sequenze, con reti convoluzionali (CNN) 2D o 3D e combinazioni con memoria Long Short-Term Memory (LSTM). Il dataset indicato comprende oltre 3500 video e nove siliconi da 10 a 90 Shore 00. La regressione fornisce una durezza su quella scala, diversa dalla rigidezza meccanica. Per confrontare immagini $x,y$ la p. 101 riporta la similarità strutturale, con medie $mu$, varianze $sigma^2$, covarianza $sigma_(x y)$ e costanti $C_1,C_2$.
$ "SSIM"(x,y)=((2mu_x mu_y+C_1)(2sigma_(x y)+C_2))/((mu_x^2+mu_y^2+C_1)(sigma_x^2+sigma_y^2+C_2)). $ <ssim>
La p. 103 confronta percentuali a 5, 10 e 15 mm/s nell’ordine indicato. I due elenchi dei requisiti ripetono il limite di 5 mm/s, anche a destra dove sono evidenziate le immagini. La tabella riporta comunque prove più rapide. Non è chiarito a quali fasi del protocollo si applichi il limite. Non emerge un vincitore per ogni campione.
#table(columns:(1fr,1.3fr,1.3fr,1.3fr),[Rete],[S1 (90)],[S2 (76)],[S3 (50)],
[Conv-2D],[1,2 / 3,5 / 4,6],[2,7 / 3,5 / 1,4],[1,2 / 2,2 / 2,1],
[Conv3D-LSTM],[6,5 / 3,3 / 3,0],[5,2 / 1,4 / 3,5],[2,9 / 3,8 / 4,9])
Le slide propongono anche di integrare modelli interpretabili e apprendimento. La generalizzazione fuori dai materiali osservati rimane da verificare.
== Il cilindro del barbiere e l’indizio tattile
#fonte("04-02_Extrinsic_Tactile_Sensors_pp080-142.pdf · orig. 106-128 / loc. 27-49")

Un cilindro ruota e le strisce sembrano salire. Su una porzione interna del motivo sia $E=F(s)$ con $s=x+y-t$. Allora $E_x=E_y=F'$ ed $E_t=-F'$. Dove $F'!=0$ il vincolo diventa $u+v=1$. Per le tre righe di p. 111,
$ A=mat(1,1;2,2;-1,-1), quad b=vec(1,2,-1), quad A^dagger b=vec(1/2,1/2). $ <barbiere>
Il rango è uno. La pseudoinversa di Moore–Penrose sceglie la norma minima perché $u^2+(1-u)^2$ è minimo per $u=1/2$. Un moto orizzontale è altrettanto compatibile. Le terminazioni del disegno forniscono informazione diversa dal solo bordo interno.

Nel corrispettivo tattile il dito scorre su creste parallele. L’indizio cutaneo $T$ privilegia la normale alle creste. Integrato con il contributo propriocettivo $P$ dà $delta=w_T T+w_P P$, $w_P=1-w_T$. Un partecipante bendato che tenta di procedere diritto può deviare per correggere uno scarto percepito. Nelle pp. 121–123 l’angolo varia con l’orientamento delle creste. Con il guanto la pendenza negativa si attenua, coerentemente con un peso minore dell’indizio tattile più rumoroso.
== Dalla stima della direzione al controllo predittivo
#fonte("04-02_Extrinsic_Tactile_Sensors_pp080-142.pdf · orig. 129-142 / loc. 50-63   •   04-03_Extrinsic_Tactile_Sensors_pp143-205.pdf · orig. 143-146 / loc. 1-4")

La direzione percepita $theta$ è lo stato. Il modello nominale $dot(theta)=u$, $h=theta$ è discretizzato con passo unitario. Si introducono rumori di processo $eta_k$ e misura $nu_k$ a media nulla e varianze $Q_k,R_k$. Il segnale misurato combina tatto e propriocezione.
$ theta_(k+1)=theta_k+u_k+eta_k, quad h_k=theta_k+nu_k, quad h_k=w_T T_k+(1-w_T)P_k . $ <kfmod>
Inizializzati $hat(theta)_0,C_0$, il comando $u_k=G-hat(theta)_k$ verso la direzione istruita $G$ rende la previsione $hat(theta)_(k+1)^-=G$. Il filtro di Kalman propaga l’incertezza e corregge con l’innovazione.
$ C_(k+1)^-=C_k+Q_k, quad K_(k+1)=C_(k+1)^-/(C_(k+1)^-+R_(k+1)), quad C_(k+1)=(1-K_(k+1))C_(k+1)^- . $ <kalman>
$ hat(theta)_(k+1)=hat(theta)_(k+1)^-+K_(k+1)(h_(k+1)-hat(theta)_(k+1)^-). $ <innov>
*Derivazione ricostruita.* Sviluppando @innov, la stima corretta è $(1-K)hat(theta)^-+K h$. Sostituendo il guadagno di @kalman, la varianza finale diventa $C=C^- R/(C^-+R)$, con indici dello stesso passo sottintesi. Per varianze non negative e somma positiva il guadagno è fra zero e uno. Con $R=0$ e $C^->0$ si accetta la misura. Con $C^-=0$ e $R>0$ si conserva la previsione. Due varianze nulle rendono il rapporto indefinito.

A incertezza predetta fissata, più rumore di misura riduce la correzione. Il peso di Kalman agisce sull’intera osservazione, mentre $w_T$ combina due modalità prima della correzione. Per la parte propriocettiva $P_(k+1)=P_k+u_k+epsilon_k$ con rumore motorio ed errore di stima, la varianza riportata è $sigma_u^2+C_k$.

Il controllo predittivo basato sul modello (_Model Predictive Control_, MPC) sceglie l’orientamento delle creste per avvicinare la traiettoria fisica a $P_R$ e la percezione al bersaglio virtuale $theta_V$. La p. 139 usa $T_0=0 degree$ e un orizzonte di tre istanti.
$ min_(T_k,...,T_(k+2)) sum_(i=k)^(k+2) [(hat(theta)_i-theta_V)^2+(P_i-P_R)^2], quad -90 degree<=T_i<=90 degree . $ <mpc>
Nel robot la cinematica sostituisce la propriocezione e DIGIT fornisce immagini dello scorrimento. Le pp. 143–145 usano FastFlow come riferimento per valutare la stima di flusso e illustrano RAFT con aggiornamenti ricorrenti. Il riferimento è generato da una rete. La p. 146 riporta $P_R=-10 degree$, $theta_V=10 degree$, $w_T=0,15$, direzione raggiunta $-9,82 degree$ ed errore 1,79%. I valori angolari arrotondati danno circa 1,8%.
== Accelerazioni e risposte riflesse
#fonte("04-03_Extrinsic_Tactile_Sensors_pp143-205.pdf · orig. 147-159 / loc. 5-17")

Nella presa morbida l’adattabilità assorbe parte dell’errore di posa, mentre il contatto con l’ambiente vincola il moto. Le vibrazioni trasmesse nella pelle suggeriscono di usare accelerazioni locali. L’unità inerziale (_inertial measurement unit_, IMU) registra un profilo vettoriale $a$ su $[0,T]$. Confrontandolo con i profili $alpha_i$ associati a diverse direzioni di approccio si sceglie il riassetto $Delta_j$.
$ j=arg max_i integral_0^T a^T(tau) alpha_i(tau) dif tau . $ <reattiva>
La correlazione seleziona un’azione da una libreria. La p. 158 riporta 86% di prese riuscite nel passaggio di oggetti e 13 primitive per contatti sul piano distale. Dalle immagini statiche non si ricavano le traiettorie complete.
== Dalla visione alla primitiva di presa
#fonte("04-03_Extrinsic_Tactile_Sensors_pp143-205.pdf · orig. 160-189 / loc. 18-47")

L’architettura distribuisce il compito fra selezione visiva, approccio e reazione, adattamento meccanico. La mano illustrata ha 19 gradi di libertà e un motore. Un insieme di 6336 video in prima persona deriva da 11 destrimani, 36 oggetti, quattro ripetizioni e quattro punti di vista. Le etichette sono Top, Top Left, Top Right, Bottom, Pinch, Pinch Left, Pinch Right, Slide, Flip e Lateral.

YOLOv2 localizza gli oggetti, la selezione del riquadro precede il ritaglio. Inception-v3 adattata, due strati completamente connessi e SoftMax producono probabilità sulle primitive. La p. 175 specifica tassi di apprendimento per strato, piccoli sui pesi preaddestrati, e dropout per limitare il sovradattamento. Con ripartizione per oggetti 70/20/10 per addestramento, validazione e prova e 30 configurazioni confrontate, la p. 177 indica accuratezza media 95%. La fase fisica aggiunge pianificazione del polso e reazione al contatto. Le pp. 184–186 distinguono le traiettorie e la chiusura. In Top il palmo scende parallelo al tavolo, le dita si chiudono insieme al contatto. Top Left e Top Right ruotano il palmo rispettivamente in senso orario e antiorario nel riferimento mostrato. Pinch e varianti cambiano la chiusura in una pinza. Bottom si avvicina da destra con dita più vicine all’oggetto rispetto al polso. Lateral orienta il palmo perpendicolarmente all’oggetto. Slide spinge l’oggetto verso il bordo del tavolo per far passare il pollice sotto la sporgenza.

La p. 187 riporta 81,1% su 111 prese con 20 oggetti e 88% escludendo gli oggetti della presa a pinza. La posizione varia su un cerchio indicato come 100 mm, l’orientamento sull’intero intervallo angolare. La dicitura “Three times for 20 different objects” darebbe 60 prove se contasse una presa per ripetizione. Non basta a ricostruire il totale di 111. Le due percentuali di classificazione e presa hanno denominatori e significati diversi.
== Riconoscere il fallimento in tempo per reagire
#fonte("04-03_Extrinsic_Tactile_Sensors_pp143-205.pdf · orig. 190-205 / loc. 48-63")

Le pp. 192–194 confrontano la misura diretta delle forze tramite sensori dedicati con l’uso di vibrazioni che si propagano fino a punti lontani dal contatto. Un sensore locale richiede che il contatto avvenga nella zona strumentata. La deformabilità rende difficile ricostruire il contatto dalla sola posa. Un guanto con 16 IMU rileva accelerazioni e velocità angolari. Una rete elabora l’evoluzione temporale per classificare un fallimento già avvenuto o anticiparlo. Nelle prove illustrate a p. 198 su due mani il predittore rileva il 100% dei fallimenti con anticipo medio 1,96 s. Da questo dato non si ricava il tasso di falsi allarmi.

Nel caso bimanuale si distinguono slittamento centrale e laterale, presa dall’alto e laterale. Un allarme può innescare una nuova presa. Si confrontano anticipi di 1, 2 e 3 s. La p. 202 riporta direzione del fallimento corretta nel 75% dei casi e 85% di riprese riuscite su 12 oggetti di uso comune, con addestramento su sfere e cilindri. Le pp. 203–205 illustrano successi e insuccessi. Per l’intero gruppo 147–205 manca una conferma puntuale nel registro.
== Laboratorio del 10 novembre
#fonte("04-01_Extrinsic_Tactile_Sensors_pp001-079.pdf · orig. 44-79 / loc. 44-79 · Appunti_Utili/04a_Optical_Flow · README.md e moduli Python")

In `04a_Optical_Flow` il confronto avviene sulla medesima coppia di immagini in grigio. `main.py` gestisce lettura, parametri e aggiornamento. La cartella `da-completare` lascia segnaposto anche per padding, termini della matrice, selezione di punti e disegno.

+ Nel ramo HS normalizza in $[0,1]$. In `horn_schunck.py` stima le differenze estendendo il bordo, inizializza il campo a zero o dal precedente, esegui 50 aggiornamenti con parametro 0,5 e zeri esterni per le medie. Restituisci $u,v$ in pixel per fotogramma.
+ Nel ramo LK di `lucas_kanade.py` rileva fino a 120 angoli Shi–Tomasi con qualità 0,3, distanza minima 7 e blocco 7. Usa finestra 15, livello massimo 2 nel ramo piramidale OpenCV. La variante `scratch` interpola bilinearmente, aggiorna lo spostamento e verifica $lambda_min>10^(-4) dot 15^2$. Il valore predefinito è 10 iterazioni, una sola riproduce il passo lineare.
+ Confronta vettori, modulo e divergenza. Le frecce sono scalate e il modulo denso è normalizzato per immagine. Non confrontare colori come se fossero valori fisici assoluti.

#nota("Derivazione ricostruita dal codice")[Nel ramo denso `compute_divergence` usa internamente $(u_(j+2)-u_(j-2))/2$ e l’analogo per $v$, con estensione ai bordi. Per passo unitario fra pixel il divisore su quella distanza sarebbe 4. In `draw_utils.py`, `draw_sparse_divergence` usa invece `dx + dy`. Una traslazione costante può dare colore pur avendo divergenza nulla. Queste mappe non vanno trasferite direttamente in @casr.]
#pagebreak()
*Prova numerica riproducibile, costruita per il ripasso.* Due matrici a 8 bit di lato 64 px contengono un quadrato bianco (255) su fondo nero. Con indici da zero il primo occupa righe e colonne da 28 a 36 incluse. Si sposta il secondo di un pixel a destra, senza variazioni di luminosità. Si passano al ramo LK scritto in Python i punti seguenti, senza rilevazione automatica.

#table(columns:(1.1fr,1.4fr,1.4fr),[Punto $(x,y)$],[Un passo, $(u,v)$],[Fino a dieci passi],
[$(32,32)$],[$(1,0)$],[$(1,0)$],
[$(28,28)$],[$(0.9961,0.0627)$],[$(0.99999,0.00025)$],
[$(14,14)$],[Scartato],[Scartato])
Il centro bianco è uniforme ma la finestra 15 × 15 contiene i quattro bordi. Quella attorno a $(14,14)$ è tutta nera. Il ramo HS con immagini divise per 255, inizializzazione nulla, 50 passi e $alpha=0.5$ dà al centro circa $(0.7074,0)$ px per fotogramma. Il dato al centro arriva dalla regolarizzazione.

Un controllo separato passa direttamente $u=x$, $v=y$ a `compute_divergence` sulla griglia 64 × 64. Al centro si ottiene 4, mentre $partial_x u+partial_y v=2$. Per ogni componente il numeratore della differenza vale 4. Questo prova il fattore due all’interno della griglia senza coinvolgere la stima del moto.

Resta da combinare ciò che la pelle mostra con la misura meccanica interna e con indizi diversi dalla geometria.
#ripasso

*Perché cento pixel possono non bastare?* Se i gradienti sono paralleli la matrice ha rango al più uno, indipendentemente dal numero di righe.

*Che cosa disegnare per spiegare HS?* La retta dei moti compatibili, la media dei vicini e la correzione normale alla retta. Con regolarizzazione positiva il punto aggiornato non deve necessariamente giacere sulla retta.

*Quando un’area che cresce non misura direttamente la cedevolezza?* Quando non si conosce come varia il carico. A parità di espansione temporale, rampe di forza diverse danno pendenze rispetto alla forza diverse.

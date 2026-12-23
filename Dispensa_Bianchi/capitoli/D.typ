#import "../stile.typ": *
#pagebreak(weak: true)
= Ricostruire il contatto da forza e momento <cap-D>

== Quali azioni mantengono la presa?
#fonte("03b_Force_Sensing_pp226-333.pdf · orig. 226-243 / loc. 1-18")

Tre dita trattengono un oggetto sottoposto a un disturbo esterno. Conosciamo la risultante al polso. Per sapere se una delle dita sta per scivolare occorrono le azioni locali e i punti in cui agiscono. Prima di invertire il problema fissiamo cosa può trasmettere il contatto.

#table(columns:(1.35fr,1fr,1.8fr),[Modello],[Azioni],[Componenti cinematiche vincolate],
[Puntiforme senza attrito (_point without friction_, PwoF)],[Forza normale],[Traslazione normale],
[Dito rigido (_hard finger_, HF)],[Tre forze],[Tre traslazioni in aderenza],
[Dito morbido (_soft finger_, SF)],[Tre forze e torsione normale],[Tre traslazioni e rotazione attorno alla normale in aderenza])
Per HF con asse locale $z$ nel verso della compressione sull’oggetto, $f_z>=0$ e $sqrt(f_x^2+f_y^2)<=mu f_z$. Il cono d’attrito ha semiapertura $arctan mu$. In SF una zona finita può opporsi anche alla torsione. Ammettere una componente nel modello non implica che possa assumere valori arbitrari.

Raccogliamo in $t$ le azioni locali sull’oggetto. Per tre HF sono nove. Il vettore esterno $w=(f^T,m^T)^T$ ha sei componenti. Esprimendo le forze in assi comuni e indicando con $r_i$ i bracci dal centro di massa dell’oggetto in assi paralleli a quelli della base fissa, ciascun blocco della matrice di presa (_grasp matrix_) somma forze e prodotti vettoriali.
$ G=mat(I,I,I;S(r_1),S(r_2),S(r_3)), quad w=-G t, quad t=-G^R w+A x . $ <presa>
$S$ è l’operatore di @polo. Una soluzione algebrica richiede $w in "Im"(G)$. Per rango sei esiste un’inversa destra $G^R$. Le colonne di $A$ generano $ker G$, quindi cambiare $x$ modifica il serraggio senza alterare la risultante. Per scegliere la distribuzione si minimizza $V(x,w)$ con $g_i(x)<=0$ e si sostituisce $hat(x)$ in @presa. Il rango non garantisce il rispetto dei coni.

Per $d$ componenti di contatto, $q$ gradi articolari e $J in RR^(d times q)$ la coppia è $tau=J^T t$. Con $q="rank"(J)=d$ la mappa è biunivoca. Con $q>d="rank"(J)$ la cinematica ammette velocità articolari diverse a parità di velocità di contatto. La p. 236 descrive come molti-a-uno la mappa inversa da coppie a forze. Per interpretarla, con rango di riga pieno si può premoltiplicare per $J$ e ottenere $t=(J J^T)^(-1) J tau$. Fuori dall’immagine di $J^T$ questa operazione scarta la componente in $ker J$. Solo le coppie nell’immagine soddisfano esattamente il modello statico $tau=J^T t$. La possibilità di regolare i carichi nel caso pienamente attuato motiva la misura locale.
== Che cosa localizza il centroide?
#fonte("03b_Force_Sensing_pp226-333.pdf · orig. 244-260 / loc. 19-35")

Sulla mensola piana di p. 247, per carico perpendicolare $p$ a distanza $c$, si misurano $f=p$ e $m=c f$ nella convenzione dello schema. Per $f!=0$ il rapporto $m/f$ restituisce una lunghezza. In tre dimensioni un momento può contenere anche torsione locale. Il rilevamento tattile intrinseco (_Intrinsic Tactile Sensing_, ITS) cerca una rappresentazione equivalente delle trazioni distribuite.

Il centroide di contatto (_contact centroid_) è il punto della superficie in cui una forza compressiva e una coppia parallela alla normale riproducono l’intera azione meccanica. Per una forza puntuale coincide col punto di contatto. Per un’area estesa non segue che sia il baricentro geometrico o che si ricostruisca la pressione punto per punto.

Su un piano, trazioni compressive danno un centroide nell’inviluppo convesso dei punti caricati. Per una distribuzione su un piano interno a una superficie convessa $S$, sia $n'$ la normale al piano diretta verso $P(r)>0$. Se $n'^T v(r_i)<0$ per tutte le trazioni, il centroide su $S$ è nel semispazio positivo. Per una pelle deformata si proietta lungo le trazioni sul piano separatore. Se le proiezioni restano nel volume indeformato e i contatti stanno da una parte, il centroide calcolato sul profilo nominale cade dalla stessa parte.

Per estendere la garanzia a tutte le direzioni del cono occorre che le sue intersezioni con il piano siano interne. Per una sfera poco deformabile e $mu=tan phi$ la p. 260 richiede estensione angolare $theta<pi-2phi$. Per un sensore cilindrico o sferico in un angolo $alpha$ richiede $alpha>2phi$. Aumentare l’attrito amplia il cono e restringe la regione garantita.
== Equazioni, esistenza e unicità
#fonte("03b_Force_Sensing_pp226-333.pdf · orig. 261-279 / loc. 36-54")

Usiamo il riferimento $B$ del sensore. $c$ è il vettore dal polo $B$ al contatto, $f,m$ sono la forza e il momento rispetto a $B$ esercitati sul sensore, $p,q$ le azioni equivalenti in $c$. Sulla superficie regolare $S(c)=0$ scegliamo il gradiente uscente $n=nabla S/norm(nabla S)$. Il verso di compressione è quindi opposto a $n$.
$ S(c)=0, quad p=f, quad m=q+c times p, quad q=xi n=K/2 nabla S(c), quad p^T n<0 . $ <its>
Tre componenti di $c$, tre di $p$, tre di $q$ e lo scalare $K$ danno dieci incognite. Dopo aver eliminato $p,q$ restano quattro equazioni in quattro incognite. Un dato arbitrario può essere incompatibile. Per l’esistenza serve una risultante riconducibile a una distribuzione SF ammissibile. La convessità riguarda l’unicità di una soluzione esistente.

Si confrontino due punti che producono lo stesso momento. La corda verde va da $c$ a $c'$.
#ill("corda", 45%, [Corda e normali uscenti nella prova di unicità · 03b, p. 274]) <fig-corda>
Poniamo $e=c'-c$. Uguagliando i momenti si ottiene $xi n=xi' n'+e times p$. Il prodotto scalare con $p$ elimina il termine misto.
$ xi p^T n=xi' p^T n', quad xi e^T n=xi' e^T n' . $ <unicita>
Per compressione, $xi$ e $xi'$ sono entrambi nulli o concordi. Nella geometria strettamente curva disegnata, $e^T n<0$ e $e^T n'>0$ per punti distinti, incompatibili con la seconda uguaglianza per torsioni concordi non nulle. Per torsioni nulle $e$ è parallelo a $p$. Solo l’intersezione entrante è compressiva. Per un tratto piano della superficie convessa i prodotti possono essere nulli. Con normale comune la prima uguaglianza dà $xi=xi'$, quindi la corda tangente dovrebbe essere parallela alla forza compressiva, impossibile. Su un profilo non convesso una retta può avere due ingressi. Il controesempio di p. 278 mostra la perdita della garanzia generale, senza affermare che ogni misura sia ambigua.
== Soluzione analitica sull’ellissoide
#fonte("03b_Force_Sensing_pp226-333.pdf · orig. 280-291 / loc. 55-66")

Si scelgano assi principali, origine nel centro e $A="diag"(1/alpha,1/beta,1/gamma)$ positiva definita. Con $R>0$ i semiassi sono $R alpha,R beta,R gamma$. A p. 283 i tre coefficienti diagonali sono positivi e al più unitari, una scelta che si può ottenere riscalando insieme $A$ e $R$. La sfera ha $A=I$. Mandare un semiasse all’infinito porta a un cilindro, due a un limite piano per ciascun ramo. In tali limiti non si può usare l’inversa di $A$.
$ S(c)=c^T A^2 c-R^2, quad Gamma=K A^2-S(f), quad Gamma c=m, quad det Gamma=K(K^2 D^2+norm(A f)^2). $ <ellisse>
Qui $D=det A$ e $S(f)$ nella matrice indica il prodotto vettoriale di @polo. Infatti $nabla S=2 A^2 c$ e $c times f=-S(f)c$. Per $u=f^T m!=0$ la torsione è non nulla. Invertendo il sistema di p. 287,
$ c=(K^2 D^2 A^(-2)m+K (A^2 f) times m+u f)/(K(K^2 D^2+norm(A f)^2)). $ <centro>
Si impone ora $norm(A c)^2=R^2$. Il termine trasversale è ortogonale agli altri due dopo la trasformazione, poiché $A(A^2 f times m)=D (A f times A^(-1)m)$. Perciò il suo quadrato vale $D^2(norm(A f)^2 norm(A^(-1)m)^2-u^2)$. Espandendo e semplificando il fattore comune si trova
$ D^2 R^2 K^4-sigma K^2-u^2=0, quad sigma=D^2 norm(A^(-1)m)^2-R^2 norm(A f)^2 . $ <biquad>
Le due soluzioni in $K^2$ hanno prodotto negativo. Si tiene quella positiva. Da $u=f^T q=K f^T A^2 c$ e compressione, $K$ ha segno opposto a $u$.
$ K=(-"sign"(u))/(sqrt(2) R D) sqrt(sigma+sqrt(sigma^2+4D^2 R^2 u^2)), quad n=(A^2 c)/norm(A^2 c). $ <radice>
Per $u=0$ e compressione stretta $K=0$. @centro diventa singolare. Prendendo $f times m=f times (c times f)$ si ricava la componente di $c$ ortogonale a $f$. Il resto è lungo la retta d’azione.
$ c=c_0+t f, quad c_0=(f times m)/norm(f)^2, quad norm(A f)^2 t^2+2 c_0^T A^2 f t+norm(A c_0)^2-R^2=0 . $ <asse>
Una radice reale non basta. Si sceglie l’intersezione entrante, con $f^T n<0$. Una tangenza non soddisfa la disuguaglianza stretta. La forza nulla non definisce l’asse.
== Soluzione iterativa e dispositivi
#fonte("03b_Force_Sensing_pp226-333.pdf · orig. 292-320 / loc. 67-95")

Per una superficie differenziabile generica si cercano gli zeri del residuo $g(x)$ con $x=(c_1,c_2,c_3,K/2)^T$. Le prime tre righe sono $x_4 nabla S+c times f-m$, la quarta è $S(c)$. La p. 294 discute Newton–Raphson, costo e cattivo condizionamento per piccole torsioni, e propone il rilassamento. La convergenza è locale e dipende da inizializzazione e passo. Va controllata anche l’ammissibilità fisica.
*Derivazione ricostruita.* Per distinguere i due metodi di p. 294, indichiamo con $J_g$ la matrice delle derivate delle quattro equazioni rispetto alle quattro incognite. Troncando Taylor a $g(x+d) approx g(x)+J_g(x)d$ si può imporre l’annullamento del modello lineare oppure cercare una direzione che riduca il costo $L=g^T g/2$.
$ J_g d_"N"=-g, quad nabla L=J_g^T g, quad d_"G"=-eta J_g^T g . $ <newton>
Il primo sistema determina un passo unico se $J_g$ è invertibile. Per il secondo, $nabla L^T d_"G"=-eta norm(J_g^T g)^2$ è negativo se $eta>0$ e il gradiente è diverso da zero. Questo vale al primo ordine. Un passo finito troppo grande può far crescere il costo. Le tre equazioni di momento e quella geometrica hanno scale diverse. La fonte non fissa una normalizzazione comune, né una regola universale per il passo.
#nota("Controllo dei segni")[A p. 293 la terza riga scalare appare come $x_4 partial S/partial x_3-f_1 x_2+f_2 x_1-m_3$. È proprio la componente $z$ del prodotto $c times f$. Nella formulazione deformabile di p. 326 il moltiplicatore del gradiente è scritto $K$ invece di $K/2$. Il fattore va assorbito nella definizione del parametro.]

Il Tactile Toolbox di p. 296 acquisisce un sensore a sei assi, visualizza il contatto e contempla stime di attrito statico lineare e torsionale. Per l’interfaccia 46 × 46 mm di p. 300, i punti nominali e ricostruiti sono confrontati nel piano $x,y$ in mm. In ordine da 1 a 8 le distanze medie in mm sono 1,06, 0,86, 0,72, 1,17, 0,81, 0,83, 0,77 e 0,88. Le deviazioni standard sono 0,21, 0,13, 0,16, 0,01, 0,056, 0,083, 0,042 e 0,14 mm. Sono dati delle slide.

Il manipolando strumentato usa 3+1 sensori e compensa gli offset al variare della posa per studiare prese con superfici di diversa rigidezza. Nel ditale ThimbleSense il carico passa dal supporto esterno al sensore e a quello interno. L’intercapedine da 1 mm evita un percorso meccanico parallelo. La p. 306 indica 9,1 g per il solo sensore. La p. 307 riporta ATI Nano 17, 35 N, 250 N mm e 22 g complessivi, con pareti da 1 e 0,5 mm. Il disegno quota 42, 22 e 21 mm e indica Al 7075. I LED permettono il tracciamento. Gli esempi includono palla, uovo e bottiglia. Sulla Pisa/IIT SoftHand stringere indiscriminatamente rischia di rompere un oggetto fragile. Il controllo riflesso richiede informazione sullo scorrimento. Exosense introduce un esoscheletro passivo per ridurre la dipendenza dalla cattura ottica della posa.
== Come cambia la stima su una superficie morbida?
#fonte("03b_Force_Sensing_pp226-333.pdf · orig. 321-333 / loc. 96-108")

Un dito che si deforma molto può perdere localmente la convessità. Un centroide sul profilo indeformato può ancora localizzare la zona nelle ipotesi precedenti ma non riproduce automaticamente la nuova geometria. Le slide parametrizzano la deformazione con $Delta d=(Delta d_x,Delta d_y,Delta d_z)^T$ e una legge $f=h(Delta d)$. Chiamati $a_i$ i semiassi iniziali, si sostituiscono $a_i-Delta d_i$ purché positivi.
$ S'(c;Delta d)=sum_(i=1)^3 c_i^2/(a_i-Delta d_i)^2-1=0, quad (f-h(Delta d))^T n=0 . $ <morbida>
Con $A'="diag"(1/(a_1-Delta d_1),1/(a_2-Delta d_2),1/(a_3-Delta d_3))$ si recupera @ellisse con scala unitaria. Si può risolvere sul profilo scalato oppure minimizzare i residui di momento, superficie e proiezione normale con Levenberg–Marquardt. Il metodo ibrido usa la soluzione chiusa per inizializzare il secondo. Le cinque righe mostrate a p. 326 con sette componenti di stato non specificano da sole come vincolare tutte le deformazioni. Occorre chiarire la parametrizzazione effettiva.

Si confrontino le due leggi sulla stessa prova. I punti neri sono i dati, il blu indica la retta e il rosso la parabola. La retta sovrastima la forza nel tratto iniziale e la sottostima alle penetrazioni maggiori.
#ill("fit", 70%, [Identificazione della risposta normale dei provini S0 e S20 · 03b, p. 330 · Ciotti et al., 2019]) <fig-fit>
A p. 330 le ordinate sono forze in N e le ascisse affondamenti $d$ in mm. Per S0 sono riportati $1,3d$ e $0,089d^2+0,5d$, per S20 $0,91d$ e $0,053d^2+0,23d$. La curvatura rende la pendenza dipendente dal punto di lavoro. A p. 332 per la forma chiusa gli errori medi assoluti lineare/quadratico sono 1,7/1,3 e 2,3/1,3 mm. Per l’ibrido sono 1,2/0,4 e 1,5/0,5 mm. Il riquadro precisa 0,39 e 0,54 mm. Con avvio rigido il quadratico fallisce nel caso riportato, con avvio analitico convergono entrambi. Sono indicati meno di 1 ms per l’ibrido, ciclo ROS a 200 Hz e acquisizione a 50 Hz.
== Laboratorio del 26 ottobre
#fonte("03c_Calibration_and_Intrinsic_Tactile_Sensing.pdf · orig. 1-4 / loc. 1-4 · Appunti_Utili/03e_Calibrazione e 03f_ITS · guide, dati e codice")

*03e, asse verticale ATI Mini 45.* Il file `main.py` lascia da implementare caricamento, stima, grafici e verifiche. La soluzione `main_completo.py` usa i conteggi grezzi. Si applica @reg nella direzione conteggio → N, diversa dall’esempio tensione in funzione della forza.

+ Leggi `data/dataset_pesi.csv`. Per ciascuna delle 31 righe poni $x=$ `count` e $y=9,81 m$ con massa in kg. Ignora la colonna di conversione di fabbrica.
+ Costruisci le colonne uno e $x$, risolvi con `numpy.linalg.lstsq`, calcola $y-hat(y)$ e confronta salita e discesa alle masse comuni.
+ Blocca i parametri. Su `dataset_pesi_valid.csv` usa $e=hat(y)-y$, media, radice dell’errore quadratico medio (RMSE) e massimo assoluto.

Ricalcolo sui file forniti, con $a_0=-22,30236$ N, $a_1=-9,66031 dot 10^(-7)$ N/conteggio e $R^2=0,998843$. Il segno è coerente con conteggi più negativi all’aumentare della massa. Sui 31 campioni il residuo $r=y-hat(y)$ ha media 0,0000 N, deviazione standard campionaria 0,1542 N e massimo assoluto 0,2762 N. Con intercetta libera, la media nulla è già imposta dalle equazioni normali. Per il controllo dell’isteresi si accoppiano invece righe con la stessa massa nei due versi. Il massimo scarto assoluto è 0,4576 N a 0 kg. I conteggi iniziale e finale sono −22 800 685 e −23 274 339. Moltiplicando la differenza iniziale meno finale per la pendenza negativa si ottiene −0,4576 N. Questa prova da sola non separa una deriva temporale dall’effetto della storia del carico.

Sulla validazione si usa il segno opposto al residuo di taratura. Gli errori per palla da tennis, tazza, angolare e Johnson sono rispettivamente 0,03671, 0,06514, 0,09711 e −0,02079 N. Media 0,04454 N, RMSE 0,06216 N e massimo 0,09711 N. Questi quattro oggetti non caratterizzano da soli l’intero intervallo.

*03f, contatto su ATI Nano 17.* In `its/its_solver.py` l’ellissoide è fornito. `its/its_solver_completo.py` completa sfera, cilindro circolare e piano. Le unità sono N, mm e N mm.

+ Definisci la superficie con `set_surface` e porta le misure nello stesso riferimento. Scarta $norm(f)<10^(-3)$ N. Per la sfera poni $A=I$ nelle relazioni precedenti.
+ Per il cilindro attorno a $z$ poni $b=(f_x,f_y,0)^T$, $a=(0,0,m_z)^T$ e $L=R^2 norm(b)^2-m_z^2$. Rifiuta $L<=0$, altrimenti $K=-u/sqrt(L)$. Per $K!=0$ usa $c=(K^2 a+K b times m+u f)/(K norm(b)^2)$. Se $K=0$ interseca l’asse con la superficie.
+ Sul piano $z=h$ con normale $+z$ rifiuta $abs(f_z)<10^(-12)$ e calcola $c=((0,0,f_z)^T times m+h f_z f)/f_z^2$.
+ Rifiuta valori non finiti o $f^T n>=0$. Restituisci $c,n,-f^T n,f-(f^T n)n$ e $(m-c times f)^T n$.

#nota("Esito riproducibile")[Su una copia con la soluzione al posto dello scheletro, `tests/test_its.py` dà 13 prove superate e 4 fallite. Le quattro varianti di `test_fingertip_pose` passano `orientation` e `displacement`, assenti dal costruttore. L’errore precede il calcolo del contatto. Nessuna prova fisica è stata eseguita.]
Una misura interna conserva la risultante, ma perde la distribuzione locale. Per osservarne l’evoluzione conviene guardare direttamente la pelle del sensore.
#ripasso

*Perché la torsione non si ricava da $m$ da solo?* Il momento al polo contiene anche $c times f$. Solo il prodotto con $f$ elimina il braccio senza conoscere $c$.

*Come separare due intersezioni reali?* Si controlla il segno con la normale uscente. Nel modello unilaterale si conserva quella compressiva.

*Un centroide accurato implica pressione nota?* Distribuzioni diverse possono produrre la stessa forza e lo stesso momento. L’inversione recupera la loro rappresentazione equivalente.

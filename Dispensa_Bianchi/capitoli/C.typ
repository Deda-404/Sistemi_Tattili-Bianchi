#import "../stile.typ": *
#pagebreak(weak: true)
= Progettare e calibrare un sensore multiasse <cap-C>

== Che cosa arriva al polso?
#fonte("02-04_Force_Sensing_pp167-225.pdf · orig. 167–174 / loc. 1–8. Classificazione di Dahiya et al. a p. 167. Figure del polso e della croce attribuite nelle slide a Siciliano, Sciavicco, Villani e Oriolo, 2009.")

=== Dalla misura intrinseca alle sei componenti

Una pinza tiene un cilindro contro un piano. Vogliamo sapere quanto preme e se il contatto tende a far ruotare l'utensile. Una misura di forza lungo la sola normale non distingue un appoggio centrato da uno eccentrico con la stessa risultante. Per distinguere i due casi interessa anche il momento rispetto a un punto noto.

Nella classificazione di p. 167 è evidenziato il ramo del rilevamento tattile intrinseco. Accanto ai sensori di posizione articolare compaiono le celle di forza e momento. La stessa misura può servire alla percezione per l'azione, per esempio per regolare la forza di appoggio, oppure all'azione per la percezione, se si muove l'utensile per riconoscere una superficie. Il punto in cui si misura e lo scopo del movimento rispondono a domande diverse, come nel @cap-A.

La @fig-polso mostra un sensore da polso (_wrist force/torque sensor_) tra l'ultimo membro del manipolatore e l'organo terminale. Si distinguono due terne. La terna $s$ è solidale al sensore, la terna $c$ è associata al vincolo. Nel disegno cambiano sia l'orientazione degli assi sia la posizione dell'origine.

#ill("polso", 41%, [Dal polso alla superficie vincolata. Gli assi con pedice s appartengono al sensore e quelli con pedice c al vincolo. Fonte 02-04, p. 168.]) <fig-polso>

Tagliamo idealmente il collegamento in corrispondenza del sensore. Le azioni distribuite sulla sezione sono equivalenti, per l'equilibrio del corpo rigido, a una forza e a un momento rispetto a un polo. Chiameremo questa coppia ordinata di vettori *torsore delle azioni* (_wrench_). Fissiamo una volta per tutte il verso dell'azione trasmessa. Passare all'azione sull'altro corpo cambia il segno sia della forza sia del momento. Spostare il polo della stessa azione è un'operazione differente.

Per forze concentrate $bold(f)_i$ applicate nei punti $P_i$ e coppie pure $bold(m)_i$, tutte espresse nella stessa base, la riduzione all'origine $O_s$ dà
$ bold(f)=sum_i bold(f)_i, quad
 bold(mu)_s=sum_i (P_i-O_s) times bold(f)_i+sum_i bold(m)_i, quad
 bold(h)_s=vec(bold(f),bold(mu)_s) in RR^6 . $ <wrench>
Le differenze fra punti indicano vettori posizione in metri. I primi tre elementi di $bold(h)_s$ sono in N e gli ultimi tre in N m. La scrittura come vettore a sei componenti non rende omogenee le unità fisiche. Sommare senza pesi i quadrati delle sei componenti per confrontare due carichi renderebbe il risultato dipendente, per esempio, dalla scelta fra metri e millimetri.

La riduzione conserva le azioni risultanti, ma perde informazione sulla distribuzione. Due forze opposte collineari danno il caso di @serraggio. Due forze opposte non collineari formano invece una coppia che rimane anche se la risultante è nulla. Per attribuire la lettura al solo contatto con l'ambiente bisogna anche considerare peso dell'utensile e azioni inerziali durante il moto. Un azzeramento statico in una posa non compensa automaticamente il peso in una posa differente.

=== Requisiti meccanici del collegamento

Alla p. 169 il collegamento è affidato a elementi elastici sui quali sono incollate griglie estensimetriche. Un carico esterno si trasmette attraverso questi elementi, produce deformazioni locali e sbilancia i ponti del @cap-B. La struttura deve generare una risposta apprezzabile per qualunque direzione di carico che si desideri misurare. Una deformazione grande in una zona priva di griglie non garantisce un segnale utile.

Un secondo obiettivo, a p. 170, è il *disaccoppiamento strutturale*. Si cerca di far sì che una singola componente ecciti pochi canali in modo riconoscibile. Una geometria ideale potrebbe dedicare un canale a ciascuna azione. Nella realtà una barra può flettersi in più piani e la stessa componente può interessare più barre. Occorre distinguere il numero di canali che rispondono dalla quantità d'informazione indipendente contenuta nelle loro risposte.

#nota("Come leggere il requisito di p. 170")[
La slide collega il disaccoppiamento incompleto all'impiego di più di sei deformazioni significative. Questa è la scelta costruttiva illustrata subito dopo. In algebra lineare, sei misure accoppiate possono identificare sei carichi se la matrice quadrata è invertibile. Anche otto misure possono essere insufficienti se una combinazione di carichi rimane invisibile.
]

*Controesempio costruito in due dimensioni.* Supponiamo carichi normalizzati $p_1,p_2$ e due letture $v_1=p_1+p_2$, $v_2=p_1-p_2$. Entrambi i canali rispondono a entrambi i carichi. Eppure sommando le uscite troviamo $p_1=(v_1+v_2)/2$ e sottraendole $p_2=(v_1-v_2)/2$. Se sostituiamo la seconda lettura con $2(p_1+p_2)$, qualunque carico $(a,-a)$ dà uscita nulla. Aggiungere una terza lettura $3(p_1+p_2)$ non risolve il problema. È la stessa distinzione fisica fra somma e differenza usata per separare sforzo normale e flessione.

=== La croce di Malta e gli otto ponti

Nella @fig-barre un corpo centrale è collegato alla struttura esterna mediante quattro barre a sezione rettangolare. Si parte dalla barra in alto e si procede verso quella a sinistra, quella in basso e quella a destra. Le frecce $w_1,w_2$ sono associate alla prima barra, $w_3,w_4$ alla seconda, $w_5,w_6$ alla terza e $w_7,w_8$ alla quarta. Le frecce assiali e curve riferite alla terna del sensore indicano invece le componenti di forza e momento da ricostruire.

#ill("barre", 43%, [Croce di Malta. Le due letture per barra distinguono le flessioni secondo due direzioni. Fonte 02-04, p. 171.]) <fig-barre>

La p. 171 descrive una coppia di griglie su facce opposte come due rami di un ponte. Per leggere le due direzioni di flessione di ciascuna barra si considerano le due coppie di facce opposte della sezione rettangolare. Si contano così otto ponti e otto segnali, non otto componenti indipendenti di carico. Il principio è quello della @fig-flessuno. La deformazione longitudinale su una faccia cambia segno sull'altra nella flessione considerata. Cablandole in rami adiacenti si somma la risposta flettente e si cancella la parte comune ideale.

Nella @fig-croce la circuiteria di elaborazione del sensore combina i segnali dei ponti. Chiamiamo $bold(w)$ il vettore colonna delle otto letture rispetto allo zero e $K_"cal"$ la matrice di calibrazione. Usiamo questo simbolo per distinguere la ricostruzione dalla matrice diretta $C$ che introdurremo dopo.
$ bold(h)_s^s=K_"cal" bold(w), quad K_"cal" in RR^(6 times 8), quad
 bold(w) in RR^8, quad bold(h)_s^s=vec(bold(f)_s^s,bold(mu)_s^s) in RR^6 . $ <calibrazione-croce>

#ill("croce", 89%, [Matrice di calibrazione. Ogni riga produce una componente e ogni colonna pesa una lettura. Fonte 02-04, p. 172.]) <fig-croce>

L'apice $s$ indica la base in cui sono espresse le componenti. Il pedice identifica la riduzione al sensore. Le righe di forza della figura mostrano soltanto l'apice perché la forza risultante non cambia al variare del polo. Se le letture sono in volt, i pesi delle prime tre righe sono in N/V e quelli delle ultime tre in N~m/V. Con letture già convertite in deformazione cambiano le unità dei pesi. La slide non assegna valori numerici ai coefficienti $c_(i j)$.

Leggiamo tutte e sei le righe. Le coppie di letture dispari sulle barre orizzontali e verticali danno le due forze nel piano. Per la forza normale si combinano i quattro canali pari,
$ f_x^s=c_(1 3) w_3+c_(1 7) w_7, quad
 f_y^s=c_(2 1) w_1+c_(2 5) w_5, quad
 f_z^s=c_(3 2) w_2+c_(3 4) w_4+c_(3 6) w_6+c_(3 8) w_8 . $ <forze-croce>
I momenti intorno agli assi del piano dipendono da coppie di canali pari su lati opposti. Per il momento normale intervengono tutti i canali dispari,
$ mu_x^s=c_(4 4) w_4+c_(4 8) w_8, quad
 mu_y^s=c_(5 2) w_2+c_(5 6) w_6, quad
 mu_z^s=c_(6 1) w_1+c_(6 3) w_3+c_(6 5) w_5+c_(6 7) w_7 . $ <momenti-croce>
I segni effettivi sono nei coefficienti. Un segno più nella somma non implica che i due segnali siano usati con lo stesso verso. La lettura $w_4$, per esempio, può contribuire alla forza normale e al momento intorno a $x$. Se quel canale varia di $delta w_4$ per un offset, a parità di tutti gli altri le due componenti cambiano di $c_(3 4) delta w_4$ e $c_(4 4) delta w_4$. Questa lettura per colonne serve a prevedere la propagazione di un guasto.

*Esempio costruito.* Supponiamo che due segnali, già convertiti in forze, misurino 6 e 4 N lungo $+z$ a distanze rispettivamente $+"0,04"$ e $-"0,04"$ m lungo $y$. Per @wrench la forza totale è 10 N e il momento intorno a $x$ vale $"0,04"(6-4)="0,08"$ N m. Scambiando le forze rimane 10 N e il momento diventa −0,08 N m. È un modello a due contributi che illustra come somma e differenza distinguano carichi diversi. Non assegna valori alla calibrazione della croce reale.

=== Dal sensore al vincolo. Quale vettore entra nel prodotto vettoriale?

Torniamo alla @fig-polso. Siano $O_s,O_c$ le due origini. Definiamo $R=R_s^c in RR^(3 times 3)$ come la rotazione che porta in coordinate $c$ le componenti espresse in $s$. Le colonne sono gli assi unitari della terna $s$ espressi in $c$. Poiché le due terne sono ortonormali e destrorse, $R^T R=I_3$ e $det R=1$. Indichiamo con $bold(r)=bold(r)_(c s)^c$ il vettore *dal nuovo polo al vecchio*, ossia $O_s-O_c$ espresso in $c$.

Per una forza applicata nel punto $P$ scomponiamo il braccio $P-O_c=(O_s-O_c)+(P-O_s)$. Dopo aver espresso tutti i vettori nella base $c$, la distributività del prodotto vettoriale dà un termine $bold(r) times bold(f)^c$ e il momento originariamente calcolato in $O_s$, ruotato in $c$. La stessa costruzione vale per ogni forza. Le coppie pure si ruotano senza aggiungere termini di trasporto. Sommando,
$ bold(f)_c^c=R bold(f)_s^s, quad
 bold(mu)_c^c=R bold(mu)_s^s+bold(r) times (R bold(f)_s^s) . $ <trasporto>

Per scrivere il prodotto come matrice definiamo l'operatore antisimmetrico $S$. La p. 174 usa le componenti di un vettore generico indicato con $omega$. Scriviamolo per un vettore $bold(a)$ in modo da poterlo applicare a un braccio senza suggerire che si tratti di una velocità angolare.
$ S(bold(a))=mat(0,-a_z,a_y;a_z,0,-a_x;-a_y,a_x,0), quad
 S(bold(a)) bold(u)=vec(a_y u_z-a_z u_y,a_z u_x-a_x u_z,a_x u_y-a_y u_x)=bold(a) times bold(u) . $ <antisimmetrica>
La trasposta soddisfa $S(bold(a))^T=-S(bold(a))$. Applicando @antisimmetrica alla @trasporto si ottiene la trasformazione di p. 173,
$ vec(bold(f)_c^c,bold(mu)_c^c)=mat(R,0;S(bold(r))R,R) vec(bold(f)_s^s,bold(mu)_s^s) . $ <polo>

Ciascun blocco è $3 times 3$ e l'intera matrice è $6 times 6$. Lo zero in alto a destra esprime l'indipendenza della forza dalla coppia. Il blocco in basso a sinistra ha unità di lunghezza. L'ordine $S(bold(r))R$ è obbligato dalla scelta di esprimere il braccio in $c$. Si può scrivere $R S(R^T bold(r))$ se si trasforma prima il braccio in $s$. Infatti le rotazioni proprie conservano il prodotto vettoriale. Usare semplicemente $R S(bold(r))$ mescolerebbe componenti espresse in basi differenti.

*Controllo inverso.* Per tornare al sensore occorre ruotare con $R^T$ e usare il braccio opposto, espresso ora in $s$. Sottraiamo il contributo di trasporto prima di ruotare il momento,
$ bold(f)_s^s=R^T bold(f)_c^c, quad
 bold(mu)_s^s=R^T (bold(mu)_c^c-S(bold(r)) bold(f)_c^c) . $ <polo-inverso>
Con origini coincidenti restano solo le rotazioni. Con orientazioni uguali resta il trasporto del momento. Se la risultante è nulla il momento della coppia pura è indipendente dal polo. Anche con forza non nulla uno spostamento del polo parallelo alla forza lascia invariato il momento.

=== Esempio con cambio simultaneo di orientazione e origine

Supponiamo che l'asse $x_s$ punti lungo $y_c$, che $y_s$ punti lungo $-x_c$ e che gli assi $z$ coincidano in direzione. La rotazione trasforma la terna di componenti $(u_x,u_y,u_z)$ in $(-u_y,u_x,u_z)$. Siano $bold(f)_s^s=(10,0,0)^T$ N, $bold(mu)_s^s=(0,0,1)^T$ N m e $bold(r)=(0,0,20)^T$ cm, ossia 0,20 m lungo $+z_c$.

Nel vincolo la forza diventa $(0,10,0)^T$ N. Il momento iniziale conserva le componenti perché è lungo l'asse di rotazione. Il contributo del braccio ha componente $x$ pari a $0 dot 0-"0,20" dot 10=-2$ N m e le altre componenti nulle. Il momento finale è $(-2,0,1)^T$ N m. Nell'inversa si sottrae $(-2,0,0)^T$ e si ritrova il momento iniziale. Il segno è verificabile anche con la regola della mano destra, perché $bold(e)_z times bold(e)_y=-bold(e)_x$.

#nota("Che cosa rimane costante a contatto avvenuto?")[
La p. 174 associa la costanza delle quantità cerchiate alla quiete dell'organo terminale. Per un vincolo fisso la quiete dopo il contatto rende costanti rotazione e braccio. La condizione geometrica generale è una posa relativa costante. Anche due terne in moto solidale possono soddisfarla. Una trasformazione costante non implica una forza costante. Si può aumentare la spinta su un appoggio senza modificarne apprezzabilmente la posa.
]

La misura completa richiede dunque due operazioni. Prima la calibrazione traduce otto letture in sei componenti nel riferimento del sensore. Poi la geometria le esprime rispetto al vincolo. Per progettare il sensore dobbiamo percorrere la prima operazione nel verso opposto e chiederci quali segnali generi un carico assegnato.

== Quali errori amplifica l’inversione?
#fonte("02-04_Force_Sensing_pp167-225.pdf · orig. 175-196 / loc. 9-30")

Per scegliere geometria, materiale, rigidezze e pose delle griglie serve il modello *diretto*. Il vettore $p in RR^n$ contiene carichi normalizzati per i rispettivi massimi nominali. Le $m$ misure $v$ soddisfano idealmente
$ v=C p, quad v_i=sum_(j=1)^n C_(i j) p_j, quad v_"reale"=(C+delta C)p+delta v . $ <diretto>
Qui $C in RR^(m times n)$ è la matrice di cedevolezza (_compliance matrix_) o caratteristica. Ogni colonna è la risposta a un carico unitario normalizzato. L’identificabilità richiede rango $n$, quindi $m>=n$. Errori sul modello elastico, calibrazione, non linearità e incollaggio alterano $C$. Rumore elettrico, conversione e amplificazione perturbano le letture.

Per $m=n$ il sensore è minimale e $p=C^(-1)v$. Con norma euclidea e norma indotta definiamo $epsilon_z=norm(delta z)/norm(z)$ per $z=v,C,p$ non nulli. La stima di perturbazione usata nelle slide è
$ N_C=norm(C) norm(C^(-1))=sigma_max/sigma_min, quad epsilon_p <= (epsilon_v+epsilon_c) N_C/(1-N_C epsilon_c). $ <cond>
#nota("Derivazione ricostruita")[Per il sistema perturbato $(C+delta C)(p+delta p)=v+delta v$ si ha $C delta p=delta v-delta C(p+delta p)$. Applichiamo $C^(-1)$, la disuguaglianza triangolare e $norm(v)<=norm(C) norm(p)$. Dividendo per $norm(p)$ risulta $epsilon_p<=N_C(epsilon_v+epsilon_c+epsilon_c epsilon_p)$. Si può isolare l’errore solo per $N_C epsilon_c<1$.]
Le pp. 185–188 indicano il fattore di propagazione $K_p$ con limite superiore $N_C/(1-N_C epsilon_c)$. Non è un errore osservato. A tecnologia fissata il limite cresce con $N_C>=1$. Il minimo si raggiunge per colonne ortogonali di uguale norma. Allora il limite è $1/(1-epsilon_c)$, vicino a 1 per piccoli errori.

Le pp. 189–192 distinguono la riduzione degli errori di base, intervenendo su trasduttori, circuiti, fabbricazione e taratura, dal contenimento della loro amplificazione attraverso geometria e orientamento delle griglie. La prima strada può aumentare i costi. Raddoppiando $C$ raddoppiano tutti i valori singolari. Il rapporto resta uguale ma il segnale raddoppia. Il condizionamento misura quindi l’equilibrio tra direzioni, mentre occorre imporre separatamente una sensibilità minima. Per la configurazione minimale le pp. 224–225 usano $F(C,I)=(epsilon_c+epsilon_v)K_p(C)$, con $F^* <= (epsilon_c+epsilon_v)/(1-epsilon_c)$ se il minimo condizionamento è raggiungibile. Il progetto minimizza $F(x)$ con disuguaglianze $g_i(x)<=0$, uguaglianze $h_j(x)=0$ e limiti $x_(i,"inf")<=x_i<=x_(i,"sup")$. Un algoritmo accurato non recupera l’informazione persa in una direzione debolmente osservata.
== Dalla ridondanza ai minimi quadrati
#fonte("02-04_Force_Sensing_pp167-225.pdf · orig. 197-205 / loc. 31-39   •   03b_Least-Squares Regression_2026.pdf · orig. 1-22 / loc. 1-22")

Aggiungiamo a $C_1=I_2$ una seconda lettura della prima componente. La nuova matrice $C_2=mat(1,0;1,0;0,1)$ ha valori singolari $sqrt(2),1$. Il condizionamento peggiora da 1 a $sqrt(2)$, ma possiamo mediare due letture. Per $m>n$ il dato rumoroso è in genere esterno allo spazio colonnare. Occorre scegliere come ricondurlo a una misura compatibile.

Una matrice di combinazione $M in RR^(n times m)$ con $det(M C)!=0$ trasforma il problema in uno quadrato. Una selezione $M=[I quad 0]$ usa solo i primi $n$ canali, se indipendenti. Con $M=C^T$ si ottengono i minimi quadrati (_least squares_, LS).
$ tilde(p)=(M C)^(-1)M v, quad hat(p)=(C^T C)^(-1) C^T v=C^dagger v . $ <ls>
Infatti minimizzando $norm(v-C p)^2$ il gradiente è $-2C^T(v-C p)$. Il residuo è ortogonale alle colonne di $C$. Poiché $z^T C^T C z=norm(C z)^2>0$ per $z!=0$ e rango pieno, la soluzione è unica. La proiezione della misura è $C hat(p)$, di dimensione $m$, mentre $hat(p)$ ha dimensione $n$.

*Integrazione dalla nota utile 03b.* Il modello statistico $y_i=f(x_i;theta)+epsilon_i$ distingue scarto ignoto e residuo osservabile $e_i=y_i-hat(y)_i$. Per $hat(y)_i=a_0+a_1 x_i$ minimizziamo $S_r=sum e_i^2$. Le derivate rispetto ai coefficienti impongono $sum e_i=0$ e $sum x_i e_i=0$. Con $N$ coppie e righe $[1,x_i]$ della matrice $X$ si ha $X^T X beta=X^T y$.
$ a_1=(N sum x_i y_i-sum x_i sum y_i)/(N sum x_i^2-(sum x_i)^2), quad a_0=overline(y)-a_1 overline(x), quad R^2=1-S_r/(sum (y_i-overline(y))^2). $ <reg>
Un ingresso costante annulla il denominatore della pendenza. Con uscite costanti è invece indefinito questo $R^2$. Per 0, 5, 10, 15, 20 N e 0,15, 0,64, 1,14, 1,63, 2,15 V si ottiene $hat(y)=0,144+0,0998 x$, $R^2 approx 0,9999$. Sui dati di stima con intercetta, $0<=R^2<=1$ perché la media è già un candidato. Fuori campione può essere negativo.

Nel quartetto di Anscombe, $R^2$ simili nascondono curvature e punti influenti. Aggiungere colonne $x^2,...,x^p$ mantiene la linearità nei coefficienti. Con $N$ ascisse distinte si può interpolare con grado al più $N-1$. Un polinomio di grado $p>=2$ ha al massimo $p-2$ flessi per il grado della derivata seconda. Scegliere il grado dai residui e dall’errore su dati indipendenti evita di confondere interpolazione e capacità predittiva.
== Errore di proiezione e di soluzione
#fonte("02-04_Force_Sensing_pp167-225.pdf · orig. 206-212 / loc. 40-46   •   03_Optimal_Desing_redundant sensors_case_Additional_Slides.pdf · orig. 1-25 / loc. 1-25")

La ridondanza introduce due problemi. Il dato viene combinato e il sistema ridotto viene invertito. Scriviamo $epsilon_m=norm(Delta M)/norm(M)$, $epsilon_(m v)=norm(Delta(M v))/norm(M v)$ e analogamente $epsilon_(m c)$ per $M C$. Al primo ordine $Delta(M v) approx M Delta v+Delta M v$ e $Delta(M C) approx M Delta C+Delta M C$. Trascurando prodotti di perturbazioni, per submoltiplicatività,
$ epsilon_(m v) <= (norm(M) norm(v))/norm(M v) (epsilon_m+epsilon_v), quad epsilon_(m c) <= (norm(M) norm(C))/norm(M C) (epsilon_m+epsilon_c). $ <proiezione>
Sia $M=U Sigma V^T$ con $r$ valori singolari positivi. Se $v$ è ortogonale al nucleo di $M$, si può espandere $v=sum_(i=1)^r alpha_i v_i$ nei vettori singolari destri attivi. Per ortonormalità,
$ norm(M v)^2=sum_(i=1)^r sigma_i^2 alpha_i^2 >= sigma_r^2 norm(v)^2, quad N_M=norm(M) norm(M^dagger)=sigma_1/sigma_r . $ <svd>
#nota("Ipotesi da controllare")[In 03, pp. 8–10, da $v=C p$ e $M v=0$ segue $p=0$ se $M C$ è invertibile. Questo prova intersezione nulla, non ortogonalità. Controesempio ricostruito con $C=(1,1)^T$ e $M=(1,0)$, per cui $M C=1$ ma $(1,1)^T$ ha una componente lungo $(0,1)^T$. Per $M=C^T$ il dato ideale appartiene invece a $ker(C^T)^perp$ perché $z^T C p=0$ quando $C^T z=0$.]
Sotto l’ipotesi indicata si può sostituire il primo rapporto di @proiezione con il limite $N_M$. Si applica quindi @cond a $M C$. Per confrontare architetture si assumono errori relativi elementari confrontabili a tecnologia fissata.
$ epsilon_p <= [(norm(M) norm(C))/norm(M C)(epsilon_c+epsilon_m)+N_M(epsilon_v+epsilon_m)] K_p(M C). $ <obiettivo>
Per LS si ha $norm(C^T C)=norm(C)^2$, $epsilon_m=epsilon_c$, $N_M=N_C$ e i valori singolari della matrice normale sono i quadrati di quelli di $C$. Segue la forma delle pp. 211–212 e 03 pp. 21–25, con $2N_C^2 epsilon_c<1$.
$ epsilon_p <= [(2+N_C)epsilon_c+N_C epsilon_v] N_C^2/(1-2 N_C^2 epsilon_c). $ <condls>
Solo per $2N_C^2 epsilon_c << 1$ il fattore finale si approssima con $N_C^2$. Aggiungere un canale nella direzione debole può ridurre $N_C$. La dipendenza quadratica del sistema normale impone comunque attenzione.
== Dove incollare due griglie su una mensola?
#fonte("02-04_Force_Sensing_pp167-225.pdf · orig. 213-225 / loc. 47-59   •   03a_Derivation_of_compliance_matrix_Minimal_Realization_Notes.pdf · orig. 1-4 / loc. 1-4")

Riprendiamo il caso minimale con la derivazione della nota utile 03a. Le distanze $x_3,x_4$ sono misurate dall’estremità libera. La figura fissa anche il verso del carico trasversale.
#ill("trave", 76%, [Mensola a due griglie opposte · 03a degli utili, p. 1]) <fig-trave>
Per piccole deformazioni elastiche di una trave di Euler–Bernoulli, $A=x_1 x_2$ e $J=x_1 x_2^3/12$ con base $x_1$ e altezza $x_2$. Il carico assiale $p_1$ produce $p_1/(E A)$ su entrambe le facce. A distanza $d$ il momento $p_2 d$ produce tensione $p_2 d y/J$. Posto $y=plus.minus x_2/2$ e sommando,
$ vec(v_1,v_2)=mat(a,k x_3;a,-k x_4) vec(p_1/p_(1,max),p_2/p_(2,max)), quad a=p_(1,max)/(E A), quad k=(p_(2,max)x_2)/(2E J). $ <trave>
$a$ è adimensionale e $k$ è in metri inversi. Con $M=I$ si ha $epsilon_m=0$, $N_M=1$. Per $N_C=1$ le colonne devono essere ortogonali e avere la stessa norma. Si ottiene $a k(x_3-x_4)=0$ e, per $x_3=x_4=x$ e carichi nominali positivi, $2 a^2=2 k^2 x^2$. Dunque
$ x=a/k=(2J p_(1,max))/(A x_2 p_(2,max))=x_2/6 p_(1,max)/p_(2,max). $ <posizione>
Il progetto deve restare realizzabile. Con lunghezza $l$, tensione ammissibile $sigma_"adm"$ e freccia limite $f_max$ si impongono i vincoli di p. 214.
$ p_(1,max)/A+(p_(2,max) l x_2)/(2J)<=sigma_"adm", quad (p_(2,max) l^3)/(3E J)<=f_max . $ <limiti>
Si aggiungono $p_(1,min)/(E A)>=xi_min$, $p_(2,min)x_2 x_i/(2E J)>=xi_min$ e $0<=x_i<=l$ per le posizioni previste. La figura generale include anche $x_5$. Nel minimale bastano due griglie. Se più sezioni sono ammissibili si può privilegiare la sensibilità. Se nessuna lo è occorre minimizzare con vincoli o cambiare geometria, materiale, campo o ridondanza. Con la risultante ricostruita resta da localizzarne l’origine sulla superficie.
#ripasso

*Perché normalizzare i carichi?* Una variazione di unità scala le colonne e può alterare il condizionamento. Con i massimi nominali si confrontano frazioni del campo operativo.

*Quale informazione manca se le due griglie coincidono sulla stessa faccia?* Due righe identiche hanno rango uno. Si osserva una sola combinazione di trazione e flessione.

*Quale segno rivela la flessione?* Con griglie opposte ed equidistanti la differenza vale $2k x$ volte la forza trasversale normalizzata. La somma seleziona invece il carico assiale.

#import "../stile.typ": *
#pagebreak(weak: true)
= Progettare e calibrare un sensore multiasse <cap-C>

== Che cosa arriva al polso?
#fonte("02-04_Force_Sensing_pp167-225.pdf · orig. 167-174 / loc. 1-8")

Se una pinza spinge su un vincolo, la forza produce anche un momento rispetto al polso. Il capitolo precedente permette di leggere deformazioni scalari. Servono ora sei informazioni indipendenti per distinguere tre forze in N e tre momenti in N m.

Il sensore da polso (_wrist force/torque sensor_) collega l’ultimo membro al terminale. Si cerca di far deformare pochi elementi per ogni componente senza lasciare direzioni invisibili. Nella croce di Malta (_Maltese Cross_) quattro barre rettangolari portano coppie di estensimetri su facce opposte. Gli otto ponti producono le letture $w_1,...,w_8$. Nella figura le colonne sono letture e le righe componenti del carico.
#ill("croce", 88%, [Ricostruzione delle sei componenti dagli otto segnali · 02-04, p. 172 · Siciliano et al., 2009]) <fig-croce>
Per esempio $f_x^s=c_13 w_3+c_17 w_7$ e $f_z^s=c_32 w_2+c_34 w_4+c_36 w_6+c_38 w_8$. La matrice di calibrazione è $6 times 8$. Le posizioni degli zeri descrivono quali uscite sono combinate nella struttura mostrata.

Sia $R=R_s^c$ la rotazione dalle coordinate del sensore $s$ a quelle del vincolo $c$ e $r=r_(c s)^c$ il vettore dall’origine di $c$ a quella di $s$, espresso in $c$. Il momento cambia anche di polo.
$ vec(f_c^c,mu_c^c)=mat(R,0;S(r)R,R) vec(f_s^s,mu_s^s), quad S(r)=mat(0,-r_z,r_y;r_z,0,-r_x;-r_y,r_x,0). $ <polo>
Infatti $S(r)u=r times u$. Per origini coincidenti restano solo le rotazioni. Durante il moto relativo la trasformazione va aggiornata.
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

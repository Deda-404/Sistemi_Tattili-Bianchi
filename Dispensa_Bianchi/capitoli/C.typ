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
#fonte("02-04_Force_Sensing_pp167-225.pdf · orig. 175–196 / loc. 9–30. Le pp. 175–176 rimandano al criterio di A. Bicchi, MIT AI Lab Memo 1263, 1990.")

=== Il problema di progetto precede la taratura

Nella croce di Malta abbiamo assunto noti i pesi di calibrazione. Ora immaginiamo che il sensore sia ancora da costruire. Dove conviene incollare le griglie? Quali dimensioni dare alle barre? A parità di rumore, con quale geometria e quale elaborazione l'errore nel carico stimato rimane più piccolo? La domanda di p. 176 richiede di collegare la meccanica della struttura all'inversione dei dati.

Raccogliamo in $bold(x)=(x_1,...,x_r)^T$ le $r$ variabili di progetto. Possono rappresentare spessori, lunghezze, posizioni, orientamenti delle griglie, proprietà dei materiali e parametri strutturali. Le unità dipendono dalla singola variabile. Indichiamo con $F$ la funzione scalare che si vuole ridurre. In questo paragrafo $F$ è un costo di progetto. La formulazione di p. 177 è
$ min_(bold(x)) F(bold(x)) quad "con" quad
 g_i (bold(x))<=0, quad h_j (bold(x))=0, quad x_(k,"inf")<=x_k<=x_(k,"sup") . $ <progetto>
La slide numera le disuguaglianze da 1 a $p$, le uguaglianze da 1 a $q$ e i limiti da 1 a $r$. Il conteggio $p$ va distinto dal vettore dei carichi $bold(p)$. Una tensione massima ammissibile si scrive $g_1=sigma_max-sigma_"adm"<=0$. Analogamente una freccia massima limita lo spostamento. Per imporre una sensibilità minima $S_min$ il verso cambia, dunque $g_3=S_min-S(bold(x))<=0$. Un'uguaglianza può imporre che due griglie stiano alla medesima distanza dall'incastro. I limiti sulle variabili escludono, per esempio, posizioni oltre la lunghezza della barra.

L'insieme dei punti che rispettano simultaneamente le condizioni è la regione ammissibile. Una geometria che separa perfettamente i carichi ma supera la tensione ammissibile non è una soluzione. Se la regione è vuota, cambiare algoritmo di minimizzazione non permette di soddisfare vincoli incompatibili.

=== Normalizzare forze e momenti

Scegliamo $n<=6$ componenti da misurare e indichiamo con $bold(l) in RR^n$ i valori fisici. Per ciascuna fissiamo un massimo nominale positivo $l_(j,"max")$ nella stessa unità della componente. Sia $D$ la matrice diagonale $n times n$ di questi valori. La normalizzazione di p. 178 equivale a
$ p_j=l_j/l_(j,"max"), quad bold(p)=D^(-1) bold(l), quad bold(l)=D bold(p) . $ <normalizzazione>
Un carico a metà della portata ha componente normalizzata 0,5 sia che si tratti di 50 N su 100 N sia che si tratti di 1 N m su 2 N m. La normalizzazione non rende ammissibile ogni combinazione di massimi simultanei. I vincoli strutturali possono escluderne alcune.

Siano $m$ i canali e $bold(v) in RR^m$ le loro letture dopo la sottrazione dello zero. Nel campo lineare, se la legge in unità fisiche è $bold(v)=A bold(l)$, sostituendo $bold(l)=D bold(p)$ si trova $C=A D$. Per le pp. 178–180 la *matrice di cedevolezza* o *matrice caratteristica* (_compliance matrix_) così definita ha $m$ righe e $n$ colonne,
$ bold(v)=C bold(p), quad v_i=sum_(j=1)^n C_(i j) p_j, quad
 C_(i j)=(partial v_i)/(partial p_j)=A_(i j) l_(j,"max") . $ <diretto>

Il coefficiente $C_(i j)$ esprime la risposta del canale $i$ alla componente $j$ unitaria normalizzata. Se si leggono volt, ha unità di volt. Se si leggono deformazioni, è adimensionale. Questo uso della parola cedevolezza include la posizione e l'orientamento dei trasduttori e l'eventuale scala di lettura. Non si può attribuire automaticamente a ogni elemento l'unità m/N di una cedevolezza traslazionale.

*Esempio costruito.* Due ponti in millivolt rispondono a una forza e a un momento. Le colonne fisiche sono $(2,2)^T dot 10^(-2)$ mV/N e $(1,-1)^T$ mV/(N m). Con portate di 100 N e 2 N m,
$ C=mat("0,02",1;"0,02",-1) mat(100,0;0,2)=mat(2,2;2,-2), quad
 C vec("0,50","0,25")=vec("1,50","0,50") " mV" . $ <esempio-normalizzato>
Il carico rappresenta 50 N e 0,5 N m. La prima lettura somma i contributi e la seconda li sottrae. Se si esprimesse il momento in N mm, la seconda colonna fisica verrebbe divisa per 1000 e la portata moltiplicata per 1000. Il loro prodotto rimarrebbe invariato. Cambiare invece la portata fisica richiesta modifica il problema e può cambiare il condizionamento.

=== Rango e visibilità dei carichi

Per leggere una colonna di $C$ basta applicare il vettore unitario $bold(e)_j$. Infatti $C bold(e)_j$ seleziona la risposta al solo carico $j$ al suo massimo nominale. Una riga descrive invece come un singolo canale combina tutti i carichi. Materiale e geometria determinano il campo di deformazione. Posizione e orientamento determinano quali proiezioni di quel campo vengono misurate.

Perché a p. 180 si richiede rango $n$? Due carichi distinti $bold(p)_1,bold(p)_2$ produrrebbero gli stessi dati se $C(bold(p)_1-bold(p)_2)=bold(0)$. Per escluderlo su tutto lo spazio dei carichi l'unico vettore annullato da $C$ deve essere il vettore nullo. Per il teorema rango-nullità,
$ dim ker C=n-"rank"(C), quad
 ker C=lr(\{bold(0)\}) quad <=> quad "rank"(C)=n quad => quad m>=n . $ <rango-c>
La sola condizione $m>=n$ non basta. Due colonne uguali sono entrambe non nulle, ma alla loro differenza corrisponde una direzione invisibile. Anche controllare separatamente tutte le singole componenti senza confrontarne le firme sui canali non basta.

Con $m=n$ il sensore è *minimale* nel senso delle pp. 183–184. Se il rango è pieno esiste $C^(-1)$ e $bold(p)=C^(-1) bold(v)$. Con $m>n$ l'applicazione può ancora essere iniettiva ma non copre tutto $RR^m$. Un vettore di misure affetto da rumore può non corrispondere esattamente ad alcun carico. È la situazione che motiverà i minimi quadrati.

=== Due ingressi dell'errore

Osserviamo la mensola della @fig-errori-sensore. Sotto la barra si riconoscono una discretizzazione del corpo deformato, la taratura mediante un carico noto, il dettaglio del collegamento fra superficie e griglia e una curva che si allontana dalla retta. Lungo il filo si riconoscono invece un disturbo, il campionamento e una lettura a gradini. Le pp. 181–182 raggruppano le prime cause sotto la variazione della matrice e le seconde sotto la variazione delle letture.

#ill("errori-sensore", 78%, [Origine meccanica e strumentale degli errori. Fonte 02-04, p. 181, illustrazione senza i riquadri sovrapposti.]) <fig-errori-sensore>

Scriviamo $delta C in RR^(m times n)$ per lo scarto della caratteristica effettiva da quella nominale e $delta bold(v) in RR^m$ per la perturbazione additiva. La prima può riassumere errori del modello elastico, taratura incerta, risposta non lineare e rigidezza imperfetta dell'adesivo. La seconda può includere rumore elettrico, rumore dell'amplificatore e quantizzazione. Se la non linearità è importante, una matrice di scarto costante è soltanto una descrizione locale.
$ bold(v)_"mis"=(C+delta C) bold(p)+delta bold(v),
 quad bold(v)_"mis"-bold(v)=delta C bold(p)+delta bold(v) . $ <modello-reale>
Con carico nullo il primo termine dell'errore si annulla, mentre un offset elettrico può restare. Un errore di guadagno dell'amplificatore, pur avendo origine elettronica, è più naturalmente incluso nella matrice se agisce in proporzione al segnale. La scelta dipende dal modo in cui l'errore entra nel modello.

Definiamo le norme impiegate nel seguito. Per un vettore reale $bold(z)$ la norma euclidea è $sqrt(sum_i z_i^2)$. Per una matrice usiamo la norma indotta, il massimo allungamento di un vettore unitario. In queste norme, per dati nominali non nulli, le quantità di p. 182 sono
$ norm(C)_2=max_(norm(bold(u))_2=1) norm(C bold(u))_2, quad
 epsilon_v=norm(delta bold(v))/norm(bold(v)), quad epsilon_c=norm(delta C)/norm(C), quad
 epsilon_p=norm(delta bold(p))/norm(bold(p)) . $ <errori-relativi>
Nelle tre frazioni è sottinteso il pedice 2. La lettera $epsilon$ rappresenta qui un errore relativo, distinto dalla deformazione meccanica. Per confrontare canali con unità o scale differenti si devono scegliere scale coerenti anche sulle uscite. A carico nullo l'errore relativo non è definito. In prossimità dello zero sono più adatti un limite assoluto o un errore riferito alla portata.

=== Quale matrice viene invertita?

*Primo esperimento.* Supponiamo di avere costruito il sensore con caratteristica effettiva $C+delta C$ e di usare per il calcolo la matrice nominale invertibile $C$. La stima è $hat(bold(p))=C^(-1) bold(v)_"mis"$. Sostituiamo @modello-reale, sottraiamo il carico vero e poniamo $delta bold(p)=hat(bold(p))-bold(p)$,
$ delta bold(p)=C^(-1)(delta C bold(p)+delta bold(v)), quad
 epsilon_p<=norm(C^(-1)) norm(C)(epsilon_c+epsilon_v) . $ <inversa-nominale>
Per ottenere il limite abbiamo applicato la disuguaglianza triangolare, $norm(C^(-1) bold(u))<=norm(C^(-1)) norm(bold(u))$ e $norm(bold(v))<=norm(C) norm(bold(p))$. Quest'ultima proprietà segue dividendo il vettore non nullo per la sua norma e usando la definizione di @errori-relativi. Qui si inverte $C$, che è fissata. Non compare un denominatore di perturbazione.

*Secondo esperimento.* Consideriamo ora l'incertezza sulla matrice che entra nel sistema risolto. Confrontiamo il problema nominale $C bold(p)=bold(v)$ e quello con matrice e termine noto perturbati. Qui $delta C$ designa la variazione della matrice usata nella soluzione. È la convenzione con cui si ricostruisce il limite di p. 186,
$ (C+delta C)(bold(p)+delta bold(p))=bold(v)+delta bold(v)
 quad => quad C delta bold(p)=delta bold(v)-delta C bold(p)-delta C delta bold(p) . $ <sistema-perturbato>
Il segno della perturbazione di matrice e il prodotto $delta C delta bold(p)$ distinguono questo confronto dal precedente. Non bisogna sommare i due limiti come se le due prove fossero errori indipendenti della stessa misura.

Applichiamo $C^(-1)$, prendiamo la norma e usiamo la disuguaglianza triangolare,
$ norm(delta bold(p))<=norm(C^(-1))(norm(delta bold(v))+norm(delta C)(norm(bold(p))+norm(delta bold(p)))) . $ <triangolare-c>
Dividiamo per $norm(bold(p))$. Nel primo addendo $norm(delta bold(v))/norm(bold(p))=epsilon_v norm(bold(v))/norm(bold(p))<=epsilon_v norm(C)$. Nel secondo usiamo $norm(delta C)=epsilon_c norm(C)$. Raccogliendo il prodotto delle norme, detto *numero di condizionamento*, si ottiene
$ N_C=norm(C) norm(C^(-1)), quad
 epsilon_p<=N_(C) (epsilon_v+epsilon_c+epsilon_c epsilon_p) . $ <prima-stima>
Portiamo a sinistra il termine contenente l'incognita. Rimane $(1-N_C epsilon_c)epsilon_p<=N_(C) (epsilon_v+epsilon_c)$. Per dividere senza cambiare il verso occorre un coefficiente strettamente positivo,
$ N_C epsilon_c<1 quad => quad
 epsilon_p <= (N_C (epsilon_v+epsilon_c))/(1-N_C epsilon_c) . $ <cond>

*Perché la condizione è anche una garanzia di invertibilità?* Se $(C+delta C)bold(z)=bold(0)$, allora $bold(z)=-C^(-1)delta C bold(z)$. Passando alla norma si trova $norm(bold(z))<=N_C epsilon_c norm(bold(z))$. Se $N_C epsilon_c<1$ l'unica possibilità è $bold(z)=bold(0)$. La matrice perturbata quadrata ha quindi nucleo nullo. Il mancato rispetto della condizione non dimostra che la matrice sia singolare. Significa che questo argomento non assicura più l'invertibilità né fornisce un limite finito sull'errore.

=== Il limite peggiore e la singola misura

Per $epsilon_c+epsilon_v>0$ leggiamo la relazione di p. 185 come definizione del fattore effettivo $K_p$. La notazione $K_(p) (C)$ evidenzia la matrice di progetto e lascia impliciti i dati e i disturbi. Indichiamo con $B$ la maggiorazione delle pp. 186–188,
$ K_p=epsilon_p/(epsilon_v+epsilon_c)<=B(N_C), quad
 B(t)=t/(1-t epsilon_c), quad 1<=t<1/epsilon_c . $ <fattore-effettivo>
Per $epsilon_c=0$ si intende $B(t)=t$ per ogni $t>=1$. Perché $N_C>=1$? L'identità lascia invariato qualsiasi vettore unitario, quindi $1=norm(I)=norm(C C^(-1))<=norm(C)norm(C^(-1))$. Questo ragionamento limita dal basso il *numero di condizionamento*. Dalla disuguaglianza superiore per $K_p$ non segue invece $K_p>1$ per ogni prova, come potrebbe suggerire la p. 188.

*Prova con disturbi ortogonali.* Usiamo uscite in una comune unità di lettura, $C="diag"(1,10^(-2))$, $delta C=0$. La prima direzione ha risposta cento volte più grande della seconda. Indichiamo con $bold(e)_1,bold(e)_2$ i due vettori della base canonica. In entrambi i casi imponiamo un disturbo di ampiezza pari allo 0,1% della norma del segnale.

- Con $bold(p)=bold(e)_2$ si legge $bold(v)="0,01" bold(e)_2$. Prendiamo $delta bold(v)=10^(-5) bold(e)_1$. L'inversa non cambia la prima componente, dunque $epsilon_p=10^(-5)$ e $K_p="0,01"$.
- Con $bold(p)=bold(e)_1$ si legge $bold(v)=bold(e)_1$. Prendiamo $delta bold(v)=10^(-3) bold(e)_2$. L'inversa moltiplica la seconda componente per cento, dunque $epsilon_p="0,1"$ e $K_p=100$. Si raggiunge il limite.

La peggior combinazione ha segnale nominale sulla direzione più sensibile e disturbo sulla direzione che l'inversione amplifica di più. Anche un'ottima taratura può quindi lasciare un errore rilevante, come sottolinea p. 187. Con la stessa matrice e $epsilon_c="0,009"$ il limite $B(100)$ salirebbe a 1000. Già con $epsilon_c="0,01"$ la perturbazione $delta C="diag"(0,-10^(-2))$ cancellerebbe una colonna.

=== Come riconoscere una matrice ottima

La matrice simmetrica $C^T C$ ammette una base ortonormale di autovettori $bold(q)_i$. I corrispondenti autovalori sono non negativi perché $bold(z)^T C^T C bold(z)=norm(C bold(z))^2$. Le loro radici quadrate, in ordine decrescente, sono i *valori singolari* $sigma_1,...,sigma_n$. Espandiamo un carico unitario nella base appena scelta,
$ bold(u)=sum_i a_i bold(q)_i, quad sum_i a_i^2=1, quad
 norm(C bold(u))^2=bold(u)^T C^T C bold(u)=sum_i sigma_i^2 a_i^2 . $ <direzioni-c>
L'ultima somma è una media pesata dei quadrati. Il minimo e il massimo si ottengono scegliendo rispettivamente $bold(q)_n$ e $bold(q)_1$. Se $C$ è quadrata e invertibile, ponendo $bold(y)=C bold(z)$ si ha
$ norm(C^(-1))=max_(bold(y)!=bold(0)) norm(C^(-1)bold(y))/norm(bold(y))
 =max_(bold(z)!=bold(0)) norm(bold(z))/norm(C bold(z))=1/sigma_n ,
 quad N_C=sigma_1/sigma_n . $ <rapporto-c>

Un sensore con $N_C=1$ ha tutti i valori singolari uguali a uno stesso $alpha>0$. Poiché $C^T C$ moltiplica *ogni* vettore della base per $alpha^2$, risulta $C^T C=alpha^2 I$. Viceversa questa identità assicura $norm(C bold(z))=alpha norm(bold(z))$ per qualunque carico. Gli elementi fuori diagonale di $C^T C$ sono prodotti scalari tra colonne diverse. Quelli diagonali sono norme al quadrato. Le colonne devono quindi essere ortogonali e di uguale norma. La sfera dei carichi unitari viene trasformata in una sfera di raggio $alpha$ anziché in un ellissoide con un asse molto più corto degli altri.

A parità di $epsilon_c$ la derivata del limite si calcola con la regola del quoziente,
$ B'(t)=(1-t epsilon_c+t epsilon_c)/(1-t epsilon_c)^2>0,
 quad B(1)=1/(1-epsilon_c)=1+epsilon_c/(1-epsilon_c) . $ <ottimo-c>
Il progetto con $N_C=1$, se ammissibile, minimizza la maggiorazione. Per piccoli $epsilon_c$ il limite per $epsilon_p$ è dunque vicino alla somma $epsilon_v+epsilon_c$. L'uguaglianza non è obbligata. Se la matrice è esatta e isotropa, invece, l'inversa scala segnale e disturbo nello stesso modo e $epsilon_p=epsilon_v$ esattamente.

=== Due scelte progettuali e il costo dell'errore

#ill("due-strade", 91%, [Interventi sugli errori elementari e sull’amplificazione. Fonte 02-04, pp. 191–192, evidenziazione di p. 192.]) <fig-due-strade>

La @fig-due-strade riunisce le due scelte delle pp. 189–192. A sinistra si interviene sugli errori elementari. Un trasduttore o un amplificatore meno rumoroso riduce il disturbo sulle letture. Materiali più ripetibili, un modello più fedele, un banco e procedure di taratura migliori riducono lo scarto sulla matrice. La freccia relativa al costo ricorda che aumentare la qualità tecnologica può aumentare la spesa. A destra si agisce sulle direzioni misurabili variando la geometria della struttura, per esempio lo spessore delle barre, oppure la posizione e l'orientamento delle griglie.

Il criterio delle pp. 193–194 è scegliere $F(bold(x))=N_(C(bold(x)))$ in @progetto. Per @ottimo-c questo riduce il limite a tecnologia fissata, nell'ipotesi che gli errori relativi elementari siano confrontabili. Se assottigliare una barra aumenta il segnale a rumore assoluto costante, anche $epsilon_v$ può cambiare. In quel caso si deve ricalcolare l'intero bilancio. La sensibilità della soluzione esatta ai dati è propria del problema. Un algoritmo numerico può aggiungere errori di arrotondamento, ma neppure un calcolo esatto elimina la sensibilità a perturbazioni già presenti nei dati.

=== Sensibilità assoluta e direzione più debole

#ill("sens-assoluta", 86%, [Confronto fra matrici e rappresentazione qualitativa delle ampiezze. Fonte 02-04, p. 195, ripresa a p. 196.]) <fig-sens-assoluta>

Nella @fig-sens-assoluta le barre associate ai carichi suggeriscono di confrontare le uscite a parità di ingresso. Le sei barre corrispondono alle due polarità di tre forze. La matrice ha tre colonne perché invertire il segno di un carico in un modello lineare inverte il segno dell’uscita, senza aggiungere una direzione indipendente. La bilancia richiama l’uniformità fra assi. Le oscillazioni e la lente illustrano la difficoltà di leggere un segnale piccolo. Non si possono dedurre una frequenza o un rumore efficace dal disegno. Prendiamo le due matrici mostrate, supponendo uguali le unità dei canali e la normalizzazione,
$ C_a=I_3, quad C_b=mat(120,15,8;15,95,10;8,10,80), quad
 N_(C_a)=1, quad N_(C_b) approx "1,730" . $ <ampiezze-c>
La seconda matrice è simmetrica e definita positiva. Gli autovalori, che qui coincidono con i valori singolari, sono circa 129,721, 90,285 e 74,994. Si possono ritrovare annullando $det(C_b-lambda I)$. Anche la risposta più piccola a un carico unitario è dunque molto maggiore di quella di $C_a$. Tuttavia $C_a$ è più uniforme. Per isolare l'effetto della scala confrontiamo $C$ con $2C$. Tutti i valori singolari raddoppiano, il loro rapporto rimane invariato e a disturbo additivo assoluto fissato si dimezza l'errore assoluto dovuto a quel disturbo nell'inversione esatta.

Indichiamo con $bold(c)_i^T$ la riga $i$ di $C$. Il massimo valore assoluto ottenibile su quel canale dipende dall'insieme dei carichi ammessi,
$ max_(norm(bold(p))_2<=1) abs(bold(c)_i^T bold(p))=norm(bold(c)_i)_2,
 quad max_(abs(p_j)<=1 thin forall j) abs(bold(c)_i^T bold(p))=sum_j abs(C_(i j)) . $ <sens-riga>
Nel primo caso la disuguaglianza di Cauchy e Schwarz dà il limite e basta scegliere il carico parallelo alla riga non nulla per raggiungerlo. Nel secondo la disuguaglianza triangolare dà il limite e si sceglie ogni componente con il segno del suo coefficiente. Una riga nulla ha massimo nullo in entrambi i casi.

La p. 196 propone di fissare un livello minimo di sensibilità come vincolo e minimizzare il condizionamento. Una soglia sulla norma di ciascuna riga evita canali sempre troppo deboli. Due righe grandi e quasi parallele possono però nascondere una direzione di carico. Per garantire un segnale complessivo minimo *in ogni direzione* della sfera unitaria si richiede direttamente $sigma_n>=S_min$, come segue da @direzioni-c. Occorre controllare anche la saturazione ai massimi carichi.

Nel caso minimale si può già leggere l'obiettivo delle pp. 224–225 come $F(C,I)=(epsilon_c+epsilon_v)K_(p) (C)$. Se il progetto isotropo è ammissibile e gli errori di base sono fissati, il minimo di questo errore è al più $(epsilon_c+epsilon_v)/(1-epsilon_c)$. Per capire la presenza di $I$ e che cosa cambia quando si aggiunge una griglia, occorre esaminare la combinazione delle letture.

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

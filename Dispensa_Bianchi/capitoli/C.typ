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
#fonte("02-04_Force_Sensing_pp167-225.pdf · orig. 197–205 / loc. 31–39. Integrazione dalla nota utile 03b_Least-Squares Regression_2026.pdf · pp. 1–22.")

=== Una misura aggiuntiva peggiora il sensore?

Supponiamo che due canali misurino separatamente le due componenti normalizzate di un carico. Aggiungiamo un terzo canale con la stessa risposta del primo, disponendo le uscite duplicate una sotto l'altra come a p. 198. Il riquadro rosso della slide indica le prime due righe di $C_2$. Con letture riportate alla stessa scala otteniamo
$ C_1=mat(1,0;0,1), quad C_2=mat(1,0;1,0;0,1), quad
 C_2^T C_2=mat(2,0;0,1), quad N_(C_1)=1, quad N_(C_2)=sqrt(2) . $ <duplicata>
Per una matrice rettangolare a rango pieno per colonne usiamo $N_C=sigma_1/sigma_n$ senza introdurre un'inversa quadrata di $C$. Per @direzioni-c gli autovalori 2 e 1 danno valori singolari $sqrt(2)$ e 1. La risposta nella prima direzione è cresciuta e la risposta nella seconda è rimasta identica. La direzione debole non ha perso segnale.

Il punto delle pp. 197–198 è che possiamo sempre ignorare la riga aggiunta, a patto che non abbia alterato le altre due misure. In alternativa possiamo mediare. Siano $eta_1,eta_2$ gli errori additivi delle due letture della prima componente, entrambi a media nulla, con varianza $s^2$ e covarianza $rho s^2$. Qui $rho$ è il coefficiente di correlazione. Sviluppando il quadrato della semisomma e prendendo il valore atteso,
$ "Var"((eta_1+eta_2)/2)=(s^2+2 rho s^2+s^2)/4=(s^2 (1+rho))/2 . $ <var-media>
Per errori incorrelati si dimezza la varianza e la deviazione standard diventa $s/sqrt(2)$. Per $rho=1$ non vi è beneficio. Un errore sistematico comune sopravvive alla media. Questo approfondimento statistico mostra perché il solo rapporto fra valori singolari non descrive la qualità della stima. Le pp. 199–200 introducono il problema della *regola di combinazione* delle misure ridondanti.

=== Dati compatibili e scelta della proiezione

Con $m>n$ e rango $n$, lo spazio delle letture realizzabili idealmente è l'immagine $cal(R)(C)=lr(\{C bold(p) thin | thin bold(p) in RR^n\})$ di dimensione $n$ in $RR^m$. Per $C_2$ è il piano $v_1=v_2$. Se i due canali leggono 0,48 e 0,54, nessun valore di $p_1$ può soddisfare entrambe le equazioni. D'ora in poi $bold(v)$ indica il dato disponibile, eventualmente perturbato. Nella @fig-proiezioni si distinguono il dato ideale, il dato reale esterno al piano e due possibili ricostruzioni.

#ill("proiezioni", 78%, [Due proiezioni della stessa misura sullo spazio dei dati compatibili. Fonte 02-04, pp. 202–203.]) <fig-proiezioni>

Gli assi $x_1,x_2,x_3$ della figura sono coordinate di misura. Il punto ideale rappresenta $C bold(p)$, il punto in alto rappresenta $(C+Delta C)bold(p)+Delta bold(v)$. Le rette tratteggiate hanno direzioni diverse. Per capire chi le determina, seguiamo la catena in basso. Scegliamo una *matrice di combinazione* (_manipulation matrix_) $M in RR^(n times m)$. Le sue righe formano $n$ combinazioni delle $m$ equazioni. Risolviamo il sistema quadrato di p. 201,
$ M C tilde(bold(p))=M bold(v), quad det(M C)!=0
 quad => quad tilde(bold(p))=(M C)^(-1) M bold(v) . $ <manipolazione>
Scrivere $M bold(v)=M C bold(p)$ con il carico vero sarebbe in generale inesatto sui dati reali. Qui l'incognita è il carico stimato. Per dati ideali la matrice $L=(M C)^(-1)M$ è un'inversa sinistra, perché $L C=I_n$. Per dati incompatibili la scelta di $M$ determina quale parte del disaccordo ignorare.

*Ricostruzione geometrica.* La lettura associata alla stima è $C tilde(bold(p))=P_M bold(v)$, mentre lo scarto residuo è $bold(r)=bold(v)-P_M bold(v)$. Calcoliamo
$ P_M=C L, quad P_M^2=C(L C)L=C L=P_M, quad
 P_M C=C, quad M bold(r)=M bold(v)-M C tilde(bold(p))=bold(0) . $ <proiettore>
La prima identità quadratica dice che proiettare due volte equivale a proiettare una volta. Si lascia fisso ogni vettore dell'immagine di $C$ e si rimuove una componente appartenente al nucleo di $M$. Se $C bold(q)$ fosse anche nel nucleo, varrebbe $M C bold(q)=bold(0)$, dunque $bold(q)=bold(0)$. Perciò ogni dato ha un'unica scomposizione in un vettore dell'immagine e uno del nucleo. Le due direzioni non devono essere perpendicolari. Le due stime sul piano in figura sono vettori di $m$ letture compatibili, da distinguere dai rispettivi $n$ carichi stimati.

La p. 203 mostra $M=[I_n quad 0_(n times (m-n))]$. Se $m=n$ rimane l'identità. Con più righe si usano solo le prime $n$, purché indipendenti. Per $C_2$ sarebbero proprio le due righe uguali e il determinante si annullerebbe. Occorre riordinare i canali o selezionare la prima e la terza riga, per esempio con $M=mat(1,0,0;0,0,1)$. Così il progetto ridondante può riprodurre quello minimale.

=== Quale punto è più vicino alla misura?

Le proiezioni oblique privilegiano alcune combinazioni. Se ogni lettura ha la stessa scala e si vuole minimizzare la distanza euclidea dal dato, cerchiamo il carico di prova $bold(q) in RR^n$ che rende minima la somma dei quadrati dei residui. Lo scarto è misurato nello spazio delle uscite. La sua norma al quadrato è in V² se le uscite sono tensioni. La norma e il suo quadrato hanno lo stesso minimo poiché il quadrato è crescente sui reali non negativi.

Sviluppiamo il prodotto e osserviamo che i due termini misti sono scalari uno trasposto dell'altro,
$ J(bold(q)) &= (bold(v)-C bold(q))^T (bold(v)-C bold(q)) \
 &= bold(v)^T bold(v)-2 bold(q)^T C^T bold(v)+bold(q)^T C^T C bold(q) . $ <costo-ls>
Per ricavare il gradiente senza assumere formule di calcolo matriciale, variamo la componente $q_j$. Il residuo $r_i=v_i-sum_k C_(i k) q_k$ ha derivata $-C_(i j)$. Ciascun quadrato contribuisce quindi con $-2 C_(i j) r_i$,
$ (partial J)/(partial q_j)=-2 sum_(i=1)^m C_(i j) r_i, quad
 nabla J=-2 C^T (bold(v)-C bold(q)), quad C^T C hat(bold(p))=C^T bold(v) . $ <normali>
L'ultima uguaglianza si ottiene annullando il gradiente. Si parla di *equazioni normali* perché il residuo ottimo è normale a ciascuna colonna di $C$. Il nome non impone una distribuzione normale del rumore.

Per ogni $bold(z)!=bold(0)$ il rango pieno dà $bold(z)^T C^T C bold(z)=norm(C bold(z))^2>0$. La matrice delle equazioni normali è quindi definita positiva e invertibile. Per controllare il minimo scriviamo $bold(q)=hat(bold(p))+bold(z)$ e $bold(r)_(ast)=bold(v)-C hat(bold(p))$. Il termine incrociato $bold(r)_(ast)^T C bold(z)$ si annulla per @normali. Ne segue
$ J(hat(bold(p))+bold(z))=norm(bold(r)_(ast))^2+norm(C bold(z))^2>=J(hat(bold(p))) . $ <pitagora-ls>
L'uguaglianza richiede $bold(z)=bold(0)$. La stessa dimostrazione dice perché, se il rango cala, l'aggiunta di un vettore del nucleo lascia invariato il costo. In tal caso la formula con inversa ordinaria della matrice normale non si può usare.

Risolvendo @normali si ritrova la scelta $M=C^T$ di p. 204. La matrice che agisce sulle letture è la *pseudoinversa di Moore e Penrose* nel caso di rango pieno per colonne,
$ C^dagger=(C^T C)^(-1) C^T in RR^(n times m), quad
 hat(bold(p))=C^dagger bold(v), quad hat(bold(v))=C C^dagger bold(v) . $ <ls>
Infatti $C^dagger C=I_n$, mentre $C C^dagger$ è il proiettore di @proiettore, ora simmetrico perché $(C^T C)^(-1)$ è simmetrica. Per $m>n$ questo prodotto non può coincidere con $I_m$, avendo rango $n$. Nel caso quadrato invertibile l'inversa sinistra coincide con $C^(-1)$.

*Stesse letture, due risposte.* Completiamo la misura precedente con una terza uscita 0,30. Per $C_2$ il termine noto normale è $("1,02","0,30")^T$ e la matrice da invertire è diagonale con elementi 2 e 1. Otteniamo
$ C_2^dagger=mat(1/2,1/2,0;0,0,1), quad
 hat(bold(p))=vec("0,51","0,30"), quad
 bold(r)_(ast)=vec(-"0,03","0,03",0) . $ <media-ls>
La somma dei primi due residui e il terzo residuo sono nulli. Il costo è 0,0018. Selezionando solo prima e terza lettura otteniamo 0,48 e 0,30, con costo $0^2+"0,06"^2+0^2="0,0036"$. Il residuo più piccolo certifica la distanza dal dato. Se i due canali fossero entrambi affetti dalla stessa deriva, potrebbero concordare perfettamente e fornire una stima errata.

=== Tarare una retta con lo stesso metodo

Finora conoscevamo la matrice e cercavamo il carico. Nella taratura applichiamo carichi noti e cerchiamo i coefficienti della risposta. Le pp. 1–6 e 22 della nota 03b propongono cinque operazioni. Si acquisiscono coppie ingresso–uscita, si sceglie una legge fisicamente plausibile, se ne stimano i coefficienti, si esaminano i residui e si prova la legge su nuovi dati. La nuvola di punti di p. 3 mostra il motivo del primo passaggio di modellazione. Pochi campioni dispersi non determinano da soli la risposta fra un carico e il successivo.

Con $N$ coppie $(x_i,y_i)$, sia $f$ una famiglia di risposte con parametri ignoti $bold(theta)$. Distinguiamo il termine non modellato $epsilon_i$, che comprende disturbi e inadeguatezza della legge, dal residuo calcolabile $e_i$. Per una retta,
$ y_i=f(x_i, bold(theta))+epsilon_i, quad
 hat(y)_i=a_0+a_1 x_i, quad e_i=y_i-hat(y)_i . $ <modello-reg>
Con $x_i$ in newton e $y_i$ in volt, $a_0$ è l'uscita prevista a forza nulla in V e $a_1$ la sensibilità in V/N. Il cappello distingue la previsione dal dato. Se il punto è sopra la retta lo scarto è positivo, se è sotto è negativo. Come a p. 6, si misura uno scarto verticale assumendo esatta l'ascissa. La perpendicolarità di @normali vale in $RR^N$, fra il vettore dei residui e le colonne del modello. Nel grafico forza–tensione non si sta cercando la distanza più breve del singolo punto dalla retta. Con incertezza apprezzabile anche sulle forze questo criterio richiede una nuova giustificazione.

Tenendo fissi i dati e variando i due coefficienti otteniamo la funzione di p. 7. La @fig-ellissi-ls mostra le coppie che danno il medesimo costo,
$ S_(r) (a_0,a_1)=sum_(i=1)^N (y_i-a_0-a_1 x_i)^2, quad
 (partial S_r)/(partial a_0)=-2 sum_i e_i, quad
 (partial S_r)/(partial a_1)=-2 sum_i x_i e_i . $ <grad-reg>

#ill("ellissi-ls", 52%, [Somma dei quadrati al variare di intercetta e pendenza. Fonte 03b degli utili, p. 7.]) <fig-ellissi-ls>

Nel piano dei parametri l'intercetta cresce verso destra e la pendenza verso l'alto. Per ingressi positivi un aumento della pendenza può essere in parte compensato abbassando l'intercetta. Ecco l'inclinazione delle ellissi. Dalla @pitagora-ls segue che l'incremento rispetto alla stella centrale è una forma quadratica definita positiva quando le ascisse non sono tutte uguali. L'ampiezza dei due assi disegnati dipende anche dalle unità. I dati di questa tavola illustrano il metodo e vanno distinti dai cinque dati di p. 11.

#nota("Quale ordinata compare nelle derivate?")[Alle pp. 8–10 della nota 03b in varie espressioni compare $hat(y)_i-a_0-a_1 x_i$ o compare $hat(y)_i$ nel termine noto. Con la definizione di p. 5 la differenza sarebbe identicamente zero per qualunque retta. Usiamo $y_i$ come nel costo in alto a p. 8 e nella forma matriciale di p. 10. Soltanto dopo la stima le somme delle previsioni e delle osservazioni coincidono per effetto delle equazioni normali.]

Azzeriamo le due derivate. Portando a sinistra gli addendi con i coefficienti, si ottiene $N a_0+a_1 sum_i x_i=sum_i y_i$ e $a_0 sum_i x_i+a_1 sum_i x_i^2=sum_i x_i y_i$. Con $X in RR^(N times 2)$ di righe $[1 quad x_i]$, $bold(beta)=(a_0,a_1)^T$ e $bold(y) in RR^N$,
$ X^T X bold(beta)=X^T bold(y) quad <=> quad
 mat(N,sum_i x_i;sum_i x_i,sum_i x_i^2) vec(a_0,a_1)
 =vec(sum_i y_i,sum_i x_i y_i) . $ <matrice-reg>
Il membro sinistro contiene la matrice determinata dai carichi scelti. Le misure di tensione entrano nel termine noto. Dividendo la prima riga per $N$ ricaviamo $a_0=overline(y)-a_1 overline(x)$, dove la barra indica la media campionaria. La retta passa dunque per il baricentro dei punti. Moltiplichiamo la seconda riga per $N$ e sottraiamo la prima moltiplicata per $sum_i x_i$. I termini con $a_0$ si cancellano,
$ a_1=(N sum_i x_i y_i-(sum_i x_i)(sum_i y_i))/(N sum_i x_i^2-(sum_i x_i)^2)
 = (sum_i (x_i-overline(x))(y_i-overline(y)))/(sum_i (x_i-overline(x))^2),
 quad a_0=overline(y)-a_1 overline(x) . $ <reg>
La seconda forma segue sviluppando le parentesi e usando $sum_i x_i=N overline(x)$, e analogamente per $y$. Il determinante in @matrice-reg è $N sum_i (x_i-overline(x))^2$. Ripetere sempre la stessa forza non separa pendenza e offset. Carichi molto ravvicinati rendono la pendenza sensibile a piccole variazioni di tensione. In laboratorio conviene coprire il campo in cui si userà il sensore e acquisire anche ripetizioni per osservare la dispersione.

=== Cinque forze note e una tensione da interpretare

La @tab-taratura-ls riprende i dati a p. 11 della nota 03b. Le ultime due colonne sono calcolate. Si trovano $sum x_i=50$ N, $sum x_i^2=750$ N², $sum y_i="5,71"$ V e $sum x_i y_i="82,05"$ N V. Usando i valori numerici nelle unità indicate,
$ a_1=(5 dot "82,05"-50 dot "5,71")/(5 dot 750-50^2)="0,0998" " V/N",
 quad a_0=("1,142"-"0,0998" dot 10) " V"="0,144" " V" . $ <taratura-ls>

#figure(table(columns: 4, align: right,
  table.header([Forza (N)], [Lettura (V)], [Previsione (V)], [Residuo (mV)]),
  [0],[0,15],[0,144],[+6],
  [5],[0,64],[0,643],[−3],
  [10],[1,14],[1,142],[−2],
  [15],[1,63],[1,641],[−11],
  [20],[2,15],[2,140],[+10]
), caption: [Retta ai minimi quadrati e scarti sui dati della nota 03b degli utili, p. 11.]) <tab-taratura-ls>

Possiamo controllare i coefficienti senza ripetere la stima. I residui sommano a zero e la somma pesata in N mV vale $5(-3)+10(-2)+15(-11)+20(10)=0$. Sono proprio le due condizioni di @grad-reg. Lo scarto a zero spiega perché la retta di taratura non passa necessariamente per la prima lettura.

In uso, per una nuova lettura di 1,142 V, la retta invertita dà $("1,142"-"0,144")/"0,0998"=10$ N. Uno scarto di 11 mV equivale in modulo a circa 0,110 N. La semplice inversione presuppone che sia adeguata la taratura della tensione in funzione della forza. Scambiare le colonne dei dati e rifare la regressione minimizzerebbe scarti in newton e, in presenza di dispersione, darebbe in generale una retta diversa.

=== Quanto spiega la retta?

Confrontiamo due previsioni per gli stessi dati. La prima ignora l'ingresso e usa sempre la media. Nella @fig-media-ls ogni tratto verticale contribuisce con il quadrato della sua lunghezza alla variabilità totale. Nella @fig-residui-ls l'estremo di riferimento si sposta sulla retta stimata. Le due figure della nota riguardano una serie più numerosa di quella in @tab-taratura-ls.

#ill("media-ls", 60%, [Scarti verticali rispetto alla media delle uscite. Fonte 03b degli utili, p. 13.]) <fig-media-ls>
#ill("residui-ls", 60%, [Scarti rispetto alla retta sullo stesso insieme di campioni. Fonte 03b degli utili, p. 14.]) <fig-residui-ls>

Come a p. 15, dividiamo la riduzione della somma dei quadrati per quella iniziale,
$ S_t=sum_i (y_i-overline(y))^2, quad S_r=sum_i (y_i-hat(y)_i)^2,
 quad R^2=(S_t-S_r)/S_t=1-S_r/S_t . $ <determinazione>
Entrambe le somme sono in V² nel nostro esempio e $R^2$ è adimensionale. Per le cinque forze si ottiene $S_t="2,49028"$ V² e $S_r=(36+9+4+121+100) dot 10^(-6)$ V², dunque $R^2 approx "0,999892"$. Il risultato arrotondato coincide con 0,9999 nella nota. Non è una precisione percentuale garantita su nuovi carichi.

Se $S_t>0$, la previsione costante $a_0=overline(y)$, $a_1=0$ è tra quelle ammesse dalla retta con intercetta libera. Il minimo sugli stessi dati non può costare più di $S_t$, né meno di zero. Perciò $0<=R^2<=1$. L'estremo superiore si ha per residui nulli, quello inferiore quando non si guadagna nulla rispetto alla media. Con uscite tutte uguali il rapporto non è definito. Su dati separati o con coefficienti vincolati la previsione può fare peggio della media. Per esempio su due nuovi valori 1 e 3, prevedere sempre 0 dà $S_t=2$, $S_r=10$ e $R^2=-4$.

=== Cosa sfugge al coefficiente di determinazione

Prima di accettare un modello conviene guardare i punti. Nella @fig-anscombe il valore $R^2 approx "0,67"$ accomuna quattro insiemi. Le ascisse e le ordinate dei pannelli hanno le stesse scale e si possono confrontare direttamente.

#ill("anscombe", 80%, [Quartetto di Anscombe. Fonte 03b degli utili, p. 16.]) <fig-anscombe>

- *In alto a sinistra* i punti si distribuiscono da entrambi i lati della retta. La dispersione appare compatibile con una prima descrizione lineare.
- *In alto a destra* i punti centrali sono sopra la retta e quelli estremi sotto. Il segno dei residui è strutturato. È opportuno provare una legge curva.
- *In basso a sinistra* quasi tutti i punti seguono una retta diversa da quella stimata. Un'ordinata eccezionalmente grande pesa molto perché lo scarto è elevato al quadrato. Va verificata la singola acquisizione prima di escluderla.
- *In basso a destra* quasi tutte le osservazioni hanno la stessa ascissa. L'unico punto lontano determina la pendenza pur avendo un residuo piccolo. Togliendolo il determinante si annulla. Qui serve arricchire l'insieme degli ingressi.

Nella taratura di un polso robotico l'ultimo caso ha un analogo diretto. Molte prove quasi tutte lungo lo stesso asse danno poca informazione sulle altre direzioni, anche se le uscite vengono riprodotte accuratamente.

=== Aumentare il grado o acquisire altri dati?

Sostituiamo la retta con un polinomio di grado al più $d$ (indicato con $p$ nella nota a p. 12). La previsione può curvare perché le ascisse sono elevate a potenze diverse. La dipendenza dai coefficienti è ancora lineare,
$ hat(y)_i=sum_(j=0)^d a_j x_i^j, quad X_(i,j+1)=x_i^j, quad
 X in RR^(N times (d+1)), quad hat(bold(y))=X bold(beta) . $ <polinomio-reg>
Qui $bold(beta)=(a_0,...,a_d)^T$. Per tensioni e forze il coefficiente di ordine $j$ ha unità V/$"N"^j$. Le equazioni normali restano della stessa forma. Per avere rango pieno servono almeno $d+1$ ascisse distinte. Infatti, se $X bold(beta)=bold(0)$, il polinomio si annulla su tutte le ascisse. Un polinomio non nullo di grado al più $d$ non può avere più di $d$ radici distinte. Con meno di $d+1$ ascisse distinte il prodotto dei fattori $x-x_i$ sui valori distinti fornisce invece un polinomio non nullo del nucleo.

Con $N$ ascisse distinte e $d=N-1$ la matrice è quadrata e invertibile. Esiste dunque un unico interpolante di grado *al più* $N-1$. Due punti definiscono una retta, tre ammettono una quadratica che può ridursi a retta se allineati. La @fig-interpolante confronta cinque punti con gli ordini 1, 2 e 4. La curva di quarto grado segue anche le oscillazioni dei campioni.

#ill("interpolante", 44%, [Interpolazione e approssimazione di cinque punti. Fonte 03b degli utili, p. 18.]) <fig-interpolante>

*Controllo tra due campioni.* I segmenti della figura congiungono valori campionati. Non descrivono la forma esatta del polinomio fra i nodi. Prendiamo come esempio illustrativo le ordinate 1, 4, 3, 9 e 7 per le ascisse intere da 0 a 4. Per valutare l’interpolante senza risolvere un sistema, costruiamo un polinomio per ogni nodo,
$ l_(j) (x)=product_(k=0,k!=j)^4 (x-k)/(j-k), quad
 P(x)=sum_(j=0)^4 y_j l_j (x) . $ <lagrange-reg>
Ciascun $l_j$ vale uno in $j$ e zero negli altri quattro nodi perché un fattore si annulla. La somma pesata interpola quindi i campioni e ha grado al più quattro. In $x="3,5"$ i cinque pesi sono $1/128 (-5,28,-70,140,35)$. Si ottiene $P("3,5")=1402/128="10,953125"$ mentre il segmento fra le ultime due osservazioni darebbe 8. La differenza fra i due andamenti resterebbe invisibile controllando solo i nodi.

Il rischio è più evidente nella @fig-grado-ls. Per ascisse fra circa −1 e 1 si confrontano le stesse osservazioni con la tendenza tratteggiata e tre stime di complessità crescente.

#ill("grado-ls", 100%, [Modelli di grado 1, 3 e 12 sulla stessa serie. Fonte 03b degli utili, p. 17.]) <fig-grado-ls>

La retta trascura la curvatura (_underfitting_). Il grado 3 segue la tendenza pur lasciando residui sui campioni. Il grado 12 riduce gli scarti in corrispondenza dei punti ma produce un forte avvallamento vicino all'estremo destro (_overfitting_). Invertire una taratura così oscillante potrebbe associare più forze alla stessa tensione.

Una guida fisica alla scelta è il cambiamento di concavità. Nella @fig-flesso il grafico di sinistra rappresenta il profitto in funzione delle ore retribuite, un esempio esterno alla sensoristica. La retta continua a crescere mentre i dati mostrano rendimenti decrescenti e poi un calo. Per questa nube la nota suggerisce una parabola. A destra il punto marcato sulla cubica separa concavità verso l'alto e verso il basso. Non coincide con uno dei due estremi.

#ill("flesso", 91%, [Andamento non lineare e cambio di concavità. Fonte 03b degli utili, pp. 20–21.]) <fig-flesso>

Per un polinomio di grado effettivo $d>=2$ la derivata seconda ha grado $d-2$. I flessi richiedono un cambio di segno della derivata seconda, quindi sono *al massimo* $d-2$. Questa precisazione è necessaria leggendo la lista a p. 20. Una cubica ha un flesso sull'intera retta reale, che può cadere fuori dal campo esplorato. Una quartica ne può avere due, ma $x^4$ ha derivata seconda $12x^2$ che non cambia segno neppure in zero. L'assenza di flessi visibili non prova che il grado sia inferiore a tre.

Per decidere confrontiamo l'errore sui campioni impiegati per la stima con quello su campioni indipendenti. La @fig-valida-ls rappresenta valori illustrativi, senza unità fisiche assegnate.

#ill("valida-ls", 63%, [Errore di stima e di validazione al crescere del grado. Fonte 03b degli utili, p. 19.]) <fig-valida-ls>

Il primo errore non può crescere nel problema ideale ai minimi quadrati. Ogni modello del grado precedente è ottenibile ponendo a zero il coefficiente aggiuntivo. La curva di validazione scende fino a circa il quinto grado e poi risale. La freccia suggerisce il quarto come compromesso vicino al minimo. Nessuno dei due numeri è una regola universale. Si parte dal modello semplice giustificato dalla fisica, si controllano residui e punti influenti, si aumenta il grado solo in presenza di struttura residua e si ripetono le prove su carichi distinti. Se si usa la validazione per scegliere il grado, un ulteriore insieme di prova separato permette di valutare il modello scelto.

=== Quale errore si propaga fino al carico?

Torniamo al problema diretto della misura ridondante. La @fig-errori-ls di p. 205 distingue il passaggio a un dato compatibile e la successiva soluzione del sistema ridotto. La perpendicolare disegnata a sinistra rappresenta il caso dei minimi quadrati. A destra si legge il sistema $M C bold(p)=M bold(v)$, in cui la matrice quadrata è $M C$.

#ill("errori-ls", 80%, [Proiezione delle letture e soluzione del sistema ridotto. Fonte 02-04, p. 205.]) <fig-errori-ls>

La somma in fondo alla figura va interpretata con attenzione alle dimensioni. Il residuo di proiezione ha $m$ componenti di misura, l'errore sul carico ne ha $n$. Per sommare due effetti bisogna riportarli nello stesso spazio. Fissiamo $L$ nominale e scriviamo $bold(v)=C bold(p)+bold(e)$, includendo in $bold(e)$ l'errore rispetto alla lettura ideale. Allora
$ tilde(bold(p))-bold(p)=L bold(e)=L P_M bold(e), quad
 bold(r)=(I_m-P_M)bold(e) . $ <residuo-carico>
Infatti $L P_M=L C L=L$ e $P_M C=C$. Un errore che cade interamente nel nucleo di $M$ produce solo residuo. Un errore $bold(e)=C bold(z)$ produce invece una variazione del carico pari a $bold(z)$ senza alcun residuo. Nel caso duplicato uno scarto opposto sui due canali sparisce dalla media e uno scarto comune passa tutto nella stima. Il passo successivo è capire come cambiano sia il dato ridotto sia la matrice da invertire quando anche $M$ e $C$ sono incerte.

== Errore di proiezione e di soluzione
#fonte("02-04_Force_Sensing_pp167-225.pdf · orig. 206–212 / loc. 40–46. Sviluppi di 03_Optimal_Desing_redundant sensors_case_Additional_Slides.pdf · pp. 1–25.")

=== Il problema quadrato nascosto in quello ridondante

Il sensore misura $m$ segnali. Il calcolo usa $n$ combinazioni. Un errore in un coefficiente di combinazione modifica sia il vettore sul quale operiamo sia la matrice da invertire. Consideriamo la convenzione del sistema perturbato di @sistema-perturbato. Prendiamo come riferimento un carico non nullo $bold(p)$ e la lettura ideale $bold(v)=C bold(p)$. Chiamiamo $A=M C in RR^(n times n)$ la matrice invertibile e $bold(b)=M bold(v) in RR^n$ il termine noto nominale. In particolare $bold(b)!=bold(0)$.

La p. 206 e la p. 1 di 03 applicano il risultato del caso minimale a $A bold(p)=bold(b)$. Le lettere minuscole nei pedici $m v$ e $m c$ identificano i due prodotti. Indichiamo con $Delta$ le variazioni finite, con la stessa norma 2 usata nel § 3.2,
$ epsilon_m=norm(Delta M)/norm(M), quad
 epsilon_(m v)=norm(Delta(M bold(v)))/norm(M bold(v)), quad
 epsilon_(m c)=norm(Delta(M C))/norm(M C) . $ <errori-m>
Se $C$ è in volt e $M$ è una semplice selezione, $A$ e $bold(b)$ sono in volt. Con $M=C^T$ entrambi sono in V². I tre rapporti restano adimensionali. Il fattore delle slide è definito, per somma degli errori ridotti positiva, da
$ epsilon_p=(epsilon_(m v)+epsilon_(m c)) K_(p) (M C), quad
 K_(p) (M C)<=N_(M C)/(1-N_(M C) epsilon_(m c)) . $ <soluzione-ridotta>
Qui occorre $N_(M C) epsilon_(m c)<1$. La dimostrazione di @cond si applica senza cambiare un passaggio, sostituendo $A$ a $C$ e $bold(b)$ a $bold(v)$. Se entrambi gli errori sono nulli la soluzione resta invariata. Il punto delicato è ora collegare gli errori *ridotti* a quelli *elementari*.

=== Variazione dei due prodotti

Espandiamo senza approssimare. Per esempio $Delta(M C)=(M+Delta M)(C+Delta C)-M C$. Cancellato il prodotto nominale, rimangono
$ Delta(M C)&=M Delta C+Delta M C+Delta M Delta C, \
 Delta(M bold(v))&=M Delta bold(v)+Delta M bold(v)+Delta M Delta bold(v) . $ <espansione-m>
Le pp. 207–208 e 03 pp. 2–3 impiegano il simbolo di maggiorazione approssimata. La ragione è che l'ultimo termine di ciascuna riga contiene due variazioni. Per chiarire quanto si trascura, ricostruiamo prima un limite finito.

Applichiamo la disuguaglianza triangolare e la submoltiplicatività come in 03 pp. 17–19, conservando anche il prodotto misto,
$ norm(Delta(M C)) &<= norm(M) norm(Delta C)+norm(Delta M) norm(C)+norm(Delta M) norm(Delta C) \
 &= norm(M) norm(C)(epsilon_c+epsilon_m+epsilon_m epsilon_c) . $ <prodotto-mc>
Nell'ultimo passaggio abbiamo scritto $norm(Delta C)=epsilon_c norm(C)$ e $norm(Delta M)=epsilon_m norm(M)$. Analogamente per il termine noto. Introduciamo i rapporti di amplificazione prima della soluzione,
$ G_C=(norm(M) norm(C))/norm(M C), quad
 G_v=(norm(M) norm(bold(v)))/norm(M bold(v)) . $ <rapporti-m>
Dividendo per le norme nominali corrispondenti si ottengono i limiti
$ epsilon_(m c)<=G_(C) (epsilon_c+epsilon_m+epsilon_m epsilon_c), quad
 epsilon_(m v)<=G_(v) (epsilon_v+epsilon_m+epsilon_m epsilon_v) . $ <proiezione>
Per ritrovare le slide basta eliminare i prodotti $epsilon_m epsilon_c$ e $epsilon_m epsilon_v$. Si ottiene una stima per il modello linearizzato. Per perturbazioni finite i termini trascurati possono avere lo stesso segno dei primi due, per esempio nel prodotto di due scalari positivi che crescono entrambi. Nel seguito il simbolo $lt.approx$ indica la maggiorazione con questa approssimazione.

Per confrontare geometrie con numeri diversi di trasduttori, p. 208 assume proprietà statistiche elementari simili e valori confrontabili di $epsilon_v$ ed $epsilon_c$. Si tratta di un'ipotesi di progetto. Aggiungere una lettura quasi nulla con rumore apprezzabile aumenta la norma del disturbo senza aumentare in misura simile la norma del segnale. La stabilità del rapporto non segue dalla sola uguaglianza delle varianze dei singoli canali.

=== Perché compare il più piccolo valore singolare positivo

In 03 pp. 4–5 si divide la stima linearizzata di $epsilon_(m v)$ per $epsilon_m+epsilon_v>0$. Rimane $G_v$, che cambia con il carico. Per ottimizzare la struttura prima di conoscere il carico, si vorrebbe sostituirlo con una quantità che dipenda dalla sola $M$. Il numeratore contiene già $norm(M)$. Serve un limite *inferiore* per il rapporto $norm(M bold(v))/norm(bold(v))$.

Consideriamo la decomposizione ai valori singolari (_singular value decomposition_, SVD) di una matrice reale $M in RR^(n times m)$ di rango $r>0$. Nel nostro problema $r=n$, altrimenti il rango di $M C$ sarebbe minore di $n$. Usiamo la forma completa delle pp. 6–7 e 11 di 03,
$ M=U Sigma V^T, quad V=[V_r quad V_0], quad
 sigma_1>=sigma_2>=...>=sigma_r>0, quad sigma_min^+ (M)=sigma_r . $ <svd-m>
$U$ e $V$ sono ortogonali di ordine $n$ e $m$, mentre $Sigma$ è $n times m$ con i valori singolari positivi sulla prima parte della diagonale e zeri altrove. Le $r$ colonne di $V_r$ sono i vettori singolari destri attivi, le $m-r$ colonne di $V_0$ generano il nucleo. Il segno più nel simbolo della slide significa che si escludono gli zeri.

Per costruire la decomposizione, scegliamo come colonne di $V$ autovettori ortonormali di $M^T M$. Per $i<=r$ indichiamo con $bold(q)_i$ la colonna che nella slide si chiama $bold(v)_i$, per distinguerla dal vettore di misura. Poniamo $bold(u)_i=(M bold(q)_i)/sigma_i$. Sono vettori unitari e mutuamente ortogonali perché
$ bold(u)_i^T bold(u)_j
 = (bold(q)_i^T M^T M bold(q)_j)/(sigma_i sigma_j)
 = (sigma_j^2 bold(q)_i^T bold(q)_j)/(sigma_i sigma_j)
 = cases(1 & "se " i=j, 0 & "se " i!=j) . $ <base-svd>
Completiamo, se necessario, questi vettori a una base ortonormale di $RR^n$ per ottenere $U$. Per gli autovalori nulli l'identità $norm(M bold(q)_i)^2=bold(q)_i^T M^T M bold(q)_i$ dà $M bold(q)_i=bold(0)$. Si ricava così $M V=U Sigma$ e, moltiplicando per $V^T$, la decomposizione annunciata.

Scomponiamo ora un dato qualunque nelle due parti ortogonali. Scriviamo $bold(alpha)=V_r^T bold(v)$ e $bold(beta)=V_0^T bold(v)$,
$ bold(v)=V_r bold(alpha)+V_0 bold(beta), quad
 M bold(v)=sum_(i=1)^r sigma_i alpha_i bold(u)_i, quad
 norm(bold(v))^2=norm(bold(alpha))^2+norm(bold(beta))^2 . $ <scomposizione-v>
I prodotti incrociati si annullano perché le colonne sono ortonormali. Per lo stesso motivo, nel quadrato della norma di $M bold(v)$ sopravvivono solo i termini diagonali. Le pp. 12–13 di 03, nel caso $bold(beta)=bold(0)$, danno
$ norm(M bold(v))^2=sum_(i=1)^r sigma_i^2 alpha_i^2
 >=sigma_r^2 sum_(i=1)^r alpha_i^2=sigma_r^2 norm(bold(v))^2 . $ <svd>
L'ultima uguaglianza è proprio il punto in cui serve $bold(v) perp ker M$. Per un dato generico il membro finale va sostituito con $sigma_r^2 norm(V_r^T bold(v))^2$. Prendendo le radici positive, invertendo la disuguaglianza per dati non nulli ortogonali al nucleo e moltiplicando per $norm(M)$, otteniamo il risultato delle pp. 14–15 di 03 e 209 di 02-04,
$ G_v<=norm(M)/sigma_r=sigma_1/sigma_r=norm(M)norm(M^dagger)=N_M . $ <cond-m>
Infatti la pseudoinversa manda $bold(u)_i$ in $bold(q)_i/sigma_i$ per i modi attivi ed è nulla sulle altre direzioni della base sinistra. Il suo massimo guadagno vale quindi $1/sigma_r$. Ne segue $epsilon_(m v)/(epsilon_m+epsilon_v) lt.approx N_M$ per i termini del primo ordine e con denominatore positivo.

=== Intersezione nulla e ortogonalità sono ipotesi diverse

Ripercorriamo l'argomento delle pp. 8–11 di 03. Se una lettura ideale appartiene al nucleo della combinazione, allora
$ bold(v)=C bold(p), quad M bold(v)=bold(0) quad => quad M C bold(p)=bold(0)
 quad => quad bold(p)=bold(0) quad => quad bold(v)=bold(0) . $ <intersezione>
Il passaggio al carico nullo usa $det(M C)!=0$. Per capire che cosa si è dimostrato, confrontiamo quattro proprietà.

- *Indipendenza lineare.* Nessuna combinazione delle colonne di $C$ con coefficienti non tutti nulli è zero. Questo consente di distinguere i carichi nello spazio originale.
- *Intersezione nulla.* Il solo vettore comune a $cal(R)(C)$ e $ker M$ è zero. È quanto prova @intersezione. Una lettura ideale non nulla non viene cancellata integralmente da $M$.
- *Complementarità.* Ogni vettore di $RR^m$ si scrive in modo unico come somma di un vettore dell'immagine e di uno del nucleo. Qui segue dall'intersezione nulla e dalla somma delle dimensioni $n+(m-n)=m$. In generale due rette diverse per l'origine in $RR^3$ hanno intersezione nulla ma generano soltanto un piano.
- *Ortogonalità.* Ogni vettore dell'uno è perpendicolare a ogni vettore dell'altro. In questo caso, con le dimensioni precedenti, $cal(R)(C)=(ker M)^perp$. Solo allora tutte le letture ideali soddisfano la condizione usata in @svd.

La @fig-nucleo mostra lo stesso sensore con due combinazioni diverse. In entrambi i disegni la retta verde contiene i dati ideali. La retta arancio contiene i dati soppressi dalla combinazione.

#figure(
 block(width:404pt,height:145pt)[
  #set text(size:10pt,fill:blu)
  #let arancio=rgb("a74e1b")
  #let tratto(x,y,u,v,s)=place(top+left,dx:x*1pt,dy:y*1pt,line(end:(u*1pt,v*1pt),stroke:s))
  #let scrivi(x,y,s)=place(top+left,dx:x*1pt,dy:y*1pt,s)
  #for x in (62,266) {
    tratto(x - 53,93,167,0,.5pt+blu)
    tratto(x,19,0,124,.5pt+blu)
    tratto(x - 44,137,112,-112,1.7pt+verde)
    scrivi(x - 21,96,[0])
    scrivi(x + 115,90,[$v_1$])
    scrivi(x - 16,18,[$v_2$])
    scrivi(x + 52.3,35.3,circle(radius:2.7pt,fill:verde))
    scrivi(x + 64,35,[$(1,1)$])
  }
  #scrivi(52,0,[Selezione del primo canale])
  #scrivi(274,0,[Somma dei canali])
  #tratto(62,21,0,119,1.5pt+arancio)
  #tratto(62,38,55,0,(paint:blu,thickness:.8pt,dash:"dashed"))
  #tratto(117,38,0,55,(paint:blu,thickness:.8pt,dash:"dashed"))
  #scrivi(16,34,[$(0,1)$])
  #scrivi(114,98,[$(1,0)$])
  #tratto(206,33,106,106,1.5pt+arancio)
  #tratto(273,86,7,7,.8pt+blu)
  #tratto(280,93,-7,7,.8pt+blu)
 ],kind:image,caption:[Due sottospazi complementari, a destra anche ortogonali. Ricostruzione per 03, pp. 8–11.]) <fig-nucleo>

*Controesempio.* A sinistra $C=(1,1)^T$, $M=[1 quad 0]$. Abbiamo $M C=1$, $N_M=1$, ma $bold(v)=(1,1)^T$ ha una componente $(0,1)^T$ nel nucleo. Le tratteggiate mostrano le proiezioni sugli assi. Qui $G_v=sqrt(2)>N_M$. Si può violare anche il limite sull'errore effettivo. Prendiamo $Delta M=0$ e $Delta bold(v)=(d,0)^T$ con $d!=0$. Risulta $epsilon_v=abs(d)/sqrt(2)$ ed $epsilon_(m v)=abs(d)$, quindi il rapporto vale proprio $sqrt(2)$ anche per un disturbo arbitrariamente piccolo.

A destra $M=C^T=[1 quad 1]$ e il nucleo ha direzione $(1,-1)^T$. Per ogni $bold(z)$ tale che $C^T bold(z)=bold(0)$ si ha $bold(z)^T C bold(p)=(C^T bold(z))^T bold(p)=0$. Questo dimostra l'ortogonalità per i minimi quadrati in qualsiasi dimensione, purché il riferimento sia $bold(v)=C bold(p)$. Una lettura già rumorosa può avere una parte esterna all'immagine.

*Come procedere con una combinazione obliqua?* Si può tenere $G_v$ per quella misura o ricavare una maggiorazione uniforme sui carichi ideali. Infatti $norm(C bold(p))<=norm(C)norm(bold(p))$ e $norm(M C bold(p))>=sigma_(min) (M C) norm(bold(p))$. Pertanto
$ G_v<=(norm(M) norm(C))/(sigma_(min) (M C))=G_C N_(M C) . $ <obliqua>
Il valore singolare minimo al denominatore è qui quello del prodotto quadrato invertibile. Questo limite aggiuntivo può essere prudente, ma resta valido per il caso a sinistra della figura.

=== Dal bilancio al criterio di progetto

Riportiamo il procedimento delle pp. 209–210 e di 03 pp. 16–20, precisandone la validità. Il primo addendo della parentesi sotto è la variazione relativa della matrice ridotta, il secondo è quella del dato ridotto. Usiamo @proiezione al primo ordine e @cond-m quando il dato nominale è ortogonale al nucleo,
$ epsilon_p lt.approx
 [G_(C) (epsilon_c+epsilon_m)+N_(M) (epsilon_v+epsilon_m)] K_(p) (M C) . $ <obiettivo>
La slide chiama il membro destro $F(C,M;epsilon_v,epsilon_c,epsilon_m)$. Il simbolo $K_p$ nelle formule progettuali è spesso usato per il suo limite superiore. Per calcolare una previsione prima della prova si usa il limite di @soluzione-ridotta. Per una $M$ obliqua si mantiene $G_v$ o si impiega @obliqua al posto di $N_M$. Il fattore $G_C$ misura quanto la combinazione attenua la risposta rispetto al prodotto dei due guadagni massimi. L'inversione dipende poi da tutte le direzioni di $M C$.

Se serve un limite rigoroso anche per perturbazioni finite, poniamo $a=G_(C) (epsilon_c+epsilon_m+epsilon_m epsilon_c)$ e $b=G_(v) (epsilon_v+epsilon_m+epsilon_m epsilon_v)$. La funzione nella stima di @soluzione-ridotta cresce al crescere di ciascun errore finché il denominatore è positivo. Si può quindi scrivere
$ N_(M C) a<1 quad => quad epsilon_p <= ((a+b) N_(M C))/(1-N_(M C) a) . $ <limite-finito>
Una combinazione fissata esattamente ha $epsilon_m=0$. Se viene calcolata dalla calibrazione, una variazione della calibrazione può invece alterare entrambi i prodotti in modo correlato. La maggiorazione triangolare ignora possibili cancellazioni. È adatta a confrontare, a parità di tecnologia, posizioni, numero di griglie e metodi di ricostruzione. Da sola non fornisce la distribuzione statistica dell'errore.

=== Perché il condizionamento compare al quadrato

Con i minimi quadrati si sceglie $M=C^T$ e si ricalcola la trasposta anche quando si perturba $C$. Sia $C=U_C Sigma_C V_C^T$ la SVD, con $n$ valori singolari positivi. La trasposizione scambia le basi sinistra e destra senza cambiare i valori singolari. Nel prodotto $C^T C$ il fattore $U_C^T U_C$ si riduce all'identità,
$ C^T C=V_C Sigma_C^T Sigma_C V_C^T, quad
 norm(C^T)=norm(C)=sigma_1 (C), quad norm(C^T C)=norm(C)^2 . $ <gram-ls>
Le direzioni proprie di $C^T C$ sono le colonne di $V_C$ con autovalori $sigma_i^2 (C)$. Poiché la matrice è simmetrica definita positiva, questi sono anche i suoi valori singolari. Segue
$ N_M=N_C, quad N_(M C)=N_(C^T C)=sigma_1^2/sigma_n^2=N_C^2, quad
 G_C=(norm(C^T)norm(C))/norm(C^T C)=1 . $ <quadrato-ls>
In queste espressioni i valori singolari senza argomento sono riferiti a $C$. Per le pp. 21–23 di 03 la stessa taratura entra due volte nel prodotto. Infatti $Delta M=(Delta C)^T$ e quindi $epsilon_m=epsilon_c$. I due addendi evidenziati separatamente nelle slide diventano
$ epsilon_(m c) lt.approx 2 epsilon_c, quad
 epsilon_(m v) lt.approx N_(C) (epsilon_v+epsilon_c), quad
 2 epsilon_c+N_(C) (epsilon_v+epsilon_c)=(2+N_C)epsilon_c+N_C epsilon_v . $ <termini-ls>
Non occorre supporre che le due occorrenze della calibrazione siano indipendenti. Abbiamo usato solo le norme. Sostituendo nel limite di propagazione si ritrova la stima delle pp. 211–212 di 02-04 e 24–25 di 03,
$ epsilon_p lt.approx [(2+N_C)epsilon_c+N_C epsilon_v] (N_C^2)/(1-2 N_C^2 epsilon_c) . $ <condls>

Il denominatore deve essere positivo. Se $t=2N_C^2 epsilon_c$ è molto minore di uno, la sostituzione $1/(1-t) approx 1$ trascura la frazione $t$ del fattore completo. La stima del corso conserva questo denominatore anche se ha già troncato le perturbazioni dei prodotti. Non è uno sviluppo omogeneo al primo ordine. Per tornare alla versione senza troncamenti si usa @limite-finito con $a=2 epsilon_c+epsilon_c^2$ e, grazie all'ortogonalità del dato nominale, $b=N_(C) (epsilon_v+epsilon_c+epsilon_c epsilon_v)$.

=== Quanto è prudente questa maggiorazione?

*Esempio costruito.* Con $epsilon_c="0,001"$ ed $epsilon_v="0,002"$ confrontiamo in @tab-cond-ls tre sensori. Per $N_C=2$ la parentesi di @condls vale $4 dot "0,001"+2 dot "0,002"="0,008"$. Il fattore di inversione vale $4/(1-"0,008") approx "4,0323"$. Il prodotto è circa 0,03226, ossia il 3,226%. I valori della tabella sono frazioni, non percentuali.

#figure(table(columns:4, align:right,
 table.header([$N_C$],[$2N_C^2 epsilon_c$],[Stima di @condls],[Limite di @limite-finito]),
 [1],[0,002],[0,005010],[0,005013],
 [2],[0,008],[0,032258],[0,032278],
 [10],[0,200],[4,000000],[4,003125]
),caption:[Effetto del condizionamento sul calcolo per equazioni normali. Valori arrotondati.]) <tab-cond-ls>

Per $N_C=10$ il denominatore vale 0,8. Sostituire il fattore 125 con 100 farebbe perdere il 20%. Il valore 4 è una stima molto larga. Non implica che un sensore con quel condizionamento sbagli normalmente del 400%.

*Approfondimento sulla sensibilità effettiva.* C'è una ragione precisa per la prudenza della tabella. Se la stessa matrice perturbata $C'=C+Delta C$ è usata in entrambi i fattori e la lettura nominale è esatta, si può lavorare direttamente con la pseudoinversa. Supponendo $C'$ a rango pieno per colonne,
$ hat(bold(p))-bold(p)
 &=(C')^dagger (C bold(p)+Delta bold(v))-(C')^dagger C' bold(p) \
 &=(C')^dagger (Delta bold(v)-Delta C bold(p)) . $ <diretta-ls>
Abbiamo sostituito $bold(p)$ con $(C')^dagger C' bold(p)$. Per ogni vettore unitario $bold(u)$ la disuguaglianza triangolare inversa dà $norm(C' bold(u))>=norm(C bold(u))-norm(Delta C bold(u))>=sigma_n-norm(Delta C)$. Se $N_C epsilon_c<1$, l'estremo destro è positivo, il rango è garantito e $norm((C')^dagger)<=1/(sigma_n-norm(Delta C))$. Dividendo @diretta-ls in norma per $norm(bold(p))$ e usando $norm(bold(v))<=norm(C)norm(bold(p))$ si arriva a
$ epsilon_p<=(norm(C) (epsilon_v+epsilon_c))/(sigma_n-norm(C) epsilon_c)
 =(N_(C) (epsilon_v+epsilon_c))/(1-N_C epsilon_c) . $ <limite-diretto-ls>
Per l'ultima riga della tabella questo limite vale circa 0,0303. Non c'è contraddizione. Il calcolo separato sui due prodotti ammette variazioni sfavorevoli che non possono realizzarsi insieme quando la stessa matrice forma entrambi. Quest'ultimo risultato richiede una lettura nominale compatibile, la trasposta aggiornata coerentemente e una soluzione esatta dei minimi quadrati. Non si trasferisce senza modifiche a un riferimento con residuo non nullo o a una $M$ affetta da errori propri. Il condizionamento della matrice normale resta $N_C^2$, importante anche per gli errori numerici quando si forma il prodotto. Si può risolvere direttamente il problema rettangolare tramite SVD evitando di costruire le equazioni normali.

=== Quale griglia aggiungere?

Partiamo da due direzioni normalizzate con $C="diag"(2,1)$. Aggiungere una lettura $bold(c)^T$ lascia invariato il contributo precedente alla matrice di Gram e ne aggiunge uno di rango al più uno,
$ C_"nuova"=mat(C;bold(c)^T), quad
 C_"nuova"^T C_"nuova"=C^T C+bold(c)bold(c)^T, quad
 norm(C_"nuova" bold(u))^2=norm(C bold(u))^2+(bold(c)^T bold(u))^2 . $ <aggiunta-riga>
Per $bold(c)=(0,1)^T$ gli autovalori passano da 4 e 1 a 4 e 2. Il condizionamento scende da 2 a $sqrt(2)$. Con $bold(c)=(1,0)^T$ si ottengono 5 e 1 e il condizionamento sale a $sqrt(5)$. Il guadagno in ogni direzione resta costante o aumenta in entrambi i casi. Cambia quale direzione beneficia dell'aggiunta.

Su una barra occorre quindi identificare il carico normalizzato meno visibile, cercare le sezioni dove induce deformazione apprezzabile e orientare la nuova griglia per rilevarla. L'argomento presuppone che l'installazione non alteri le righe già presenti. Un progetto che modifica la geometria richiede il ricalcolo dell'intera matrice. Vediamo ora come questa dipendenza si traduce in distanze dall'estremità e dimensioni di una sezione reale.

== Dove incollare due griglie su una mensola?
#fonte("02-04_Force_Sensing_pp167-225.pdf · orig. 213–225 / loc. 47–59. Nota utile 03a_Derivation_of_compliance_matrix_Minimal_Realization_Notes.pdf · pp. 1–4, con riferimento a Bicchi, 1992.")

=== Dalla struttura alle due letture

Progettiamo il tratto elastico di un sensore per una pinza. Alla sua estremità libera agiscono due forze incognite. La trazione allunga la barra su entrambe le facce, mentre la flessione ne allunga una e accorcia l'altra. È il meccanismo usato nel capitolo B per scegliere i rami del ponte. Qui vogliamo conservare due informazioni distinte. Se le griglie fossero già combinate in un'unica differenza, perderemmo la trazione uniforme.

La @fig-mensola-tre mostra il progetto generale con tre possibili griglie. L'incastro è a sinistra. La larghezza $b=x_1$ è misurata nella direzione dello spessore del disegno prospettico e l'altezza $h=x_2$ in verticale. La lunghezza $L$, indicata con $l$ a p. 214, è assegnata. Le frecce in alto misurano le distanze $x_3,x_4,x_5$ dalla punta verso l'incastro. Le cinque variabili di progetto sono lunghezze.

#ill("mensola-tre", 52%, [Variabili geometriche e sedi delle griglie nella configurazione generale. Fonte 02-04, p. 213.]) <fig-mensola-tre>

Per la realizzazione minimale scegliamo $S_1$ sopra e $S_2$ sotto, come evidenziato a p. 215. La @fig-trave scioglie l'ambiguità prospettica del disegno. La griglia superiore dista $x_3$ dalla punta, quella inferiore $x_4$. Non imponiamo ancora che le due distanze siano uguali.

#ill("trave", 76%, [Vista laterale e distanze dei centri delle griglie dall'estremità libera. Fonte 03a degli utili, p. 1.]) <fig-trave>

Seguendo la nota 03a, $p_1$ e $p_2$ sono ora forze fisiche in N. Indicheremo con $overline(p)_1,overline(p)_2$ le componenti normalizzate che nei paragrafi precedenti erano le componenti di $bold(p)$. Il verso positivo di $p_1$ è verso destra, quello di $p_2$ verso il basso. Assumiamo una trave omogenea prismatica snella, elasticità lineare con modulo $E$, piccoli spostamenti, sezioni che rimangono piane e normali all'asse deformato secondo Euler e Bernoulli. Trascuriamo la deformazione da taglio, le concentrazioni locali di tensione e l'effetto delle griglie sulla rigidezza. Prendiamo come lettura la deformazione longitudinale al centro di ciascuna griglia, dopo avere compensato lo zero.

=== Trazione uniforme e flessione con segno

Poniamo $y=0$ sull'asse baricentrico orizzontale della sezione e scegliamo $y$ crescente verso l'alto. Una striscia di altezza $dif y$ ha area $b dif y$. Integrando otteniamo l'area e il momento secondo d'area rispetto a tale asse,
$ A=integral_(-h/2)^(h/2) b dif y=b h, quad
 J=integral_(-h/2)^(h/2) b y^2 dif y=b [y^3/3]_(-h/2)^(h/2)=(b h^3)/12 . $ <sezione-trave>
$A$ ha dimensione di lunghezza al quadrato e $J$ di lunghezza alla quarta. Scambiare altezza e larghezza lascia invariata l'area, ma in generale cambia la resistenza alla flessione nel piano considerato.

Per una forza centrata, lontano dalle zone di introduzione del carico, la tensione assiale è uniforme. L'integrale sulla sezione deve restituire la risultante. Per la legge di Hooke della nota 03a p. 1,
$ p_1=integral_A sigma_"ass" dif A=sigma_"ass" A, quad
 sigma_"ass"=p_1/A, quad epsilon_"ass"=sigma_"ass"/E=p_1/(E A) . $ <assiale-trave>
La sezione è costante e questa deformazione non dipende dalla distanza dalla punta. La compressione cambia il segno di entrambe le letture. Per compressione elevata andrebbe anche controllata la stabilità della trave.

Isoliamo ora il tratto fra la punta e una sezione a distanza $d$. La forza trasversale ha braccio $d$ e genera un momento flettente di modulo $abs(p_2)d$. Usiamo il segno della nota a p. 2, per cui $M_(b) (d)=p_2 d$ è positivo quando allunga le fibre superiori. La @fig-asse-neutro mostra separatamente la posizione delle griglie e il diagramma delle tensioni da sola flessione.

#ill("asse-neutro", 68%, [Sezione e distribuzione lineare della tensione di flessione. Fonte 03a degli utili, p. 2.]) <fig-asse-neutro>

Le frecce del diagramma sono orizzontali perché rappresentano tensioni longitudinali. La lunghezza della freccia cresce con la distanza dall'asse neutro. In flessione pura, se la fibra neutra ha lunghezza $R dif theta$, la fibra esterna a quota $y$ ha lunghezza $(R+y) dif theta$ con il verso di curvatura scelto. La variazione relativa è $y/R$. Introducendo la curvatura con segno $kappa=1/R$ abbiamo $epsilon_"fl"=kappa y$ e $sigma_"fl"=E kappa y$. La risultante assiale di questa distribuzione è nulla per simmetria. Il suo momento è
$ M_b=integral_A y sigma_"fl" dif A=E kappa integral_A y^2 dif A=E J kappa,
 quad sigma_"fl"=(M_b y)/J, quad epsilon_"fl"=(M_b y)/(E J) . $ <curvatura-trave>

Sostituiamo prima $d=x_3$, $y=+h/2$, poi $d=x_4$, $y=-h/2$. La sovrapposizione con @assiale-trave dà le due letture delle pp. 2–3 della nota,
$ v_1=p_1/(E A)+(p_2 h x_3)/(2 E J), quad
 v_2=p_1/(E A)-(p_2 h x_4)/(2 E J) . $ <letture-trave>
Se $p_2=0$ le due letture coincidono per qualsiasi posizione. Se $p_1=0$ hanno segno opposto per distanze positive, ma il modulo è identico solo per posizioni equidistanti. L'asse dove si annulla la tensione totale può spostarsi quando è presente anche trazione.

=== Colonne normalizzate, rango e inversione

Per ogni canale di carico scriviamo $p_j=p_(j,max) overline(p)_j$ con portata positiva. Sostituendo in @letture-trave, il primo termine diventa $p_(1,max)/(E A) overline(p)_1$. Il secondo è, a meno del segno, $(p_(2,max) h)/(2 E J) x_i overline(p)_2$. Raccogliamo i coefficienti apparsi a p. 215,
$ a=p_(1,max)/(E A), quad k=(p_(2,max) h)/(2 E J), quad
 vec(v_1,v_2)=underbrace(mat(a,k x_3;a,-k x_4),C_min) vec(overline(p)_1,overline(p)_2) . $ <trave>
Qui $a$ è la deformazione assiale a fondo scala e $k$ è la deformazione da flessione a fondo scala per unità di distanza dalla punta. In unità SI $a$ è adimensionale e $k$ è in $"m"^(-1)$. Le celle della matrice sono tutte adimensionali. La @fig-colonne-trave mette in evidenza i segni.

#ill("colonne-trave", 56%, [Lettura per griglie e per componenti di forza. Fonte 03a degli utili, p. 4.]) <fig-colonne-trave>

In riga si segue una griglia sotto i due carichi. In colonna si segue una forza sulle due griglie. La prima colonna ripete $a$, la seconda combina due bracci con segno opposto. Il determinante è $-a k (x_3+x_4)$. Con $a,k>0$ e distanze non negative il rango si perde se entrambe le griglie sono in punta, dove il momento è nullo. Con una sola in punta l'altra può distinguere la flessione. Questa configurazione può però fallire il vincolo di sensibilità sulla prima griglia.

Per invertire, sottraiamo le righe per eliminare la trazione. Poi moltiplichiamo la prima per $x_4$ e la seconda per $x_3$ e sommiamo per cancellare la flessione,
$ overline(p)_2=(v_1-v_2)/(k (x_3+x_4)), quad
 overline(p)_1=(x_4 v_1+x_3 v_2)/(a (x_3+x_4)) . $ <inversa-trave>
Occorre ancora moltiplicare per le portate per ottenere i newton. Quando le distanze sono uguali il primo carico normalizzato è la semisomma divisa per $a$ e il secondo è la semidifferenza divisa per $k x$. La semplice somma non cancella la flessione se i bracci sono diversi.

=== Quali dimensioni sono ammissibili?

Alla p. 214 compaiono quattro famiglie di vincoli. Valutiamo la resistenza con i massimi moduli nominali simultanei. Il maggior braccio è all'incastro, dove $d=L$. A una delle due fibre estreme gli effetti assiale e flessionale si sommano in modulo. Limitando la massima tensione normale al valore $sigma_"adm"$,
$ g_1=(p_(1,max))/A+(p_(2,max) L h)/(2 J)-sigma_"adm"<=0 . $ <resistenza-trave>
Se le due portate non si possono raggiungere insieme, il vincolo è conservativo. È il controllo sulle tensioni normali del modello del corso. Eventuali altre modalità di cedimento richiedono dati e verifiche ulteriori.

Per la freccia usiamo l'ascissa $s$ misurata ora dall'incastro e lo spostamento $w$ positivo verso il basso. Il braccio è $L-s$. Con piccole pendenze la curvatura ha espressione $w''(s)$ nella convenzione scelta. Integrando due volte e imponendo rotazione e spostamento nulli all'incastro si ha
$ E J w''(s)&=p_2 (L-s), quad w'(0)=w(0)=0, \
 E J w'(s)&=p_2 (L s-s^2/2), \
 E J w(s)&=p_2 ((L s^2)/2-s^3/6) . $ <freccia-trave>
Per $p_2>0$ la pendenza è non negativa su tutta la trave. Alla punta i termini cubici danno $L^3(1/2-1/6)=L^3/3$. Da qui il secondo vincolo e i limiti delle posizioni,
$ g_2=(p_(2,max) L^3)/(3 E J)-f_max<=0, quad 0<=x_i<=L . $ <limiti>

Siano ora $p_(1,min)$ e $p_(2,min)$ i minimi moduli non nulli che si chiede di rilevare, applicati separatamente. La soglia $xi_min$ di p. 214 ha le dimensioni di una deformazione. Benché chiamata sensibilità minima, in queste disequazioni rappresenta l'ampiezza minima richiesta della lettura al carico di prova. Da @letture-trave,
$ g_3=p_(1,min)/(E A)-xi_min>=0, quad
 g_(4,i)=(p_(2,min) h x_i)/(2 E J)-xi_min>=0 . $ <soglie-trave>
Questi ultimi margini devono essere positivi o nulli, mentre i primi due devono essere negativi o nulli. Per usare la convenzione di @progetto si cambiano i segni di $g_3$ e $g_(4,i)$. Il requisito trasversale impone $x_i>=(2 E J xi_min)/(p_(2,min) h)$. Se la distanza minima supera $L$, spostare la griglia non basta. I vincoli non garantiscono che ogni singola lettura sia grande per carichi combinati, perché trazione e flessione su una faccia possono compensarsi.

#nota("Quali indici controllare?")[A p. 214 sia la disuguaglianza sulla flessione minima sia i limiti geometrici riportano $i=3,5$. La stampa non precisa se intenda i soli indici 3 e 5 o tutti gli indici fra 3 e 5. A p. 213 compaiono tre sedi. La matrice di p. 215 e la nota 03a selezionano esplicitamente $x_3,x_4$. Nel progetto minimale applichiamo entrambe le verifiche a ciascuna delle due griglie attive. L'eventuale trattamento speciale della sede intermedia nel caso a tre griglie resta da chiarire.]

=== Dall'obiettivo generale alla posizione ottima

Le pp. 215–218 tornano a $min_(bold(x)) F(C(bold(x)),M(bold(x)))$. Per due letture e due forze, nel caso di rango pieno non occorre ridurre i dati. Con $M=I_2$ fissata si ha
$ M C=C, quad norm(I_2)=1, quad N_M=1, quad Delta M=0,
 quad epsilon_m=0, quad G_C=G_v=1 . $ <minimale-m>
Tutti i vettori sono ortogonali al nucleo nullo. Sostituendo in @obiettivo i due contributi diventano $epsilon_c$ ed $epsilon_v$ senza termini misti di combinazione. La maggiorazione di Wilkinson citata alle pp. 219–220 è quella ricostruita in @cond,
$ F_(min) (C)=F(C,I)=(epsilon_c+epsilon_v)K_(p) (C)
 <=(epsilon_c+epsilon_v) N_C/(1-N_C epsilon_c) . $ <criterio-trave>
Con $epsilon_c$ ed $epsilon_v$ fissati, per @ottimo-c la minimizzazione del limite equivale a quella di $N_C$ nel dominio $N_C epsilon_c<1$. Il pedice di $F_min$ identifica qui la realizzazione minimale. Il valore ottimo si indica con un asterisco. Se è ammissibile $N_C=1$, la p. 224 dà $F_min^ast <=(epsilon_c+epsilon_v)/(1-epsilon_c)$. Per $epsilon_c$ piccolo il limite è vicino alla somma degli errori. L'errore effettivo può essere inferiore, per esempio se le perturbazioni si compensano.

Vediamo quali variabili controllano l'uguaglianza fra i valori singolari. Le pp. 221–223 scrivono $C_min=[bold(c)_1 quad bold(c)_2]$. In questo paragrafo $bold(c)_j$ indica una *colonna*. Imporre $C_min^T C_min=alpha^2 I$ richiede di annullare il prodotto incrociato e uguagliare le norme,
$ bold(c)_1^T bold(c)_2=[a quad a] vec(k x_3,-k x_4)=a k (x_3-x_4)=0,
 quad => quad x_3=x_4=x . $ <ortogonale-trave>
Abbiamo diviso per $a k!=0$. Le due facce opposte rendono possibile la cancellazione, l'uguaglianza dei bracci la realizza. A questo punto
$ norm(bold(c)_1)^2=2a^2, quad norm(bold(c)_2)^2=2 k^2 x^2, quad
 2a^2=2 k^2 x^2 quad => quad x=a/k . $ <norme-trave>
La radice negativa è esclusa dal significato di distanza. Sostituiamo $a,k$ e usiamo $J/A=h^2/12$,
$ x_3=x_4=(2 J p_(1,max))/(A h p_(2,max))
 =h/6 p_(1,max)/p_(2,max) . $ <posizione>
La larghezza e il modulo elastico si cancellano nel rapporto. Entrambi continuano a influire sull'ampiezza delle letture. Una portata assiale maggiore richiede più braccio per equilibrare il segnale di flessione. Una portata trasversale maggiore richiede meno braccio. Per un progetto isotropo deve valere almeno $h p_(1,max)<=6 L p_(2,max)$. Nella pratica la dimensione della griglia e la zona di incollaggio possono ridurre l'intervallo utile.

=== Dimensionamento completo e verifica della misura

*Esempio didattico costruito.* Usiamo millimetri, newton e MPa, ricordando che 1 MPa equivale a 1 N/mm². Supponiamo $L=100$ mm, $h=5$ mm, $E=200000$ MPa, $sigma_"adm"=80$ MPa, $f_max="0,40"$ mm. Le portate sono 1000 N in trazione e 20 N nella direzione trasversale. Ai minimi carichi di 50 N e 1 N chiediamo almeno 4 µm/m per ciascuna prova separata. Non sono dimensioni o dati di un dispositivo di laboratorio.

*1. Posizioni.* Il rapporto tra le portate è 50. Per @posizione la distanza ottima è $5 dot 50/6 approx "41,67"$ mm dalla punta. Equivale a 58,33 mm dall'incastro. La condizione geometrica è rispettata per entrambe le griglie.

*2. Limite inferiore sulla larghezza.* Sostituiamo $A=b h$ e $J=b h^3/12$ in @resistenza-trave e @limiti. Moltiplichiamo per $b>0$. Con i parametri dati i due requisiti diventano
$ b >= (p_(1,max)/h+(6 p_(2,max) L)/h^2)/sigma_"adm"
 =(200+480)/80 " mm"="8,5" " mm", quad
 b >= (4 p_(2,max) L^3)/(E h^3 f_max)=8 " mm" . $ <b-min>
Il vincolo di resistenza è qui più severo. Con 8 mm la freccia sarebbe appena ammissibile, ma la tensione sarebbe 85 MPa.

*3. Limite superiore sulla larghezza.* Entrambi i carichi minimi sono il 5% della portata. In posizione ottima $k x=a$, quindi in entrambi i casi la lettura in modulo è $"0,05" a$. La richiesta si riduce a
$ p_(1,min)/(E b h)>=4 dot 10^(-6) quad => quad
 b<=50/(200000 dot 5 dot 4 dot 10^(-6)) " mm"="12,5" " mm" . $ <b-max>
L'intervallo ammissibile del modello è da 8,5 a 12,5 mm. Scegliamo 10 mm per lasciare margine da entrambi i lati. A 14 mm la sezione sarebbe più robusta ma il segnale minimo scenderebbe a circa 3,57 µm/m.

*4. Controllo indipendente.* Con $A=50$ mm² e $J=10 dot 125/12 approx "104,167"$ mm⁴ la tensione massima vale $1000/50+20 dot 100 dot 5/(2 dot "104,167") approx 68$ MPa. La freccia vale circa 0,32 mm, lo 0,32% della lunghezza, coerente con la piccola deformazione ipotizzata. I coefficienti sono $a=10^(-4)$ e $k="2,4" dot 10^(-6)$ $"mm"^(-1)$. Il prodotto $k x=10^(-4)$ conferma l'isotropia. Il segnale alle prove minime vale 5 µm/m. Alla combinazione dei due massimi una griglia legge 200 µm/m e l'altra zero. Per il capitolo B questo significa che la catena deve tollerare il massimo combinato.

*5. Dalle forze alle letture e ritorno.* Per 600 N e 5 N i due ingressi normalizzati sono 0,6 e 0,25. Con la distanza ottima si ha
$ vec(v_1,v_2)=10^(-4) mat(1,1;1,-1) vec("0,6","0,25")
 =10^(-6) vec(85,35) . $ <prova-trave>
La semisomma dà 60 µm/m e la semidifferenza 25 µm/m. Dividendo entrambe per 100 µm/m e moltiplicando per le rispettive portate si recuperano 600 e 5 N. La matrice ha due valori singolari uguali a $sqrt(2) dot 10^(-4)$. Si può avere un ottimo condizionamento anche quando il segnale è piccolo e richiede un'amplificazione accurata.

*6. Errore di montaggio.* Se la griglia inferiore viene posta 5 mm più vicino all'incastro, la sua lettura diminuisce di $"2,4" dot 5 dot "0,25"=3$ µm/m e scende a 32 µm/m. Usando ancora la vecchia taratura, la semisomma porta a 585 N e la semidifferenza a 5,3 N. Con i bracci reali @inversa-trave recupera i valori iniziali. In termini del § 3.2 è cambiata la matrice fisica. In laboratorio lo si può cercare caricando un asse alla volta e verificando se la ricostruzione dell'altro asse rimane prossima allo zero.

La p. 225 lascia aperta una decisione progettuale. Se diverse coppie $b,h$ sono ammissibili, si può privilegiare la sensibilità tenendo conto delle tolleranze di fabbricazione. Se la posizione ottima cade fuori dall'intervallo ammissibile, occorre minimizzare il condizionamento o il criterio di errore completo sulla regione effettivamente realizzabile. Se manca qualunque geometria ammissibile si devono rivedere sezione, materiale, portate o numero di griglie. Una lettura ridondante può migliorare la ricostruzione, ma da sola non riduce la tensione all'incastro.

== Preparazione all'esame orale

=== Percorso alla lavagna

Partirei dalla @fig-polso segnando sulla figura sia il punto dove si misura sia il punto rispetto a cui voglio esprimere il momento. Ricostruirei @polo dal prodotto vettoriale prima di scrivere la matrice a blocchi. Sulla @fig-croce sceglierei una colonna e indicherei in quali forze e momenti compare quel segnale. Invertirei poi il punto di vista e disegnerei le due facce della @fig-trave, il diagramma di @fig-asse-neutro e la matrice diretta. Spiegherei quali colonne cambiano con la portata e perché il segno di flessione dipende dalla faccia.

Per la parte matematica partirei dai residui, espanderei @costo-ls e ricaverei @normali. Disegnerei il piano della @fig-proiezioni e, accanto, le due sezioni della @fig-nucleo. Dal disegno deve risultare evidente quale vettore viene annullato da $M$ e quando si può usare @svd. Chiuderei con @criterio-trave e la derivazione della posizione dalle due condizioni su $C^T C$.

=== Domande introduttive e di comprensione

*Perché normalizzare i carichi prima di giudicare un sensore?* Una colonna può riferirsi ai newton e un'altra ai newton metro. Cambiare l'unità del momento modifica i valori numerici di una colonna fisica e può modificare il rapporto tra valori singolari. Moltiplicando per la portata espressa nella stessa unità si annulla questa dipendenza. La risposta a una componente unitaria normalizzata è la risposta alla sua portata. Chiederei poi se anche le uscite siano confrontabili. Un guadagno elettrico diverso su un solo canale modifica una riga e può cambiare il condizionamento.

*Quale informazione manca se due griglie coincidono sulla stessa faccia?* Con identica posizione e orientamento hanno righe uguali. Danno due letture della stessa combinazione di trazione e flessione. La media può ridurre un rumore incorrelato, ma lascia invariato il rango. Una domanda successiva è se basti spostarne una sulla stessa faccia. Con bracci diversi il determinante può diventare non nullo, ma le due sensibilità trasversali hanno lo stesso segno. Per distanze positive non posso annullare il prodotto fra le colonne come nella soluzione su facce opposte.

*Quale segno rivela la flessione?* Con la convenzione di @fig-trave la forza positiva verso il basso allunga la faccia superiore. Con griglie equidistanti la differenza vale $2 k x overline(p)_2$ e la somma vale $2a overline(p)_1$. Invertire il segno in una sola catena elettrica scambia il ruolo delle due combinazioni. Per controllarlo applicherei prima trazione pura e poi flessione pura, registrando anche la polarità del ponte.

#pagebreak(weak:true)
=== Domande matematiche e di confronto

*Perché i minimi quadrati restituiscono una sola stima anche quando i canali discordano?* La compatibilità richiederebbe che il dato appartenesse all'immagine di $C$. Cerco invece il punto più vicino nell'immagine. Il gradiente nullo impone che la differenza dal dato sia ortogonale a tutte le colonne. Per @pitagora-ls spostare la stima di $bold(z)$ aggiunge al costo $norm(C bold(z))^2$. Questo incremento è positivo per ogni spostamento non nullo solo se il nucleo di $C$ è nullo. Se manca il rango la proiezione delle letture resta unica, ma più carichi danno quella stessa proiezione.

*Basta controllare che $M C$ sia invertibile per usare $N_M$?* L'invertibilità impedisce di annullare una lettura ideale non nulla. Non impedisce di annullarne una componente. Disegnerei il dato $(1,1)^T$ e la selezione della sola prima coordinata. Il guadagno relativo vale $sqrt(2)$ mentre $N_M=1$. Per la trasposta posso invece dimostrare l'ortogonalità con il prodotto scalare. Se il docente sostituisse il dato ideale con una misura già disturbata, controllerei nuovamente la componente nel nucleo prima di usare la disuguaglianza.

*Perché compaiono sia $N_C$ sia $N_C^2$ nella propagazione?* I valori singolari della matrice normale sono i quadrati di quelli di $C$. Il sistema normale è quindi più sensibile a variazioni indipendenti dei suoi coefficienti. Se però la matrice e il termine noto provengono dalla stessa calibrazione e il dato nominale è compatibile, posso ricavare @diretta-ls senza separarli. Spiegherei quale modello di errore sto adottando prima di citare un limite. Confondere una maggiorazione con l'errore effettivo è particolarmente fuorviante in questo esempio.

=== Domande applicative, di approfondimento e trasversali

*Come stabilire se conviene una griglia aggiuntiva?* Calcolerei la direzione destra associata al valore singolare minimo e la risposta della nuova riga lungo quella direzione. Poi controllerei lo spettro completo. L'esempio di @aggiunta-riga mostra che il valore massimo può crescere lasciando invariato il minimo. Includerei rumore comune, variazioni della struttura e algoritmo di combinazione. Proverei infine carichi obliqui esclusi dalla taratura, confrontando i risultati con una configurazione a meno canali.

*Un valore quasi unitario di $R^2$ conclude la taratura?* Verificherei almeno la distribuzione dei residui, la copertura degli ingressi, la ripetibilità a carico costante e l'andamento in salita e discesa. Il quartetto di Anscombe mostra come un punto lontano possa sostenere da solo la pendenza. Nel caso multiasse controllerei anche carichi combinati, gli scarti sulle componenti che dovrebbero essere nulle e l'effetto del cambio di polo. Una taratura eccellente in una sola direzione non garantisce la ricostruzione del torsore.

*Che cosa ritroveremo nei sensori ottici?* Nel metodo di Lucas e Kanade del @cap-E più pixel contribuiscono a stimare due componenti di velocità. Al posto delle righe di sensibilità avremo gradienti di luminosità. Se sono paralleli osserviamo soprattutto una direzione, come con griglie quasi equivalenti. Una matrice normale quasi singolare segnala lo stesso problema di identificazione locale, anche se le grandezze fisiche sono cambiate.

*Una volta ricostruito il torsore, conosciamo il punto di contatto?* Per una forza pura applicata in un punto, il momento rispetto all'origine è il prodotto vettoriale del braccio per la forza. Spostare il punto lungo la retta d'azione lascia invariato il momento. Il sensore da solo non seleziona un punto della retta. Occorrono informazioni sulla superficie e sul tipo di azione trasmessa. È il passaggio dalla misura al polso alla ricostruzione del contatto del @cap-D.

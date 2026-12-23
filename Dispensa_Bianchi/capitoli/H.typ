#import "../stile.typ": *
#pagebreak(weak: true)
= Controllare l’energia e rendere il contatto <cap-H>

== Quando una porta può restituire energia?
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. 1-10 / loc. 1-10")

Una molla precaricata restituisce energia. Un simulatore numerico può restituirne più di quanta ne abbia ricevuta. Per distinguerli bisogna conservare la storia degli scambi. Il controllo di passività nel dominio del tempo (_Time-Domain Passivity Control_, TDPC) applica @passiva alle variabili misurate durante l’interazione.

In una rete a $M$ porte definiamo positive le potenze entranti. A sinistra usiamo $v_m$ e forza applicata al master, a destra $-v_s$ se $v_s$ è positiva verso l’ambiente e $f_s$ è la forza applicata dallo slave all’ambiente. La velocità negativa alla seconda porta incorpora già il cambio di segno. Per una rete con energia iniziale $E(0)$,
$ E(0)+integral_0^t sum_(i=1)^M f_i(tau)^T v_i(tau) dif tau>=0 quad forall t>=0 . $ <multi>
La proprietà richiede tutti gli ingressi ammissibili. Verificare un tracciato controlla quella realizzazione. Si assume che le variabili siano accessibili e che il campionamento rappresenti adeguatamente gli scambi.

L’osservatore di passività (_Passivity Observer_, PO) accumula i prodotti forza–velocità. Con energia iniziale nulla, passo costante $Delta T$ in s, forza in N e velocità in m/s, nel caso scalare a una porta,
$ E_"PO"(n)=Delta T sum_(k=0)^n f(k)v(k), quad E_"gen"=-E_"PO"(n) " se " E_"PO"(n)<0 . $ <po>
Una porta con $f v<0$ sta cedendo energia in quell’istante. Il sistema può farlo attingendo a energia già accumulata. Solo un saldo negativo richiede intervento nell’ipotesi di partenza. Per due porte si sommano le due potenze riferite allo stesso istante prima di moltiplicare per $Delta T$.
== Come correggere la forza senza un anello algebrico?
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. 11-27 / loc. 11-27")

Il controllore di passività (_Passivity Controller_, PC) deve eliminare il deficit. Le slide distinguono ridurre l’energia emessa dalla porta attiva e aumentare quella assorbita dalla passiva. La seconda strategia può richiedere interventi sproporzionati a velocità molto bassa. Con un unico PC, una porta ferma non permette di dissipare un deficit generato dall’altra.

Il confine da osservare è fra controllore bilaterale e attuatori. I dispositivi meccanici dissipativi ricevono forze e producono velocità, cioè hanno causalità di ammettenza. Il controllore riceve velocità e produce forze, cioè ha causalità di impedenza. Forze degli attuatori e velocità dei motori sono le variabili accessibili. La forza sulla mano non è direttamente la forza corretta nel software.

La figura fissa gli indici interni 2 e 3 ed esterni 1 e 4. Le frecce di velocità sono entranti da entrambi i lati.
#ill("pc", 60%, [Due controllori di passività a causalità di impedenza · 09, p. 14 · Ryu, Kwon e Hannaford, 2004]) <fig-pc>
Con $v_1=v_2$ e $v_4=v_3$ si modifica lo sforzo lasciando invariato il flusso. Anche se graficamente due segnali arrivano a un sommatore, in termini di porta si tratta di un’impedenza in serie.
$ f_1=f_2+alpha_1 v_2, quad f_4=f_3+alpha_2 v_3, quad P_"PC"=(f_"out"-f_"in")v=alpha v^2>=0 . $ <serie>
Ogni $alpha$ è in N s/m. Il segno positivo vale per la convenzione di forza entrante. La forza di reazione restituita alla mano contiene invece un termine frenante con segno negativo.

Per evitare di usare al passo $n$ la correzione ancora da calcolare, si usa fino a $n-1$ la storia già corretta. Da qui in avanti $W$ indica la somma delle potenze campionate della p. 16, con energia in J pari a $Delta T W$.
$ W_"prev"=sum_(k=0)^(n-1)[f_1(k)v_1(k)+f_4(k)v_4(k)], quad W(n)=W_"prev"+P_L+P_R . $ <storia>
Qui $P_L=f_2(n)v_2(n)$ e $P_R=f_3(n)v_3(n)$ sono le potenze nominali. A $n=0$ la somma vuota vale zero. Sostituendo @serie nei due prodotti corretti si trova
$ W_"corr"(n)=W(n)+alpha_1 v_2^2+alpha_2 v_3^2>=0 . $ <corretto>
La dissipazione minima per $W(n)<0$ porta il saldo a zero. Se si conserva direttamente l’energia, il contributo del PC è $Delta T alpha v^2$. Dimenticare il passo nel calcolo di $alpha$ altera sia le unità sia il valore. Dopo l’intervento si memorizza $W_"corr"$ per il campione successivo.
== Quale porta deve dissipare?
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. 28-42 / loc. 28-42")

Scriviamo $W=W(n)$, con $W_"prev">=0$ dal passo precedente. Se $W>=0$, anche con una potenza uscente, $alpha_1=alpha_2=0$. Per $W<0$ deve esistere almeno una porta attiva. Le due possibilità con una sola porta attiva sono
$ (alpha_1,alpha_2)=cases((-W/v_2^2,0) & P_L<0 <=P_R, (0,-W/v_3^2) & P_R<0<=P_L). $ <singola>
Nel primo caso la potenza sinistra corretta è $P_L-W=-(W_"prev"+P_R)<=0$. Quindi si è ridotta l’emissione senza invertirla. A destra vale il ragionamento simmetrico.

Se entrambe emettono, la sola condizione $alpha_1 v_2^2+alpha_2 v_3^2=-W$ lascia una libertà. Si impongono $P_L<=f_1 v_1<=0$ e $P_R<=f_4 v_4<=0$. La strategia delle pp. 32–41 dà priorità alla porta di sinistra. Il massimo consentito a sinistra è $alpha_1=-f_2/v_2$, che annulla $f_1$.

Definiamo $S=W_"prev"+P_R$, il saldo che resterebbe cancellando tutta l’uscita sinistra.
$ (alpha_1,alpha_2)=cases((-f_2/v_2,-S/v_3^2) & S<0,(-W/v_2^2,0) & S>=0). $ <doppia>
Per $S<0$ anche a forza sinistra nulla si deve dissipare $-S$ a destra. Rimane $f_4 v_4=P_R-S=-W_"prev"<=0$. Per $S>0$ basta frenare parzialmente a sinistra, dato che $f_1 v_1=-S<0$. Per $S=0$ i due rami coincidono, con $f_1=0$ e $alpha_2=0$. Quest’ultima uguaglianza di frontiera segue direttamente dalle formule.

#nota("Controllo dei denominatori")[Una potenza strettamente negativa implica velocità diversa da zero. Con $v=0$ la porta non dissipa per alcun coefficiente finito. Non calcolare $0/0$. Per velocità piccole il coefficiente può diventare molto grande. I casi ideali non definiscono una soglia numerica, una saturazione dell’attuatore o una correzione del saldo in presenza di saturazione.]

*Esempio ricostruito da @storia e @doppia.* Con somme di potenza $W_"prev"=2$, $P_L=-3$, $P_R=-4$ in W, $v_2=1$ e $v_3=2$ m/s, si ha $W=-5$ e $S=-2$. I coefficienti valgono 3 e 0,5 N s/m. Il primo PC assorbe 3 W, il secondo 2 W. Con passo di 1 ms si compensano 5 mJ. È un controllo algebrico, non una misura.
== Che cosa si perde con il ritardo?
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. 43-52 / loc. 43-52")

Consideriamo solo il canale con energia iniziale nulla. Ora $v_s$ è esplicitamente diretta verso l’ambiente. Senza ritardo $v_s=v_m$, $f_m=f_s$ e la potenza netta $f_m v_m-f_s v_s$ è zero. Con ritardi $T_1$ per il moto e $T_2$ per la forza,
$ E_"ch"(t)=integral_0^t [f_s(tau-T_2)v_m(tau)-f_s(tau)v_m(tau-T_1)] dif tau . $ <ritardo>
I due termini non si cancellano. La perdita di garanzia non equivale a generazione in ogni traiettoria. Con ritardo di ritorno $d_("SM")$ in campioni, il master può conoscere solo una combinazione del tipo
$ tilde(E)_"obs"(k)=Delta T sum_(i=0)^k [P_m(i)+P_s(i-d_("SM"))] . $ <asincrono>
Qui le due potenze sono già orientate verso l’interno. La seconda somma appartiene a un altro intervallo temporale e richiede anche dati precedenti all’origine. Il PO globale sincrono non è osservabile localmente in tempo reale. La prova con 15 ms di ritardo computazionale citata a p. 47 non stabilisce un limite generale per comunicazioni bilaterali.

L’approccio di passività nel dominio del tempo (_Time-Domain Passivity Approach_, TDPA) separa l’energia entrante da quella uscente. La p. 48 distingue la stima dell’energia nel canale di Artigas et al., gli osservatori direzionali di Ryu e Preusche e la formulazione combinata di Ryu, Artigas e Preusche. Per ogni direzione vale il vincolo causale $E_"out"<=E_"in,ricevuta"$. Conta quanto è già arrivato. Un modello locale di impedenza può calcolare una reazione prima del corrispondente scambio remoto.

#nota("Approfondimento facoltativo")[Dopo `09d_Notes.docx`, si veda Franken et al., 09c, p. 3 fisica, p. 743 stampata, passaggio evidenziato in “Time Domain Passivity Control”. L’invio di quantità di energia rende la contabilità direzionale robusta a ritardi variabili e perdita di pacchetti nel metodo discusso. Nella riflessione di impedenza predetta localmente, l’utente può però richiedere energia al master prima che sia entrata allo slave. Il PC impedisce quella forza per evitare un saldo negativo. L’avviso usa “Franke”, il PDF riporta Franken.]

La struttura a due livelli separa il calcolo dell’azione desiderata per trasparenza dalla verifica di quanto si possa applicare. Ciascun lato mantiene un serbatoio virtuale di energia (_energy tank_), aggiornato con lo scambio fisico e con pacchetti energetici fra i lati. Non si autorizza lavoro solo perché il modello lo prevede. Si controlla il contenuto locale disponibile. La p. 52 non assegna una legge numerica universale di trasferimento.
== Sostituire la reazione articolare con un indizio cutaneo
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. 53-65 / loc. 53-65")

Un’interfaccia cinestetica applica forze che possono modificare la traiettoria dell’utente. Una cutanea deforma localmente la pelle. Nella sostituzione sensoriale (_sensory substitution_) si devia l’informazione di contatto verso un dispositivo indossabile. Si elimina così il ramo di retroazione meccanica articolare che causava il problema di stabilità nello schema considerato. Questo non è un teorema su ogni altra dinamica del robot.

Nel caso della chirurgia mini-invasiva robot-assistita (_Robot-assisted Minimally Invasive Surgery_, RMIS) le slide studiano la localizzazione di inclusioni più rigide nel tessuto uterino, in particolare leiomiomi subserosi e intramurali. L’obiettivo ingegneristico è far percepire dove cambia la risposta alla palpazione. La perdita di informazione meccanica può rendere meno precisa la discriminazione della zona da trattare.
== Riprodurre morbidezza e scorrimento
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. 66-79 / loc. 66-79")

Nel dispositivo W-FYD un tessuto elastico avvolge il polpastrello. Trascinandolo lateralmente con i due motori si suggerisce scorrimento anche se il dito è fermo. Variandone la tensione si modifica la rigidezza percepita. Nell’esplorazione attiva è l’utente a premere. In quella passiva un meccanismo solleva il tessuto verso il dito. Si possono così separare tensione e profondità di contatto.

Le curve forza–affondamento su campioni ex vivo motivano l’uso della rigidezza. I provini con inclusioni permettono il confronto fra palpazione diretta e mediata. Le slide riportano una discriminazione comparabile nel compito descritto. Il CASR di @casr sfrutta un’area misurata per inferire una proprietà. Qui, nella direzione inversa, si comanda la meccanica dell’interfaccia per suggerirla. Non sono due funzioni matematicamente inverse.

Nel rinforzo cutaneo (_cutaneous enhancement_) il canale cinestetico resta presente. Siano $tau_("TLm")$ il comando del livello di trasparenza e $tau_("PLm")$ quello ammesso dal livello di passività. Le pp. 78–79 presentano una differenza e una mappatura scalare quando il secondo modulo è minore.
$ tau_c=tau_("TLm")-tau_("PLm"), quad tau_c=g(tau_("PLm")/tau_("TLm")) tau_("TLm"), quad g:[0,1] arrow RR . $ <cutaneo>
Per comandi uguali la differenza è zero. Per comandi concordi e denominatore non nullo $g(r)=1-r$ recupera la prima legge. La forma a rapporto richiede di verificare dominio e comando desiderato nullo. Non è fornita una regola per estendere $g$ a ogni inversione di segno.
== Generare vincoli virtuali per l’addestramento
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. 80-89 / loc. 80-89")

Nel simulatore per sacrocolpopessi l’obiettivo è riconoscere il promontorio sacrale ed evitare regioni vascolari durante l’esplorazione. La sequenza illustrata va dall’accesso all’esposizione, preparazione e fissaggio della rete, quindi alla chiusura. I vincoli virtuali di regione proibita (_Forbidden Region Virtual Fixtures_) generano azioni repulsive.

+ Il manipolatore esplora un percorso noto. Si registrano $z(t)$ e $F_z(t)$, ottenendo coppie etichettate di affondamento e forza. Una rete generativa avversaria condizionata (cGAN) amplia i dati. I campioni sintetici vanno distinti dalle prove.
+ Un percettrone multistrato usa due ingressi, strati intermedi da 450, 226 e 162 unità e quattro uscite SoftMax. La p. 84 indica accuratezze 0,968 in addestramento e 0,954 in prova, con perdite rispettivamente 0,082 e 0,100.
+ Dalle classi si ottengono zone vascolari da evitare e zone di grasso. Per profondità $d_z$, centro ottico $(u_0,v_0)$ e focali in pixel $f_x,f_y$ la p. 85 usa $x=(u-u_0)d_z/f_x$, $y=(v-v_0)d_z/f_y$, $z$ costante. Dai contorni si costruiscono le pareti.

La p. 82 richiede anche $b_h>K_("VF") Delta t/2+abs(B_("VF"))$, cioè il vincolo di @parete scritto per l’interfaccia. A passo fisso, irrigidire una regione vietata consuma parte del margine di smorzamento meccanico disponibile.

Per il bilancio di p. 82 si integrano $F_h dot v_h$ e $F_r dot v_r$ con versi entranti e si richiede $E_"tot"=E_h+E_r>=0$. Vicino al vincolo si usa la forza virtuale, lontano quella misurata. La p. 86 applica alla forza selezionata $F_r$ la correzione $F_("h,feed")=F_r-alpha v_h$ e per saldo negativo scrive $alpha=abs(E_"tot")/(v_h^2 epsilon)$. Se $epsilon$ rappresenta l’intervallo in secondi, l’unità risulta N s/m come in @corretto. Non sono chiariti il caso $v_h=0$ e la scelta a distanza esattamente pari alla soglia $c$.

#nota("Incongruenza di segno")[La p. 82 dà $F_("VF")=-K_("VF")d-B_("VF")v_r$ per $d=p_("robot")-p_("VF")$. La p. 86 mostra $+K_("VF")d-B_("VF")v_r$ con $d=p_r-p_("rd")$. Per lo stesso spostamento e la stessa azione i termini elastici sono opposti. Va verificata la definizione del riferimento e se la forza è applicata al robot o restituita alla mano.]

I ritardi misurati riportati a p. 87 sono $7,26 plus.minus 6,09$ ms per inseguimento, $2,67 plus.minus 1,44$ ms per forza e $9,93 plus.minus 6,26$ ms totali. Lo studio pilota con nove ginecologi, due esperti e sette in formazione, riporta punteggio di usabilità SUS 85, 79 e 87 nei due sottogruppi. Il carico di lavoro è valutato separatamente dal NASA Task Load Index (NASA-TLX). Sono valutazioni del simulatore.
Nello stesso questionario della p. 88 la scala delle singole risposte di usabilità va da 1 a 5. Per esempio, alla sufficienza degli indizi per distinguere zone sicure e rischiose corrisponde 3,9 ± 0,6. La domanda sulla difficoltà di interpretazione è formulata in senso opposto e riceve 1,5 ± 0,5. Nella scala NASA-TLX da 0 a 100 si leggono le seguenti medie e dispersioni.
#table(columns:(1.35fr,1fr,1.35fr,1fr),[Dimensione],[Punteggio],[Dimensione],[Punteggio],
[Richiesta mentale],[47,8 ± 21,05],[Prestazione],[65,6 ± 24,6],
[Richiesta fisica],[3,9 ± 4,6],[Sforzo],[37,8 ± 18,7],
[Pressione temporale],[0,7 ± 1,6],[Frustrazione],[8,9 ± 17,3])
== W-FYD AIR e segnalazione delle zone di rischio
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. 90-102 / loc. 90-102")

La p. 90 illustra una ricostruzione dei contorni mediante _alpha shapes_ per definire le pareti virtuali. La versione AIR sostituisce il sollevamento a camma con una camera pneumatica. Le dimensioni indicate passano da 100 × 60 × 36 mm e 100 g a 78 × 45 × 37 mm e 56 g. I motori tendono la fascia, la camera sposta il telaio. Nel modo attivo $theta=-theta_1=theta_2$ e $theta>0$ tende il tessuto. Con affondamento $delta$ la caratteristica obiettivo è $F(delta)=lambda delta^beta$.
$ sigma(theta)=m theta+q, quad F=sigma(theta)delta, quad theta=(lambda delta^(beta-1)-q)/m . $ <fyd>
La divisione presuppone $delta>0$ e $m!=0$. Per risposta lineare $beta=1$ basta un comando costante $(sigma-q)/m$. Per una risposta non lineare si aggiorna l’angolo con l’affondamento. La p. 95 riporta $sigma(theta)=0,002861 theta+0,1108$ nel sistema di taratura del banco e $delta(P)=(P+34,69)/60,06$ per la pressione. Non si trasferiscono questi coefficienti a un tessuto diverso senza taratura.

Nel modo passivo l’errore fra pressione richiesta e misurata alimenta un controllore proporzionale-integrale con saturazione. Pompa e valvola gestiscono gonfiaggio, mantenimento e scarico. Si identifica con un segnale a frequenza variabile un modello autoregressivo con ingresso esogeno (ARX) $A(z)y(t)=B(z)u(t)+e(t)$. La p. 96 riporta adattamento 95,66% e FPE 0,00028014. Il testo indica 3 Hz a −3 dB mentre l’asse è in rad/s. Poiché 3 Hz corrispondono a circa 18,85 rad/s, il valore non si può leggere come 3 rad/s.

Il Geomagic Touch guida la posizione. In zona sicura il rapporto forza–affondamento regola la tensione e la pressione suggerisce profondità. Entro 15 mm dalla parete lo scorrimento segnala pericolo. Indicando con $d_z$ la distanza indicata come $d z$, la p. 100 assegna 100 impulsi per $8<d_z<15$ mm, 170 per $5<d_z<8$ mm, 250 per $d_z<=5$ mm. Gli estremi 8 e 15 non sono assegnati esplicitamente.

Il confronto comprende otto partecipanti senza preparazione chirurgica o telerobotica e un chirurgo esperto, ciascuno nelle due condizioni. Per gli otto i punteggi SUS sono $86,2 plus.minus 6,7$ cinestetico e $92,2 plus.minus 8,4$ cutaneo. Per l’esperto 87,5 e 95. Le modalità sono riportate come statisticamente indistinguibili. Un vantaggio numerico non dimostra superiorità.

#pagebreak()
La tabella di p. 102 riporta punteggi per domande formulate in termini di *bassa* richiesta o fatica. Si mantiene quel verso. Le due colonne centrali sono relative agli otto partecipanti. L’ultima riporta la singola coppia dell’esperto nello stesso ordine.
#table(columns:(1.5fr,1fr,1fr,1fr),[Voce su 100],[Cinestetico],[Cutaneo],[Esperto],
[Richiesta mentale bassa],[68,1 ± 25,2],[77,9 ± 20,4],[60 / 70],
[Richiesta fisica bassa],[92,0 ± 8,0],[97,5 ± 2,1],[80 / 80],
[Pressione temporale bassa],[88,9 ± 12,2],[99,0 ± 0,0],[99 / 99],
[Prestazione],[73,8 ± 16,0],[75,0 ± 14,1],[80 / 90],
[Sforzo basso],[63,1 ± 21,7],[77,4 ± 16,5],[40 / 50],
[Frustrazione bassa],[96,4 ± 3,2],[98,5 ± 1,4],[90 / 95])
Il comfort dell’indossabile è valutato solo per la modalità cutanea su scala 1–5, con 4,6 ± 0,5 per il gruppo e 4 per l’esperto.
== Perché una parete digitale può generare energia?
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. 103-114 / loc. 103-114")

Nel contatto virtuale il modello numerico prende il posto del lato remoto. Quantizzazione, ritardo di calcolo e campionamento possono produrre vibrazione e rimbalzo. Per periodo $T$ in s, rigidezza virtuale $K$ in N/m e smorzamento virtuale $B$ in N s/m, la differenza all’indietro usa $[x(k)-x(k-1)]/T$. La funzione dal campione di posizione al termine di reazione, con segno assegnato alla chiusura, è
$ H(z)=K+B (z-1)/(T z), quad V(s)/F(s)=1/(m s+b), quad b>(K T)/2+abs(B). $ <parete>
Il dispositivo fisico ha massa $m$ e smorzamento $b$. La disuguaglianza è la condizione riportata per quel modello. La fonte non fornisce la dimostrazione generale. Tutti i termini a destra sono in N s/m. A $T>0$ fissato si ricava $K<2(b-abs(B))/T$. Se $b<=abs(B)$ il test non certifica alcuna rigidezza positiva. Aumentare lo smorzamento digitale non equivale ad aumentare quello meccanico.

#nota("Derivazione ricostruita")[Per illustrare il termine elastico, consideriamo una molla campionata mantenuta a $K x_k$ nell’intervallo. Il lavoro entrante è $K x_k Delta x$. L’incremento di $K x^2/2$ è $K x_k Delta x+K(Delta x)^2/2$. L’energia mancante cresce con il quadrato dello spostamento. A velocità costante lo smorzamento meccanico dissipa $b(Delta x)^2/T$. Per $B=0$ il confronto spiega la scala $K T/2$. Non dimostra il termine $abs(B)$ della condizione completa.]
La p. 114 richiama informazione tattile fino a 10 kHz e una frequenza di riferimento del ciclo di 1000 Hz, riducibile a qualche centinaio per superfici morbide. I due numeri riguardano requisiti distinti. Un ciclo a 1 kHz non campiona fedelmente tutta una banda di 10 kHz.
== Dal punto di interazione alle coppie attuate
#fonte("09_Bianchi_Telerobotics_part_2.pdf · orig. 115-141 / loc. 115-141")

Seguiamo una sola iterazione del ciclo di restituzione aptica (_haptic rendering_). La sua durata entra direttamente in @parete.
#ill("ciclo", 69%, [Dai sensori articolari all’amplificatore · 09, p. 116 · Springer Handbook of Robotics, come citato nella slide]) <fig-ciclo>
+ Acquisisci coordinate articolari $theta$ e velocità $dot(theta)$ dai sensori.
+ Applica la cinematica diretta $x=phi(theta)$ e $dot(x)=J(theta)dot(theta)$. Il punto che rappresenta la punta nell’ambiente virtuale è l’Haptic Interaction Point (HIP).
+ Verifica la collisione. Per il modello puntuale si determina se l’HIP è entrato nella superficie, spesso descritta da una maglia poligonale. Il tempo di esecuzione deve essere compatibile con il periodo.
+ All’esterno la forza di contatto è nulla. All’interno determina l’Intermediate Haptic Interaction Point (IHIP), il punto vincolato alla superficie al quale collegare la punta.
+ Calcola la reazione, trasformala in coppie e invia i comandi agli amplificatori.

Nel disegno la traiettoria entra dall’alto e prosegue verso la faccia laterale. Il punto geometricamente più vicino può cambiare faccia senza che la punta sia uscita.
#ill("ihip", 58%, [Il punto di superficie deve rispettare la storia del contatto · 09, p. 126 · Ho, Basdogan e Srinivasan, 1999]) <fig-ihip>
La freccia laterale in $P_4$ sarebbe incoerente con l’ingresso dalla faccia superiore. Mantenere memoria del contatto evita il salto della normale. L’accoppiamento virtuale (_virtual coupling_) collega il punto reale a quello vincolato. Per $r=x_("IHIP")-x_("HIP")$ il modello elastico con $k>0$ dà $f=k r$, esteso a $f=k r+b_c dot(r)$ con smorzamento relativo. Qui $b_c$ indica lo smorzamento dell’accoppiamento, distinto da quello fisico di @parete.

Per la parete monodimensionale di posizione $x_W$ della p. 132, lo spazio libero è a destra. La forza positiva spinge verso lo spazio libero.
$ F=cases(0 & x>x_W,K(x_W-x) & x<=x_W), quad tau=J^T f . $ <unilaterale>
La legge è continua al confine ma cambia pendenza. È un vincolo unilaterale. La stessa idea si applica ai poligoni di una geometria complessa anche quando la forma complessiva si deforma. Si possono introdurre smorzamento normale o tangenziale, attrito di Coulomb, attrito non lineare o vibrazioni all’impatto. Una guida virtuale modifica localmente il comando globale dell’utente come nel controllo condiviso.

#pagebreak()
*Derivazione ricostruita.* Per $J in RR^(d times q)$ e forza cartesiana di dimensione $d$, l’identità di potenza $f^T dot(x)=f^T J dot(theta)=tau^T dot(theta)$ per ogni velocità articolare dà la trasposta in @unilaterale. La p. 141 distingue il contatto puntiforme dai casi che richiedono anche rotazioni, come l’interazione con utensili complessi. Se si rappresentano anche i momenti occorre includere le velocità angolari coniugate nel prodotto di potenza e usare le corrispondenti righe del Jacobiano. Si ottengono $q$ coppie che l’amplificatore realizza mediante correnti. La relazione corrente–coppia specifica richiede i parametri del dispositivo.
== Che cosa si può verificare del laboratorio finale
#fonte("Calendario_Lezioni.pdf · p. 3, voce 25 del 14 dicembre · 09_Bianchi_Telerobotics_part_2.pdf · orig. e loc. 9–42 e 103–141")
Il registro documenta quattro ore di implementazione del TDPC e prova sperimentale su sistema robotico reale, interfacce aptiche, ambienti virtuali, visita e dimostrazioni. Sono disponibili gli schemi per calcolare PO e PC e per chiudere il ciclo aptico. Non risultano nella raccolta un programma dedicato al 14 dicembre, registrazioni delle porte o esiti numerici della sessione.

Come verifica proposta si registrerebbero tempi, velocità, forze nominali e corrette e coefficienti. Per ogni campione si ricostruirebbe @storia, si sceglierebbe il caso attivo e si confronterebbe @corretto con l’energia calcolata dalle forze effettivamente applicate. Poi si verificherebbe il periodo rispetto a @parete. Un saldo negativo e una sensazione di parete poco rigida sono problemi distinti. Il primo riguarda lo scambio di energia, la seconda la fedeltà percettiva.
*Esercizio di controllo costruito da @storia e @doppia.* Per isolare l’effetto dell’energia già accumulata, poniamo $v_2=v_3=1$ m/s, $f_2=-3$ N, $f_3=-2$ N e $Delta T=1$ ms. Le due porte emettono complessivamente 5 W. Nella tabella $W$ è espresso prima di moltiplicare per il passo, gli smorzamenti in N s/m e le forze in N.

#table(columns:(1fr,1fr,1fr,1.3fr,1fr,1fr),[$W_"prev"$],[$W$],[$S$],[$(alpha_1,alpha_2)$],[$f_1$],[$f_4$],
[6],[1],[4],[$(0,0)$],[−3],[−2],
[4],[−1],[2],[$(1,0)$],[−2],[−2],
[2],[−3],[0],[$(3,0)$],[0],[−2],
[1],[−4],[−1],[$(3,1)$],[0],[−1])
Nell’ultima riga mancano 4 mJ. Annullare la forza sinistra ne recupera 3. Il restante millijoule richiede la porta destra. Nel primo caso resta invece 1 mJ di credito. Sono quattro stati iniziali alternativi, non quattro campioni consecutivi.
#ripasso

*Il PC deve intervenire ogni volta che una porta eroga potenza?* No. Una molla può restituire energia già conservata. Si controlla prima il saldo complessivo.

*Perché la priorità a sinistra può richiedere due PC?* Esaurita l’uscita sinistra non è ammesso invertirne la direzione. Se il saldo precedente non copre la potenza destra occorre correggere anche quella porta.

*Che cosa accomuna canale ritardato e parete campionata?* Le grandezze usate per calcolare lo scambio possono riferirsi a istanti diversi. Nel canale occorre rispettare la causalità dell’energia comunicata. Nella parete il lavoro della forza mantenuta può divergere dalla variazione di energia potenziale.

*Perché la forza resa può essere diversa dalla forza misurata?* Scalatura, vincoli e dissipazione modificano il comando. Si può trasferire parte dell’informazione residua al canale cutaneo senza ripristinare la stessa forza articolare.

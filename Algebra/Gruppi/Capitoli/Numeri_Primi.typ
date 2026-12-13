//PACCHEETTI
#import "@preview/i-figured:0.2.4"
#import "@preview/great-theorems:0.1.2": *
#import "@preview/rich-counters:0.2.1": *
#import "@preview/physica:0.9.8": *
#import "template.typ": *
#import "variabili.typ": *
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

//set
#set page(paper: "a4")

#set heading(numbering: "1.1.1")

#set align(left)

//SHOW
#show link: text.with(fill: blue)
#show ref: text.with(fill: blue.darken(50%))

#show math.equation: i-figured.show-equation.with(only-labeled: true)
#show heading: i-figured.reset-counters

#show: great-theorems-init 

//TESTO
= Numeri primi 

#def(title : "Numero irriducibile")[
  Un intero $p gt 1$ si dice *irriducibile* se i suoi unici divisori positivi sono 1 e $p$.\ Un intero $m gt 1$ non irriducibile si dice *riducibile* 
]

#def(title : "Nunero primo")[
  Un intero $p gt 1$ si dice *primo* se 

  $ p | a dot b wide arrow.double.long wide  p | a space "oppure" space p | b quad forall a,b in ZZ $

  Un intero $m gt 1$ non primo si dice *composto*. 
]

#prop(title : "Euclide")[
  Un intero $p gt 1$ è primo se e solo se è irriducibile 
]
#proof[
  - Sia $p$ primo e che possa decomporsi come prodotto $p eq a dot b$. Per l'ipotesi di primalità posso supporre che $p | a$, ovvero che esiste $c in ZZ "tale che" a eq p dot c.$\ Se ne deduce che 

    $ p eq a dot b eq p dot c dot b space Aa space c dot b eq 1 space Aa space b eq c eq plus.minus 1 space Aa space a eq plus.minus p $

    Dunque gli unici divisori positivi di $p$ sono $1 "e" p$.

  - Assumiamo che $p$ sia irridcucibile e che $p$ sia un divisore di $a dot b$.\ Per l'ipotesi di irriducibilità $"MCD"(a,p) eq p "oppure" "MCD"(a,p) eq 1$. 
    
    Nel primo caso se ne deduce che $p | a$ mentre nel secondo si ha che $p | b$. 
]

#theo(title : "Teorema fondamentale dell'aritmetica")[
  Ogni intero positivo $n gt 1$ si scrive come prodotto si primi. Tale scrittura è unica a meno di permutazioni dei fattori. 
]
#proof[\
  Sia $n in NN$. Se n è primo abbiamo finito. Se $n$ non è primo allora si può scomporre come fattore di due valori $n_1, n_2 in NN "t.c." n_1 dot n_2 eq n$.\ Si ragione allo stesso modo su $n_1 "e" n_2$.

]<theo_fond_arit>

#pagebreak()

#theo(title : "Pitagora, Euclide")[
  Sia $p$ un numero primo, allora $sqrt(p)$ è un numero irrazionale
]
#proof[\
  Sia $p$ primo. Per assurdo suppongo che $sqrt(p) eq n/m in QQ$ con $"MCD"(n,m) eq 1$.\
  Allora $(n) + (m) eq "MCD"(n,m) eq (1)$.\
  Da ciò segue che $n r + m s eq 1 "per qualche" r,s in ZZ$\ 
  Dunque 
  $ sqrt(p) &eq sqrt(p) (n r + m s) \ &eq (sqrt(p) n) r + (sqrt(p) m) s \ &eq^(n eq sqrt(p)m) (sqrt(p) sqrt(p) m)r + (sqrt(p )m)s \ &eq^(sqrt(p) eq n /m) (p m)r + (n/m m)s eq (p m)r + n s $
  Da cui segue che $sqrt(p) "è intero tale che" 1 lt sqrt(p) lt p "ed inoltre" sqrt(p) | p quad $
  #text(fill : red, [$arrow.zigzag$])

]

#theo(title : "Euclide")[
  Esistono infiniti numeri primi 
]
#proof[\
  Per assurdo suppongo che l'insieme dei numeri primi sia finito, ossia ${p_1,dots,p_n}$.\
  Considero il numero $n eq p_1 dot dots dot p_n + 1$.

  Per il @theo_fond_arit[Teorema fondamentale dell'aritmetica] si ha che $n$ si scrive come prodotto di soli numeri primi, ma $n gt product_(k eq 1)^(n)p_k$, quindi non è uguale a nessun prodotto di primi.

]

#pagebreak(weak : true)

== Piccolo teorema di Fermat 

#prop[\
  sia $n gt 1$ un intero,$a in ZZ$ t.c. $"MCD"(a,n) eq 1$. Allora 

  $ x a equiv y a mod(n) quad arrow.double.l.r.long quad x equiv y mod(n) $
]<prop_mod>
#proof[\
  $(arrow.double.l$)\
  E' vera sempre, infatti se $y - x eq k n "per qualche" k$, allora $a(y-x) eq a k n $

  $(arrow.double)$\
  $ 
    x a equiv y a mod(n) quad &arrow.double^"def" quad exists k in ZZ "t.c." y a - x a eq k n quad \ 
    &arrow.double quad a(y-x) eq k n \ 
    &arrow.double quad (a(y-x))/n eq k 
  $
  Ma $"MCD"(a,n) eq 1$ dunque necessariamente $n | (y-x)$.\ 
  Da ciò si deduce che $y-x eq tilde(k)n$, che è esattamente la tesi 

]

#theo(title : "Piccolo Teorema di Fermat")[
  Sia $p$ primo e $a in ZZ_(gt 0)$ tale che $"MCD"(a,n) eq 1$. Allora 

  $ a^(p-1) equiv 1 mod(p) $
]
#proof[\
  Considero la collezione ${a, 2a, 3a, 4a, dots, (p-1)a}$.\ 
  Suppongo che $exists 0 lt.eq r lt s lt.eq p-1 "t.c." r a eq s a mod(p)$.\
  Allora dalla @prop_mod[Proposizione Precedente] si deduce che $r equiv s mod(p) quad arrow.zigzag$ che è assurdo.

  Quindi si ha che gli elementi di quell'insieme sono a due a due non congrui fra loro in $mod(p)$ né tantomeno congrui a $0$.

  L'insieme è dunque equivalente a $1,2, dots, p-1 mod(p)$.\
  $ &arrow.double quad a dot 2a dot dots dot (p-1)a equiv 1 dot 2 dot dots dot (p-1) mod(p) \ 
  &arrow.double quad a^(p-1) dot (p-1)! equiv (p-1)! mod(n) $

  Visto che $"MCD"(p,(p-1)!) eq 1$ si ha, sempre per la @prop_mod[proposizione precedente], che 
  $ a^(p-1) equiv 1 mod(p) $

]

#pagebreak(weak : true)

#cor[\
  Sia $p$ primo. Allora 
  $ a^p equiv a mod(p) wide forall a in ZZ $
]
#proof[\
  - Se $p | a quad arrow.double quad a^p equiv 0 equiv a mod(p)$
  - Se $p divides.not a quad arrow.double quad a^(p-1) equiv 1 mod(p) quad arrow.double quad a^p eq a^(p-1) dot a equiv 1 dot a mod(p)$
]

#pagebreak(weak : true)

== Funzione di Eulero 

#def(title : "Funzione di Eulero")[
  Sia $n gt.eq 1$. Con $phi.alt(n)$ si denota il numero di interi positivi minori o uguali a n e coprimi con esso.

  Per definizione si pone $phi.alt(1) eq 1$.
]

#xpl[\
  Sia $n eq 30$. Gli interi positivi minori o uguali a 30 e coprimi con esso sono $ U_30 eq {1, 7, 11, 13, 17, 19, 23, 29} $
  Dunque $phi.alt(30) eq abs(U_30) eq 8 $
]

#lemma[
  Un intero $n gt 1$ è primo se e solo se $phi.alt(n) eq n-1$. 
]
#proof[\
  $(arrow.double)$\
  Se $n$ è primo allora è coprimo con tutti gli interi positivi minori di n.

  $(arrow.double.l)$\
  Se $n eq a dot b quad arrow.double quad "MCD"(a,n) eq.not 1 and "MCD"(n,n) eq n gt 1 quad arrow.double quad phi.alt(n) lt.eq n-2$

]

#theo[
  Sia $p$ primo e $k in ZZ_(gt 0)$. Allora 
  $ phi.alt(p^k) eq p^k - p^(k-1) eq p^(k-1) dot (p-1) $
]
#proof[\
  Chiaramente si ha che $"MCD"(p^k, a) eq 1 "se e solo se" p divides.not a$.\ 
  Quindi gli elementi non coprimi con $p^k$ saranno 
  $ p, 2p, 3p, 4p, dots , (p^(k-1))p $
  Dunque l'insieme ${1,2,3,4,dots,p^k}$, che contiene $p^k$ elementi, ne ha esattamente $P^(k-1)$ che non vengono contati dalla funzione di Eulero.

  Quindi $phi.alt(p^k) eq p^k - p^(k-1)$
]

#pagebreak(weak :true) 

#def(title : "Funzione moltiplicativa")[
  Sia data $f : ZZ_(gt 0) aa ZZ$. Tale funzione $f$ è detta moltiplicativa se 

  $ f(n dot m) eq f(n) dot f(m) quad "ogniquado" "MCD"(n,m) eq 1 $
]

#prop[
  Siano $a,b,c in Z$. Allora 

  $ "MCD"(a, b dot c) eq 1 quad "se e solo se" quad cases("MCD"(a,b) eq 1, "MCD"(a,c) eq 1) $
]
#proof[\
  
]

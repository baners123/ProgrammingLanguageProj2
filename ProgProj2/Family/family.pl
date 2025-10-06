% logic/family.pl
% Knowledge base for family relationships.
% Fill in male/1, female/1, parent/2, married/2 facts using your assignments family tree.
% Rules below implement the required relationships.

% ---------- FACTS (EXAMPLES; REPLACE WITH YOUR ACTUAL TREE) ----------
% male(alex). female(riley).
% parent(alex, ben). parent(riley, ben).
% married(alex, riley).
% ... (Add the full set from your given family diagram)

% ---------- RULES ----------
spouse(X,Y)     :- married(X,Y) ; married(Y,X).

father(F,C)     :- parent(F,C), male(F).
mother(M,C)     :- parent(M,C), female(M).

son(S,P)        :- parent(P,S), male(S).
daughter(D,P)   :- parent(P,D), female(D).

sibling(A,B)    :- parent(P,A), parent(P,B), A \= B.
brother(B,S)    :- sibling(B,S), male(B).
sister(S,B)     :- sibling(S,B), female(S).

grandparent(G,C):- parent(G,P), parent(P,C).
grandfather(G,C):- grandparent(G,C), male(G).
grandmother(G,C):- grandparent(G,C), female(G).

aunt(A,N)       :- sister(A,P), parent(P,N).
aunt(A,N)       :- married(A,S), brother(S,P), parent(P,N).

uncle(U,N)      :- brother(U,P), parent(P,N).
uncle(U,N)      :- married(U,S), sister(S,P), parent(P,N).

cousin(C1,C2)   :- parent(P1,C1), parent(P2,C2), sibling(P1,P2), C1 \= C2.
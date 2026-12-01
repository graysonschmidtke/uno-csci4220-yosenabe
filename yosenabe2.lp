% Q2: Q1 + every area receives at least one number.
cand(X,Y,XX,YY) :- number(X,Y,_), area(XX,YY,A), X == XX, Y != YY.
cand(X,Y,XX,YY) :- number(X,Y,_), area(XX,YY,A), Y == YY, X != XX.

1 { target(X,Y,XX,YY) : cand(X,Y,XX,YY) } 1 :- number(X,Y,_).

covered(A) :- target(_,_,XX,YY), area(XX,YY,A).
:- area(_,_,A), not covered(A).

#show target/4.

% Q4: Q3 + goal sums.
cand(X,Y,XX,YY) :- number(X,Y,_), area(XX,YY,A), X == XX, Y != YY.
cand(X,Y,XX,YY) :- number(X,Y,_), area(XX,YY,A), Y == YY, X != XX.

1 { target(X,Y,XX,YY) : cand(X,Y,XX,YY) } 1 :- number(X,Y,_).

covered(A) :- target(_,_,XX,YY), area(XX,YY,A).
:- area(_,_,A), not covered(A).

% cells occupied by the path (start and end included)
occ(X,Y,CX,CY) :- target(X,Y,XX,YY), cell(CX,CY), X == XX, CX == X,
                   CY >= Y, CY <= YY.
occ(X,Y,CX,CY) :- target(X,Y,XX,YY), cell(CX,CY), X == XX, CX == X,
                   CY <= Y, CY >= YY.
occ(X,Y,CX,CY) :- target(X,Y,XX,YY), cell(CX,CY), Y == YY, CY == Y,
                   CX >= X, CX <= XX.
occ(X,Y,CX,CY) :- target(X,Y,XX,YY), cell(CX,CY), Y == YY, CY == Y,
                   CX <= X, CX >= XX.

:- occ(X1,Y1,CX,CY), occ(X2,Y2,CX,CY), (X1,Y1) < (X2,Y2).

% numbers moved into an area must add up to its goal
:- goal(A,G), S = #sum{ N,X,Y : target(X,Y,XX,YY), number(X,Y,N), area(XX,YY,A) },
   S != G.

#show target/4.

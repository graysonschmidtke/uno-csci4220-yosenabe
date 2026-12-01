% Q1: move each number in a straight line to a cell of some area.

% A candidate move: same row or column, different cell, inside an area.
cand(X,Y,XX,YY) :- number(X,Y,_), area(XX,YY,A), X == XX, Y != YY.
cand(X,Y,XX,YY) :- number(X,Y,_), area(XX,YY,A), Y == YY, X != XX.

1 { target(X,Y,XX,YY) : cand(X,Y,XX,YY) } 1 :- number(X,Y,_).

#show target/4.

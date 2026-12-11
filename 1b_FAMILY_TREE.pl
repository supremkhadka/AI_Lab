% LAB 1b - FAMILY TREE
%024-340.

parent(john, david).
parent(mary, david).

parent(john, lisa).
parent(mary, lisa).

parent(david, robert).
parent(susan, robert).

parent(david, emma).
parent(susan, emma).

male(john).
male(david).
male(robert).

female(mary).
female(lisa).
female(susan).
female(emma).

father(X, Y) :-
    parent(X, Y),
    male(X).

mother(X, Y) :-
    parent(X, Y),
    female(X).

sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

ancestor(X, Y) :-
    parent(X, Y).

ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).


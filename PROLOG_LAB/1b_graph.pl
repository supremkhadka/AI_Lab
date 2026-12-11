% LAB 1b - GRAPH SEARCH USING DEPTH-FIRST SEARCH (DFS)
%024-340

edge(a, b).
edge(a, c).
edge(b, d).
edge(b, e).
edge(c, f).
edge(d, g).
edge(e, g).
edge(f, g).

connected(X, Y) :-
    edge(X, Y).
connected(X, Y) :-
    edge(Y, X).

path(Start, Goal, Path) :-
    dfs(Start, Goal, [Start], ReversePath),
    reverse(ReversePath, Path).

dfs(Goal, Goal, Visited, Visited).

dfs(Current, Goal, Visited, Path) :-
    connected(Current, Next),
    \+ member(Next, Visited),
    dfs(Next, Goal, [Next|Visited], Path).

% LAB 1b - ROUTING
%024-340

road(kathmandu, pokhara, 200).
road(kathmandu, chitwan, 150).
road(pokhara, butwal, 110).
road(chitwan, butwal, 120).
road(butwal, lumbini, 25).
road(pokhara, lumbini, 180).

connection(X, Y, Distance) :-
    road(X, Y, Distance).
connection(X, Y, Distance) :-
    road(Y, X, Distance).

shortest_route(Start, Goal, Route, Distance) :-
    dijkstra([[0, [Start]]], Goal, [], Route, Distance).

% Destination reached: return the route.
dijkstra([[Distance, [Goal|Rest]]|_],
         Goal, _, Route, Distance) :-
    reverse([Goal|Rest], Route).

% Continue with the lowest-cost candidate.
dijkstra([[Cost, [Current|Rest]]|Queue],
         Goal, Visited, Route, Distance) :-
    (   member(Current, Visited)
    ->  dijkstra(Queue, Goal, Visited, Route, Distance)
    ;   findall(
            [NewCost, [Next, Current|Rest]],
            ( connection(Current, Next, RoadDistance),
              \+ member(Next, Visited),
              NewCost is Cost + RoadDistance
            ),
            NewPaths
        ),
        append(Queue, NewPaths, Combined),
        sort(Combined, Sorted),
        dijkstra(Sorted, Goal, [Current|Visited], Route, Distance)
    ).

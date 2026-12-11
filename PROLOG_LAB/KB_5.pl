% KB5 
%024-340

interested_in(aarav, robotics).
interested_in(sita, robotics).
interested_in(bikash, artificial_intelligence).
interested_in(rita, artificial_intelligence).

competitor(X, Y) :-
    interested_in(X, Z),
    interested_in(Y, Z),
    X \= Y.

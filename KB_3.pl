% KB3
%024-340 

club_member(aarav).
club_member(sita).
club_member(bikash).

completed_training(aarav).
completed_training(sita).

won_competition(bikash).
advanced_training(bikash).

% AND: both conditions must be true.
qualified(X) :-
    club_member(X),
    completed_training(X).

% OR: either condition is sufficient.
qualified(X) :-
    won_competition(X).

qualified(X) :-
    advanced_training(X).


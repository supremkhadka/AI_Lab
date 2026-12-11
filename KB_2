% KB2
%024-340

student(aarav).
student(sita).

club_member(aarav).
club_member(sita).

attends_training(aarav).
attends_training(sita).

trained(X) :-
    attends_training(X).

eligible(X) :-
    trained(X),
    club_member(X).


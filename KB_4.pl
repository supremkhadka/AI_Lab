% KB4
%024-340 

student(aarav).
student(sita).
student(bikash).

club_member(aarav).
club_member(sita).

interested_in(aarav, programming).
interested_in(bikash, programming).
interested_in(sita, electronics).

programming_student(X) :-
    student(X),
    interested_in(X, programming).


predict_exam(Attendance, Internal, pass) :-
    Attendance >= 75,
    Internal >= 15.
predict_exam(Attendance, Internal, fail) :-
    (Attendance < 75 ; Internal < 15).

:- initialization(main).
main :-
    predict_exam(80, 22, R1),
    predict_exam(60, 12, R2),
    write('Student 1 (80%, 22): '), write(R1), nl,
    write('Student 2 (60%, 12): '), write(R2), nl,
    halt.

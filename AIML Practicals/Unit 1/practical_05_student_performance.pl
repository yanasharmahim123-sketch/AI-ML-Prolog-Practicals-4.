marks(rachit, 88).
marks(aman, 65).
marks(priya, 92).
marks(rohit, 32).
marks(sneha, 55).

classify(Student, topper) :-
    marks(Student, M), M >= 80.
classify(Student, average) :-
    marks(Student, M), M >= 40, M < 80.
classify(Student, fail) :-
    marks(Student, M), M < 40.

:- initialization(main).
main :-
    write('Toppers: '), (classify(S, topper), write(S), write(' '), fail ; nl),
    write('Average: '), (classify(S, average), write(S), write(' '), fail ; nl),
    write('Fail: '),    (classify(S, fail), write(S), write(' '), fail ; nl),
    halt.

student(rachit).
student(aman).
student(priya).
student(rohit).
student(sneha).

course(ai).
course(ml).
course(python).
course(dsa).

enrolled(rachit, ai).
enrolled(rachit, python).
enrolled(aman, ml).
enrolled(priya, dsa).
enrolled(rohit, ai).
enrolled(sneha, python).

likes(rachit, coding).
likes(aman, math).
likes(priya, algorithms).

studies_with(X, Y, C) :-
    enrolled(X, C),
    enrolled(Y, C),
    X \= Y.

:- initialization(main).
main :-
    write('Students enrolled in ai: '),
    (enrolled(S, ai), write(S), write(' '), fail ; nl),
    write('Rachit studies ai with: '),
    (studies_with(rachit, P, ai), write(P), write(' '), fail ; nl),
    halt.

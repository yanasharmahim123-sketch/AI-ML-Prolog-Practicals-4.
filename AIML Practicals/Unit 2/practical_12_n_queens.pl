safe(_, [], _).
safe(Q, [Q1|Others], Dist) :-
    Q =\= Q1,
    abs(Q - Q1) =\= Dist,
    Dist1 is Dist + 1,
    safe(Q, Others, Dist1).

queens([], []).
queens([Col|Cols], [Q|Others]) :-
    queens(Cols, Others),
    select(Q, [1,2,3,4], _),
    safe(Q, Others, 1).

n_queens_4(Sol) :-
    Sol = [Q1, Q2, Q3, Q4],
    select(Q1, [1,2,3,4], R1),
    select(Q2, R1, R2),
    select(Q3, R2, R3),
    select(Q4, R3, []),
    safe(Q1, [Q2,Q3,Q4], 1),
    safe(Q2, [Q3,Q4], 1),
    safe(Q3, [Q4], 1).

:- initialization(main).
main :-
    (n_queens_4(Sol) ->
        write('4-Queens Solution: '), write(Sol), nl
    ;
        write('No solution.'), nl),
    halt.

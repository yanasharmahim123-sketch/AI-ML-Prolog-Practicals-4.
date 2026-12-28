f(X, Y) :-
    Y is -(X - 3) * (X - 3) + 10.

hill_climb(X, BestX, BestY) :-
    f(X, Y),
    X1 is X + 1, f(X1, Y1),
    X2 is X - 1, f(X2, Y2),
    (Y1 > Y, Y1 >= Y2 ->
        hill_climb(X1, BestX, BestY)
    ; Y2 > Y ->
        hill_climb(X2, BestX, BestY)
    ;
        BestX = X, BestY = Y).

:- initialization(main).
main :-
    hill_climb(0, BX, BY),
    write('Optimal X: '), write(BX), write(' | Max f(X): '), write(BY), nl,
    halt.

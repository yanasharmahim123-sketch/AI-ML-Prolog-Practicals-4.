f(X, Y) :-
    Y is -(X - 3) * (X - 3) + 10.

sa(X, T, BestX, BestY) :-
    T =< 0.1, !,
    BestX = X,
    f(X, BestY).
sa(X, T, BestX, BestY) :-
    f(X, CurrY),
    NextX is X + 1,
    f(NextX, NextY),
    Delta is NextY - CurrY,
    NewT is T * 0.85,
    (Delta >= 0 ->
        sa(NextX, NewT, BestX, BestY)
    ;
        sa(X, NewT, BestX, BestY)).

:- initialization(main).
main :-
    sa(0, 10.0, BX, BY),
    write('Simulated Annealing Best X: '), write(BX), write(' | f(X): '), write(BY), nl,
    halt.

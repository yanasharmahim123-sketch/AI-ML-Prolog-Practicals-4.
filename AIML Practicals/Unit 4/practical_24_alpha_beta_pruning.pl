alphabeta(leaf(V), _, _, _, V).
alphabeta(node(Children), Alpha, Beta, max, Best) :-
    ab_max(Children, Alpha, Beta, -1000, Best).
alphabeta(node(Children), Alpha, Beta, min, Best) :-
    ab_min(Children, Alpha, Beta, 1000, Best).

ab_max([], _, _, Val, Val).
ab_max([C|Cs], Alpha, Beta, Curr, Best) :-
    alphabeta(C, Alpha, Beta, min, V),
    NewCurr is max(Curr, V),
    NewAlpha is max(Alpha, NewCurr),
    (Beta =< NewAlpha -> Best = NewCurr ; ab_max(Cs, NewAlpha, Beta, NewCurr, Best)).

ab_min([], _, _, Val, Val).
ab_min([C|Cs], Alpha, Beta, Curr, Best) :-
    alphabeta(C, Alpha, Beta, max, V),
    NewCurr is min(Curr, V),
    NewBeta is min(Beta, NewCurr),
    (NewBeta =< Alpha -> Best = NewCurr ; ab_min(Cs, Alpha, NewBeta, NewCurr, Best)).

:- initialization(main).
main :-
    Tree = node([node([leaf(3), leaf(5)]), node([leaf(6), leaf(9)]), node([leaf(1), leaf(2)])]),
    alphabeta(Tree, -1000, 1000, max, Val),
    write('Alpha-Beta optimal value: '), write(Val), nl,
    halt.

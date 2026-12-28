max_val(A, B, A) :- A >= B, !.
max_val(_, B, B).

min_val(A, B, A) :- A =< B, !.
min_val(_, B, B).

minimax(leaf(V), _, V).
minimax(node(Children), max, Best) :-
    minimax_list(Children, min, Vals),
    max_list_val(Vals, Best).
minimax(node(Children), min, Best) :-
    minimax_list(Children, max, Vals),
    min_list_val(Vals, Best).

minimax_list([], _, []).
minimax_list([H|T], Player, [V|Vs]) :-
    minimax(H, Player, V),
    minimax_list(T, Player, Vs).

max_list_val([X], X).
max_list_val([H|T], M) :-
    max_list_val(T, M1),
    max_val(H, M1, M).

min_list_val([X], X).
min_list_val([H|T], M) :-
    min_list_val(T, M1),
    min_val(H, M1, M).

:- initialization(main).
main :-
    Tree = node([node([leaf(1), leaf(-1)]), node([leaf(0), leaf(1)])]),
    minimax(Tree, max, Val),
    write('Optimal Min-Max value for X: '), write(Val), nl,
    halt.

block(a).
block(b).
block(c).

on(a, b).
on(b, c).
on_table(c).

clear(X) :-
    block(X),
    \+ on(_, X).

valid_placement(X) :-
    on_table(X),
    \+ on(X, _).
valid_placement(X) :-
    on(X, Y),
    X \= Y,
    block(Y),
    \+ on_table(X).

valid_state :-
    \+ (block(X), \+ valid_placement(X)).

:- initialization(main).
main :-
    (valid_state -> write('Valid Blocks World state.'), nl ; write('Invalid state.'), nl),
    (clear(a) -> write('Block a is clear.'), nl ; write('Block a is not clear.'), nl),
    halt.

human(socrates).
mortal(X) :- human(X).

prove_mortal(X) :-
    mortal(X).

unify_terms(X, X).

:- initialization(main).
main :-
    (prove_mortal(socrates) ->
        write('Proven by resolution: mortal(socrates)'), nl
    ;
        write('Cannot prove.'), nl),
    (unify_terms(p(a, Y), p(X, b)) ->
        write('Unification succeeded: X='), write(X), write(', Y='), write(Y), nl
    ;
        write('Unification failed.'), nl),
    halt.

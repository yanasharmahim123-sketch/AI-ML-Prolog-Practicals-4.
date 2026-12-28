is_a(dog, mammal).
is_a(cat, mammal).
is_a(mammal, animal).

has(mammal, fur).
has(mammal, warm_blood).
can(animal, move).
can(animal, breathe).

ancestor(X, Y) :- is_a(X, Y).
ancestor(X, Y) :- is_a(X, Z), ancestor(Z, Y).

inferred_has(X, P) :- has(X, P).
inferred_has(X, P) :- ancestor(X, A), has(A, P).

inferred_can(X, A) :- can(X, A).
inferred_can(X, A) :- ancestor(X, P), can(P, A).

:- initialization(main).
main :-
    write('Inferred facts for dog:'), nl,
    (inferred_has(dog, P), write(' - dog has '), write(P), nl, fail ; true),
    (inferred_can(dog, A), write(' - dog can '), write(A), nl, fail ; true),
    halt.

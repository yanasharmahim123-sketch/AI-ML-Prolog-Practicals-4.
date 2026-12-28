color(red).
color(green).
color(blue).

map_coloring(A, B, C, D) :-
    color(A), color(B), color(C), color(D),
    A \= B, A \= C,
    B \= C, B \= D,
    C \= D.

:- initialization(main).
main :-
    (map_coloring(A, B, C, D) ->
        write('Map Coloring Solution: A='), write(A),
        write(', B='), write(B),
        write(', C='), write(C),
        write(', D='), write(D), nl
    ;
        write('No solution.'), nl),
    halt.

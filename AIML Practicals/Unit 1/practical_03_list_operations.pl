my_append([], L, L).
my_append([H|T], L, [H|R]) :-
    my_append(T, L, R).

my_reverse([], []).
my_reverse([H|T], R) :-
    my_reverse(T, RevT),
    my_append(RevT, [H], R).

my_member(X, [X|_]).
my_member(X, [_|T]) :-
    my_member(X, T).

my_length([], 0).
my_length([_|T], Len) :-
    my_length(T, L1),
    Len is L1 + 1.

:- initialization(main).
main :-
    my_append([1,2], [3,4], App),
    write('Append: '), write(App), nl,
    my_reverse([1,2,3,4], Rev),
    write('Reverse: '), write(Rev), nl,
    (my_member(3, [1,2,3,4]) -> write('3 is a member'), nl ; write('Not a member'), nl),
    my_length([1,2,3,4], Len),
    write('Length: '), write(Len), nl,
    halt.

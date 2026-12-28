edge(a, b, 2). edge(a, c, 4).
edge(b, d, 5). edge(b, e, 2).
edge(c, f, 3). edge(e, g, 1).
edge(d, g, 2). edge(f, g, 2).

h(a, 6). h(b, 4). h(c, 4).
h(d, 2). h(e, 1). h(f, 2). h(g, 0).

astar(Start, Goal, Path, Cost) :-
    h(Start, H),
    astar_search([node(H, 0, [Start])], Goal, RevPath, Cost),
    reverse(RevPath, Path).

astar_search([node(_, G, [Goal|Rest])|_], Goal, [Goal|Rest], G).
astar_search([node(_, G, [Curr|Rest])|Other], Goal, Path, Cost) :-
    findall(node(F, NewG, [Next, Curr|Rest]),
            (edge(Curr, Next, Step),
             \+ member(Next, [Curr|Rest]),
             NewG is G + Step,
             h(Next, H),
             F is NewG + H),
            Children),
    append(Other, Children, Open),
    sort(Open, SortedOpen),
    astar_search(SortedOpen, Goal, Path, Cost).

:- initialization(main).
main :-
    (astar(a, g, Path, Cost) ->
        write('A* Path: '), write(Path), write(' | Cost: '), write(Cost), nl
    ;
        write('No path'), nl),
    halt.

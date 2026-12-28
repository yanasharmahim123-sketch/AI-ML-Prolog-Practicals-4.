edge(a, b). edge(a, c).
edge(b, d). edge(c, e).
edge(d, g). edge(e, g).

h(a, 6). h(b, 4). h(c, 3).
h(d, 2). h(e, 1). h(g, 0).

gbfs(Start, Goal, Path) :-
    gbfs_search([h_node(0, [Start])], Goal, RevPath),
    reverse(RevPath, Path).

gbfs_search([h_node(_, [Goal|Rest])|_], Goal, [Goal|Rest]).
gbfs_search([h_node(_, [Curr|Rest])|Other], Goal, Path) :-
    findall(h_node(H, [Next, Curr|Rest]),
            (edge(Curr, Next), \+ member(Next, [Curr|Rest]), h(Next, H)),
            Children),
    append(Other, Children, Open),
    sort(Open, SortedOpen),
    gbfs_search(SortedOpen, Goal, Path).

:- initialization(main).
main :-
    (gbfs(a, g, Path) -> write('GBFS Path: '), write(Path), nl ; write('No path'), nl),
    halt.

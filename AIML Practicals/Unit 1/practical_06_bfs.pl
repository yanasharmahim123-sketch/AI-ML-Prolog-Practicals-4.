edge(a, b). edge(a, c).
edge(b, d). edge(b, e).
edge(c, f). edge(e, g).
edge(f, g).

bfs(Start, Goal, Path) :-
    bfs_queue([[Start]], Goal, RevPath),
    reverse(RevPath, Path).

bfs_queue([[Goal|Rest]|_], Goal, [Goal|Rest]).
bfs_queue([[Curr|Rest]|Other], Goal, Path) :-
    findall([Next, Curr|Rest],
            (edge(Curr, Next), \+ member(Next, [Curr|Rest])),
            NewPaths),
    append(Other, NewPaths, Queue),
    bfs_queue(Queue, Goal, Path).

:- initialization(main).
main :-
    (bfs(a, g, Path) -> write('BFS Shortest Path: '), write(Path), nl ; write('No path found'), nl),
    halt.

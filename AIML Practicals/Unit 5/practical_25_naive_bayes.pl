p_class(pos, 0.5).
p_class(neg, 0.5).

p_feat(pos, tall, 0.8).  p_feat(pos, heavy, 0.7).
p_feat(neg, tall, 0.2).  p_feat(neg, heavy, 0.3).

nb_score(Class, F1, F2, Score) :-
    p_class(Class, PC),
    p_feat(Class, F1, PF1),
    p_feat(Class, F2, PF2),
    Score is PC * PF1 * PF2.

classify(F1, F2, Class) :-
    nb_score(pos, F1, F2, SP),
    nb_score(neg, F1, F2, SN),
    (SP >= SN -> Class = pos ; Class = neg).

:- initialization(main).
main :-
    classify(tall, heavy, C),
    write('Predicted class for (tall, heavy): '), write(C), nl,
    halt.

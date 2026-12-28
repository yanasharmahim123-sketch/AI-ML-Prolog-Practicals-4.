accuracy(TP, TN, FP, FN, Acc) :-
    Total is TP + TN + FP + FN,
    Acc is ((TP + TN) / Total) * 100.0.

:- initialization(main).
main :-
    accuracy(4, 4, 1, 1, Acc),
    write('TP=4, TN=4, FP=1, FN=1'), nl,
    write('Accuracy: '), write(Acc), write('%'), nl,
    halt.

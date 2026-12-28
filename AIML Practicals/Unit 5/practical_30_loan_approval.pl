loan_status(Income, CreditScore, approved) :-
    Income >= 40000,
    CreditScore >= 650.
loan_status(Income, CreditScore, rejected) :-
    (Income < 40000 ; CreditScore < 650).

metrics(TP, FP, FN, Precision, Recall, F1) :-
    Precision is TP / (TP + FP),
    Recall is TP / (TP + FN),
    F1 is 2 * Precision * Recall / (Precision + Recall).

:- initialization(main).
main :-
    loan_status(50000, 700, S),
    write('Loan status (50000, 700): '), write(S), nl,
    metrics(3, 1, 1, P, R, F1),
    write('Precision: '), write(P), nl,
    write('Recall: '), write(R), nl,
    write('F1-Score: '), write(F1), nl,
    halt.

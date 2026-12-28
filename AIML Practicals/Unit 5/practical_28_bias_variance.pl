data_point(1, 0). data_point(2, 0). data_point(3, 1).
data_point(4, 0). data_point(5, 1). data_point(6, 1).

high_bias_predict(X, 1) :- X >= 4, !.
high_bias_predict(_, 0).

high_variance_predict(X, Y) :- data_point(X, Y), !.
high_variance_predict(_, 0).

:- initialization(main).
main :-
    high_bias_predict(3, B3),
    high_variance_predict(3, V3),
    write('At X=3 (true Y=1) -> High Bias pred: '), write(B3), nl,
    write('At X=3 (true Y=1) -> High Variance pred: '), write(V3), nl,
    halt.

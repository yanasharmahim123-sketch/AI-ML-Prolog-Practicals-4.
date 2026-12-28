min_max_scale(Val, Min, Max, Scaled) :-
    Scaled is (Val - Min) / (Max - Min).

standardize(Val, Mean, Std, Z) :-
    Z is (Val - Mean) / Std.

:- initialization(main).
main :-
    min_max_scale(30, 20, 40, S),
    standardize(30, 30, 7.071, Z),
    write('Min-Max Scaled value of 30 (range 20..40): '), write(S), nl,
    write('Standardized Z-score of 30 (mean 30, std 7.071): '), write(Z), nl,
    halt.

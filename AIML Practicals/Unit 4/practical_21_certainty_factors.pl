combine_cf(CF1, CF2, Res) :-
    CF1 > 0, CF2 > 0,
    Res is CF1 + CF2 * (1 - CF1).
combine_cf(CF1, CF2, Res) :-
    CF1 < 0, CF2 < 0,
    Res is CF1 + CF2 * (1 + CF1).
combine_cf(CF1, CF2, Res) :-
    MinAbs is min(abs(CF1), abs(CF2)),
    Res is (CF1 + CF2) / (1 - MinAbs).

:- initialization(main).
main :-
    C1 is 0.8 * 0.7,
    C2 is 0.6 * 0.9,
    combine_cf(C1, C2, Combined),
    write('CF1 = '), write(C1), nl,
    write('CF2 = '), write(C2), nl,
    write('Combined CF = '), write(Combined), nl,
    halt.

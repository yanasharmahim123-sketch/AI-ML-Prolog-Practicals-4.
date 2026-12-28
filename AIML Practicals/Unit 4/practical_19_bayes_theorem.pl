bayes_diagnosis(PD, PPosGivenD, PPosGivenNotD, PPos, PDGivenPos) :-
    PNotD is 1.0 - PD,
    PPos is (PPosGivenD * PD) + (PPosGivenNotD * PNotD),
    PDGivenPos is (PPosGivenD * PD) / PPos.

:- initialization(main).
main :-
    bayes_diagnosis(0.01, 0.99, 0.05, PPos, PDGivenPos),
    write('P(Positive) = '), write(PPos), nl,
    write('P(Disease | Positive) = '), write(PDGivenPos), nl,
    halt.

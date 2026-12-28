eligible_voting(Age, Citizenship) :-
    Age >= 18,
    Citizenship = indian.

eligible_driving_2w(Age, PassedTest) :-
    Age >= 16,
    PassedTest = yes.

eligible_driving_car(Age, PassedTest) :-
    Age >= 18,
    PassedTest = yes.

eligible_employment(Age) :-
    Age >= 18.

:- initialization(main).
main :-
    Age = 19, Cit = indian, Test = yes,
    (eligible_voting(Age, Cit) -> write('Voting: Eligible'), nl ; write('Voting: Not Eligible'), nl),
    (eligible_driving_2w(Age, Test) -> write('2W Driving: Eligible'), nl ; write('2W Driving: Not Eligible'), nl),
    (eligible_driving_car(Age, Test) -> write('Car Driving: Eligible'), nl ; write('Car Driving: Not Eligible'), nl),
    (eligible_employment(Age) -> write('Employment: Eligible'), nl ; write('Employment: Not Eligible'), nl),
    halt.

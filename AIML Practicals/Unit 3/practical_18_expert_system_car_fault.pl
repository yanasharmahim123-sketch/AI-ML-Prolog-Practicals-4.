symptom(engine_wont_crank).
symptom(lights_dim).

diagnose('Dead or weak battery') :-
    symptom(engine_wont_crank),
    symptom(lights_dim).

diagnose('Empty fuel tank or faulty fuel pump') :-
    symptom(engine_cranks),
    symptom(no_fuel_smell).

diagnose('Radiator leak or broken hose') :-
    symptom(engine_overheating),
    symptom(coolant_leak).

diagnose('Worn-out brake pads') :-
    symptom(squealing_brakes).

:- initialization(main).
main :-
    write('Diagnosis: '),
    (diagnose(D) -> write(D), nl ; write('Unknown fault.'), nl),
    halt.

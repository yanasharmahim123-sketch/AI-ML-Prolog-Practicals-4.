teaches(dr_sharma, ai).
teaches(prof_verma, dsa).
teaches(dr_nair, coa).
teaches(prof_gupta, python).

class_room(ai, fa11).
class_room(dsa, b204).
class_room(coa, c102).
class_room(python, lab3).

schedule(monday, '10:00', ai).
schedule(monday, '11:00', dsa).
schedule(tuesday, '09:00', coa).
schedule(wednesday, '14:00', python).

faculty_in_room(Faculty, Room) :-
    teaches(Faculty, Subject),
    class_room(Subject, Room).

:- initialization(main).
main :-
    write('Faculty teaching in fa11: '),
    (faculty_in_room(F, fa11), write(F), nl, fail ; true),
    write('Monday schedule:'), nl,
    (schedule(monday, T, Sub), write('  '), write(T), write(' -> '), write(Sub), nl, fail ; true),
    halt.

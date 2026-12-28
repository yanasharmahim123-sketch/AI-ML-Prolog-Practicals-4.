course(machine_learning, ai, python).
course(cybersecurity, security, linux).
course(cloud_computing, cloud, python).
course(computer_vision, ai, math).
course(web_engineering, web, javascript).

recommend(Interest, Skill, Course) :-
    course(Course, Interest, Skill).

recommend_any(Interest, Skill, Course) :-
    course(Course, Interest, _) ; course(Course, _, Skill).

:- initialization(main).
main :-
    write('Exact match for ai & python: '),
    (recommend(ai, python, C), write(C), write(' '), fail ; nl),
    write('Partial matches for ai & python: '),
    (recommend_any(ai, python, C), write(C), write(' '), fail ; nl),
    halt.

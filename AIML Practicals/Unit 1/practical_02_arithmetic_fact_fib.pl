arithmetic_ops(A, B) :-
    Sum is A + B,
    Diff is A - B,
    Prod is A * B,
    Quot is A / B,
    write('Sum: '), write(Sum), nl,
    write('Diff: '), write(Diff), nl,
    write('Prod: '), write(Prod), nl,
    write('Quot: '), write(Quot), nl.

factorial(0, 1).
factorial(N, F) :-
    N > 0,
    N1 is N - 1,
    factorial(N1, F1),
    F is N * F1.

fibonacci(0, 0).
fibonacci(1, 1).
fibonacci(N, F) :-
    N > 1,
    N1 is N - 1,
    N2 is N - 2,
    fibonacci(N1, F1),
    fibonacci(N2, F2),
    F is F1 + F2.

print_fib(N, N) :- !.
print_fib(I, N) :-
    fibonacci(I, F),
    write(F), write(' '),
    I1 is I + 1,
    print_fib(I1, N).

:- initialization(main).
main :-
    arithmetic_ops(10, 5),
    factorial(5, Fact),
    write('Factorial of 5: '), write(Fact), nl,
    write('Fibonacci series (7 terms): '),
    print_fib(0, 7), nl,
    halt.

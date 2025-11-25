guess() :-
    random(1, 11, Number),
    write('Try to guess a number between 1 and 10.'), nl,
    write('|: '),
    read(Guess),
    check_guess(Guess, Number).

check_guess(Guess, Number) :-
    Guess =:= Number,
    write('Correct!'), nl.

check_guess(Guess, Number) :-
    Guess < Number,
    write('Higher. '),
    read(NewGuess),
    check_guess(NewGuess, Number).

check_guess(Guess, Number) :-
    Guess > Number,
    write('Lower. '),
    read(NewGuess),
    check_guess(NewGuess, Number).
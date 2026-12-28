p_weather(sunny, 0.6).
p_weather(rainy, 0.4).

p_humidity(sunny, high, 0.2).  p_humidity(sunny, low, 0.8).
p_humidity(rainy, high, 0.8).  p_humidity(rainy, low, 0.2).

p_temp(sunny, hot, 0.7).   p_temp(sunny, cool, 0.3).
p_temp(rainy, hot, 0.3).   p_temp(rainy, cool, 0.7).

score(Weather, Hum, Temp, Score) :-
    p_weather(Weather, PW),
    p_humidity(Weather, Hum, PH),
    p_temp(Weather, Temp, PT),
    Score is PW * PH * PT.

predict(Hum, Temp, BestWeather, PSunny, PRainy) :-
    score(sunny, Hum, Temp, SS),
    score(rainy, Hum, Temp, SR),
    Total is SS + SR,
    PSunny is SS / Total,
    PRainy is SR / Total,
    (PSunny >= PRainy -> BestWeather = sunny ; BestWeather = rainy).

:- initialization(main).
main :-
    predict(high, cool, W, PS, PR),
    write('Prediction: '), write(W), nl,
    write('P(Sunny) = '), write(PS), nl,
    write('P(Rainy) = '), write(PR), nl,
    halt.

% Tema 11: Hotel (Prolog)
% Rulare: swipl tema.pl   apoi   ?- teste.

% camera(Numar, Etaj, Tip)
camera(101, 1, single).
camera(102, 1, dubla).
camera(201, 2, dubla).
camera(301, 3, apartament).

% rezervare(Client, Numar)
rezervare(ana,   102).
rezervare(mihai, 301).

% P1. Etajul camerei rezervate de un client
etaj_client(Client, Etaj) :-
    rezervare(Client, Nr),
    camera(Nr, Etaj, _).

% P2. Doua camere diferite de pe acelasi etaj
aceeasi_etaj(Nr1, Nr2) :-
    camera(Nr1, Etaj, _),
    camera(Nr2, Etaj, _),
    Nr1 \= Nr2.

% P3. Lista camerelor de un anumit tip
camere_tip(Tip, Lista) :-
    findall(Nr, camera(Nr, _, Tip), Lista).

% Bonus. Camerele pe care nu le-a rezervat nimeni
camere_nerezervate(Lista) :-
    findall(Nr, (camera(Nr, _, _), \+ rezervare(_, Nr)), Lista).

% ===== teste =====

teste :-
    verifica('P1 etaj_client(ana, E)', E, etaj_client(ana, E), [1]),
    verifica('P1 etaj_client(mihai, E)', E, etaj_client(mihai, E), [3]),
    verifica('P2 aceeasi_etaj(101, X)', X, aceeasi_etaj(101, X), [102]),
    verifica('P2 aceeasi_etaj(201, X)', X, aceeasi_etaj(201, X), []),
    verifica('P3 camere_tip(dubla, L)', L, camere_tip(dubla, L), [[102, 201]]),
    verifica('P3 camere_tip(single, L)', L, camere_tip(single, L), [[101]]),
    verifica('Bonus camere_nerezervate(L)', L, camere_nerezervate(L), [[101, 201]]).

verifica(Nume, Sablon, Scop, Asteptat) :-
    catch(findall(Sablon, Scop, Primit), E, Primit = eroare(E)),
    (   Primit == Asteptat
    ->  format("OK      ~w~n", [Nume])
    ;   format("GRESIT  ~w: am primit ~q, asteptam ~q~n", [Nume, Primit, Asteptat])
    ).
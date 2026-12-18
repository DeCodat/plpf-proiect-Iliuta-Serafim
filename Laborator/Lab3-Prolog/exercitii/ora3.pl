% Ora 3 (Prolog) - liste: [H|T], findall, taietura (!), quicksort
%
% swipl ora3.pl   apoi   ?- teste.
% fara instalare: https://swish.swi-prolog.org -> Program, lipiti tot fisierul in stanga;
%   in caseta din dreapta jos scrieti doar  teste.  (fara ?- in fata) si apasati Run!
% dupa ce modificati ceva:  ?- make.   si iar   ?- teste.

% O lista e goala [] sau are un prim element H si restul T: [H|T]
% Ca la Haskell: cazul [] si cazul [H|T]. Calculam cosul clientului

% ===== datele magazinului =====

% produs(Nume, Categorie, Pret, Stoc)
produs(ciocan,      scule,     45.5, 12).
produs(bormasina,   electrice, 389,   3).
produs(furtun,      gradina,   79,    0).
produs(surubelnita, scule,     19.9, 40).

% ===== exemple de la tabla =====

% lungimea unei liste: [] are 0, [_|T] are 1 + lungimea lui T
lungime([], 0).
lungime([_|T], N) :- lungime(T, N1), N is N1 + 1.

% findall(Ce, Conditie, Lista): toate raspunsurile, intr-o lista
toate_produsele(L) :- findall(P, produs(P, _, _, _), L).

% ?- member(ciocan, [furtun, ciocan]).      true
% ?- append([1, 2], [3], L).               L = [1, 2, 3]

% taietura (!): odata ajuns aici, Prolog nu mai cauta alte variante
primul_scump(P) :- produs(P, _, Pret, _), Pret > 50, !.
% ?- primul_scump(P).    P = bormasina   (fara ; furtun)

% quicksort: luam primul element ca pivot, impartim restul in
% mai mici si mai mari, sortam fiecare parte si le lipim cu append
imparte(_, [], [], []).
imparte(P, [X|T], [X|Mici], Mari) :- X =< P, !, imparte(P, T, Mici, Mari).
imparte(P, [X|T], Mici, [X|Mari]) :- imparte(P, T, Mici, Mari).

quicksort([], []).
quicksort([P|T], S) :-
    imparte(P, T, Mici, Mari),
    quicksort(Mici, SMici),
    quicksort(Mari, SMari),
    append(SMici, [P|SMari], S).
% ?- quicksort([3, 1, 2], L).    L = [1, 2, 3]

% ===== EXERCITII =====

% 1. Suma unei liste de numere, recursiv (ca lungime)
suma([], 0).
suma([X|T], S) :- suma(T, S1), S is X + S1.

% 2. Pentru o lista de nume de produse, lista preturilor lor
preturi([], []).
preturi([P|Ps], [Pret|Preturi]) :-
    produs(P, _, Pret, _),
    preturi(Ps, Preturi).

% 3. Totalul cosului: preturile, apoi suma lor
total_cos(Cos, T) :-
    preturi(Cos, Preturi),
    suma(Preturi, T).

% 4. Lista numelor sculelor, cu findall
nume_scule(L) :- findall(P, produs(P, scule, _, _), L).

% 5. Starea unui produs: epuizat daca stocul e 0, altfel in_stoc
%    Cu taietura: dupa ce am gasit ca e epuizat, nu mai incercam a doua clauza
stare(P, epuizat)  :- produs(P, _, _, 0), !.
stare(P, in_stoc) :- produs(P, _, _, _).

% 6. Toate preturile, de la mic la mare: findall, apoi quicksort
preturi_sortate(L) :-
    findall(Pret, produs(_, _, Pret, _), Preturi),
    quicksort(Preturi, L).

% Bonus: livrare gratuita daca totalul cosului e de cel putin 200 de lei
livrare_gratuita(Cos) :-
    total_cos(Cos, T),
    T >= 200.

% ===== teste =====

teste :-
    verifica('lungime([a, b, c], N)', N, lungime([a, b, c], N), [3]),
    verifica('suma([45.5, 19.9], S)', S, suma([45.5, 19.9], S), [65.4]),
    verifica('suma([], S)', S, suma([], S), [0]),
    verifica('preturi([ciocan, surubelnita], L)', L, preturi([ciocan, surubelnita], L), [[45.5, 19.9]]),
    verifica('total_cos([ciocan, surubelnita], T)', T, total_cos([ciocan, surubelnita], T), [65.4]),
    verifica('nume_scule(L)', L, nume_scule(L), [[ciocan, surubelnita]]),
    verifica('primul_scump(P)', P, primul_scump(P), [bormasina]),
    verifica('quicksort([3, 1, 2], L)', L, quicksort([3, 1, 2], L), [[1, 2, 3]]),
    verifica('stare(furtun, S)', S, stare(furtun, S), [epuizat]),
    verifica('stare(ciocan, S)', S, stare(ciocan, S), [in_stoc]),
    verifica('preturi_sortate(L)', L, preturi_sortate(L), [[19.9, 45.5, 79, 389]]),
    verifica('bonus: livrare_gratuita([bormasina])', da, livrare_gratuita([bormasina]), [da]),
    verifica('bonus: livrare_gratuita([ciocan])', da, livrare_gratuita([ciocan]), []).

% doar pentru teste, nu e nevoie sa o modificati
% verifica(Nume, Sablon, Scop, Asteptat): toate solutiile lui Scop, in ordine
verifica(Nume, Sablon, Scop, Asteptat) :-
    catch(findall(Sablon, Scop, Primit), E, Primit = eroare(E)),
    (   Primit == Asteptat
    ->  format("OK      ~w~n", [Nume])
    ;   format("GRESIT  ~w: am primit ~q, asteptam ~q~n", [Nume, Primit, Asteptat])
    ).
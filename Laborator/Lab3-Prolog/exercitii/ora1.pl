% Ora 1 (Prolog) - fapte, reguli, interogari
%
% swipl ora1.pl   apoi   ?- teste.
% fara instalare: https://swish.swi-prolog.org -> Program, lipiti tot fisierul in stanga;
%   in caseta din dreapta jos scrieti doar  teste.  (fara ?- in fata) si apasati Run!
% dupa ce modificati ceva:  ?- make.   si iar   ?- teste.

% Acelasi magazin ca la Haskell, dar scris ca fapte: ce e adevarat despre produse
% O regula spune cand e adevarat altceva. Prolog cauta singur toate raspunsurile

% ===== datele magazinului =====

% produs(Nume, Categorie, Pret, Stoc)
produs(ciocan,      scule,     45.5, 12).
produs(bormasina,   electrice, 389,   3).
produs(furtun,      gradina,   79,    0).
produs(surubelnita, scule,     19.9, 40).

% ===== exemple de la tabla =====

% P e in stoc daca exista produsul P cu stocul S si S > 0
in_stoc(P) :- produs(P, _, _, S), S > 0.

% virgula inseamna SI
scula_ieftina(P) :- produs(P, scule, Pret, _), Pret < 30.

% interogari de incercat in consola:
%   ?- produs(ciocan, C, Pret, _).
%   ?- in_stoc(P).          (apasati ; pentru urmatorul raspuns)

% ===== EXERCITII =====

% 1. P e din categoria C
din_categoria(P, C) :- produs(P, C, _, _).

% 2. P e scump: pretul e peste 50 de lei
scump(P) :- produs(P, _, Pret, _), Pret > 50.

% 3. P e epuizat: stocul e 0
epuizat(P) :- produs(P, _, _, 0).

% 4. P si Q sunt din aceeasi categorie, dar sunt produse diferite
%    hint: aceeasi variabila C de doua ori, apoi P \= Q
aceeasi_categorie(P, Q) :- produs(P, C, _, _), produs(Q, C, _, _), P \= Q.

% Bonus: valoarea stocului unui produs: V is Pret * Stoc
valoare(P, V) :- produs(P, _, Pret, Stoc), V is Pret * Stoc.

% ===== teste =====

teste :-
    verifica('in_stoc', P, in_stoc(P), [ciocan, bormasina, surubelnita]),
    verifica('din_categoria(P, scule)', P, din_categoria(P, scule), [ciocan, surubelnita]),
    verifica('scump(P)', P, scump(P), [bormasina, furtun]),
    verifica('epuizat(P)', P, epuizat(P), [furtun]),
    verifica('aceeasi_categorie(P, Q)', P-Q, aceeasi_categorie(P, Q), [ciocan-surubelnita, surubelnita-ciocan]),
    verifica('bonus: valoare(ciocan, V)', V, valoare(ciocan, V), [546.0]),
    verifica('bonus: valoare(bormasina, V)', V, valoare(bormasina, V), [1167]).

% doar pentru teste, nu e nevoie sa o modificati
% verifica(Nume, Sablon, Scop, Asteptat): toate solutiile lui Scop, in ordine
verifica(Nume, Sablon, Scop, Asteptat) :-
    catch(findall(Sablon, Scop, Primit), E, Primit = eroare(E)),
    (   Primit == Asteptat
    ->  format("OK      ~w~n", [Nume])
    ;   format("GRESIT  ~w: am primit ~q, asteptam ~q~n", [Nume, Primit, Asteptat])
    ).
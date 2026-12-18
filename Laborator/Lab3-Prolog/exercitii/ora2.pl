% Ora 2 (Prolog) - recursivitate si backtracking
%
% swipl ora2.pl   apoi   ?- teste.
% fara instalare: https://swish.swi-prolog.org -> Program, lipiti tot fisierul in stanga;
%   in caseta din dreapta jos scrieti doar  teste.  (fara ?- in fata) si apasati Run!
% dupa ce modificati ceva:  ?- make.   si iar   ?- teste.

% Categoriile magazinului formeaza un arbore, iar rolurile din aplicatie se mostenesc
% O regula care se apeleaza pe ea insasi merge din aproape in aproape pana la capat

% ===== datele magazinului =====

% produs(Nume, Categorie, Pret, Stoc)
produs(ciocan,      scule,     45.5, 12).
produs(bormasina,   electrice, 389,   3).
produs(furtun,      gradina,   79,    0).
produs(surubelnita, scule,     19.9, 40).

% subcategorie(Copil, Parinte)
subcategorie(scule,     unelte).
subcategorie(electrice, unelte).
subcategorie(gradina,   casa).
subcategorie(unelte,    magazin).
subcategorie(casa,      magazin).

% rolurile dintr-o aplicatie: admin le are pe toate ale lui editor, etc
mosteneste(admin,  editor).
mosteneste(editor, viewer).

permisiune(viewer, citeste).
permisiune(editor, scrie).
permisiune(admin,  sterge).

% ===== exemple de la tabla =====

% inclus(C, Sus): C e in Sus, direct sau prin intermediari
inclus(C, Sus) :- subcategorie(C, Sus).                    % cazul de baza
inclus(C, Sus) :- subcategorie(C, X), inclus(X, Sus).      % un pas, apoi recursiv

% ?- inclus(scule, X).    da X = unelte ; X = magazin

% suma_n(N, S): S = 1 + 2 + ... + N
suma_n(0, 0).
suma_n(N, S) :- N > 0, N1 is N - 1, suma_n(N1, S1), S is N + S1.

% ===== EXERCITII =====

% 1. Rolul R il contine pe R2, direct sau indirect (ca inclus)
are_rol(R, R2) :- mosteneste(R, R2).
are_rol(R, R2) :- mosteneste(R, X), are_rol(X, R2).

% 2. R poate face actiunea A: o are el sau o are un rol pe care il contine
poate(R, A) :- permisiune(R, A).
poate(R, A) :- are_rol(R, R2), permisiune(R2, A).

% 3. Produsul P se afla in categoria Sus, oricat de sus ar fi ea
produs_in(P, Sus) :- produs(P, C, _, _), (C = Sus ; inclus(C, Sus)).

% 4. Factorialul: factorial(0, 1), apoi N! = N * (N - 1)!
factorial(0, 1).
factorial(N, F) :- N > 0, N1 is N - 1, factorial(N1, F1), F is N * F1.

% Bonus: la ce adancime e o categorie (magazin are adancimea 0)
adancime(magazin, 0).
adancime(C, N) :- subcategorie(C, Parinte), adancime(Parinte, N1), N is N1 + 1.

% ===== teste =====

teste :-
    verifica('inclus(scule, X)', X, inclus(scule, X), [unelte, magazin]),
    verifica('are_rol(admin, X)', X, are_rol(admin, X), [editor, viewer]),
    verifica('poate(admin, A)', A, poate(admin, A), [sterge, scrie, citeste]),
    verifica('poate(viewer, A)', A, poate(viewer, A), [citeste]),
    verifica('produs_in(P, unelte)', P, produs_in(P, unelte), [ciocan, bormasina, surubelnita]),
    verifica('produs_in(P, casa)', P, produs_in(P, casa), [furtun]),
    verifica('factorial(5, F)', F, factorial(5, F), [120]),
    verifica('bonus: adancime(scule, N)', N, adancime(scule, N), [2]),
    verifica('bonus: adancime(magazin, N)', N, adancime(magazin, N), [0]).

% doar pentru teste, nu e nevoie sa o modificati
% verifica(Nume, Sablon, Scop, Asteptat): toate solutiile lui Scop, in ordine
verifica(Nume, Sablon, Scop, Asteptat) :-
    catch(findall(Sablon, Scop, Primit), E, Primit = eroare(E)),
    (   Primit == Asteptat
    ->  format("OK      ~w~n", [Nume])
    ;   format("GRESIT  ~w: am primit ~q, asteptam ~q~n", [Nume, Primit, Asteptat])
    ).
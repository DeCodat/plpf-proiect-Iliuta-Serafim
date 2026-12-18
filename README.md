Iliuta-Serafim_Media prezinta:  Proiect PLPF — Tema 11: Hotel

 Ce am făcut și cum am lucrat
Am făcut proiectul pe tema hotelului, pe aceleași date din enunț (fără să modific camerele sau rezervările):
- În **`tema.hs`** am pus tipurile și funcțiile cerute (`H1`–`H3` și bonusul): camerele libere, reducerea pe nopți cu gărzi, căutarea cu `Maybe` și filtrarea pe tipul camerei. La testare am folosit `fmap numar` pentru `Maybe Camera` ca să verific mai simplu numărul camerei găsite.
- În **`tema.pl`** am trecut datele în fapte (`camera/3`, `rezervare/2`) și am scris regulile pentru etaj, camere de pe același etaj, listele cu `findall` și camerele libere cu `\+`.
- În **`laborator/`** am pus fișierele de la laborator (întâlnirile 1 și 3), pe care le-am testat pe parcurs în GHCi / SWI-Prolog / playgroun­d-uri.
- Am folosit un asistent AI ca să verific mai repede sintaxa, cazurile de test și să îmi deblochez câteva erori de tip/rulare, apoi am citit și verificat eu fiecare funcție și regulă.

Cum se rulează? Buna intrebare...

(-) Haskell (`tema.hs`)
Din browser : play.haskell.org
lipești tot codul (care are deja main = ... la final) și apeși Run 

(-) Prolog (tema.pl) 
Din browser : swish.swi-prolog.org 
-lipești tot codul în editorul din stânga, iar în caseta din dreapta jos scrii doar teste
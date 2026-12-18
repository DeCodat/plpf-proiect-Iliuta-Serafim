// Ora 2 - substitutie si conversiile alfa, beta, eta
//
// Copiati tot in https://www.typescriptlang.org/play si dati Run
// unde e -1 aveti de completat

// Aceleasi functii ca la ora 1. Azi ne uitam la ce face calculatorul
// cand le apelam: pune argumentul in locul parametrului (beta)

// ===== de la ora 1 =====

const pretCuTVA = (cota: number) => (pret: number): number => pret + pret * cota / 100;
const reducere = (procent: number) => (pret: number): number => pret - pret * procent / 100;

// ===== exemple de la tabla =====

// aplica o functie de doua ori:  f(f(x))
const deDouaOri = <T>(f: (x: T) => T) => (x: T): T => f(f(x));

// aplicare partiala: pretCuTVA(21) e o functie care asteapta pretul,
// deci  pretCuTVA(21)(100)  da 121

// ===== EXERCITII =====

// 1. Reduceti pe hartie, pas cu pas:  deDouaOri((y) => y + 20)(100)
//    Apoi scrieti expresia aici. Trebuie sa dea 140
const ex1: number = deDouaOri((y: number) => y + 20)(100);

// 2. Calculatorul de TVA 21%, scris fara parametru (eta):
//    din  (pret) => pretCuTVA(21)(pret)  ce ramane?
const tva21 = pretCuTVA(21);

// 3. Doua reduceri de 10%, una dupa alta, cu deDouaOri
//    Iese la fel ca o reducere de 20%? Comparati cu  reducere(20)(100)
const douaReduceri = deDouaOri(reducere(10));

// Bonus: rulati  console.log(["1", "2", "3"].map(parseInt));
//        De ce iese [1, NaN, NaN]? Cum il reparati?

// ===== teste =====

verifica("ex1", ex1, 140);
verifica("tva21(100)", tva21(100), 121);
verifica("douaReduceri(100)", douaReduceri(100), 81);

// doar pentru teste, nu e nevoie sa o modificati
function verifica<T>(nume: string, primit: T, asteptat: T): void {
  const a = JSON.stringify(primit);
  const b = JSON.stringify(asteptat);
  console.log(a === b ? `OK      ${nume}` : `GRESIT  ${nume}: am primit ${a}, asteptam ${b}`);
}

export {}; // altfel numele de aici se pot bate cu cele din alte fisiere

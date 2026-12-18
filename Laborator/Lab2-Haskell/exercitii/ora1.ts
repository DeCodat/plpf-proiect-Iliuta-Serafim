// Ora 1 - generice; Eq, Ord, Show, deriving
//
// Copiati tot in https://www.typescriptlang.org/play si dati Run (output-ul e la Logs)
// Cu Node 22.18 sau mai nou merge si:  node ora1.ts
// unde e TODO aveti de completat

// Prima parte: functii care merg pe orice tip (generice)
// A doua parte: ce stie sa faca un tip (Eq, Ord, Show) si cum le primim cu deriving

// ===== de la orele trecute =====

type Categorie = "Scule" | "Electrice" | "Gradina";

type Produs = {
  readonly nume: string;
  readonly pret: number;
  readonly stoc: number;
  readonly categorie: Categorie;
};

const ciocan: Produs      = { nume: "Ciocan",      pret: 45.5, stoc: 12, categorie: "Scule" };
const bormasina: Produs   = { nume: "Bormasina",   pret: 389,  stoc: 3,  categorie: "Electrice" };
const furtun: Produs      = { nume: "Furtun",      pret: 79,   stoc: 0,  categorie: "Gradina" };
const surubelnita: Produs = { nume: "Surubelnita", pret: 19.9, stoc: 40, categorie: "Scule" };

const produse: Produs[] = [ciocan, bormasina, furtun, surubelnita];

// ===== exemple de la tabla =====

// T = orice tip; il alege cel care apeleaza
// ca head din Haskell; pe lista goala da undefined
const primulElement = <T>(xs: T[]): T => xs[0];

// doua tipuri, pot fi diferite
const facePereche = <A, B>(x: A, y: B): [A, B] => [x, y];

// ordinea starilor o tinem intr-o lista, scrisa de mana
type Stare = "Comandat" | "Livrat" | "Anulat";
const ordineStari: Stare[] = ["Comandat", "Livrat", "Anulat"];

type Plata = { tip: "numerar" } | { tip: "card" } | { tip: "rate"; n: number };

// o copie a ciocanului, cu alt stoc
const ciocanDinDepozit: Produs = { ...ciocan, stoc: 0 };

// ===== EXERCITII =====

// 1. Ultimul element dintr-o lista, recursiv (in Haskell: last)
//    lista goala ->  error "ultimulElement: lista goala"
//    hint: cazul [x] e cazul de baza
const ultimulElement = <T>(xs: T[]): T => xs[0]; // TODO: recursiv, cu [x, ...rest]

// 2. O lista cu acelasi element de n ori, recursiv (in Haskell: replicate)
//    repetaDeNOri 3 'x'  ->  "xxx"
const repetaDeNOri = <T>(n: number, x: T): T[] => []; // TODO

// 3. Numele produselor, de la cel mai ieftin la cel mai scump
//    hint: sortOn pret, apoi map nume
const numeDupaPret = (ps: Produs[]): string[] => []; // TODO: copie, sort, map

// 4. Show scris de noi pentru Plata:
//    Numerar -> "numerar",  Card -> "card",  Rate 3 -> "3 rate"
const textPlata = (p: Plata): string => ""; // TODO: switch pe p.tip

// Bonus: == din deriving compara toate campurile, deci
//    ciocan == ciocanDinDepozit  e False. Scrieti o comparatie fara stoc
const acelasiProdus = (p: Produs, q: Produs): boolean => p === q; // TODO: fara stoc

// ===== teste =====

verifica("primulElement([10, 20, 30])", primulElement([10, 20, 30]), 10);
verifica("ultimulElement([10, 20, 30])", ultimulElement([10, 20, 30]), 30);
verifica("ultimulElement([...\"Ciocan\"])", ultimulElement([..."Ciocan"]), "n");
verifica("repetaDeNOri(3, \"x\")", repetaDeNOri(3, "x"), ["x", "x", "x"]);
verifica("repetaDeNOri(2, true)", repetaDeNOri(2, true), [true, true]);
verifica("numeDupaPret(produse)", numeDupaPret(produse), ["Surubelnita", "Ciocan", "Furtun", "Bormasina"]);
verifica("textPlata(numerar)", textPlata({ tip: "numerar" }), "numerar");
verifica("textPlata(card)", textPlata({ tip: "card" }), "card");
verifica("textPlata(rate 3)", textPlata({ tip: "rate", n: 3 }), "3 rate");
verifica("ciocan === ciocanDinDepozit", ciocan === ciocanDinDepozit, false);
verifica("bonus: acelasiProdus(ciocan, ciocanDinDepozit)", acelasiProdus(ciocan, ciocanDinDepozit), true);
verifica("bonus: acelasiProdus(ciocan, furtun)", acelasiProdus(ciocan, furtun), false);

// doar pentru teste, nu e nevoie sa o modificati
function verifica<T>(nume: string, primit: T, asteptat: T): void {
  const a = JSON.stringify(primit);
  const b = JSON.stringify(asteptat);
  console.log(a === b ? `OK      ${nume}` : `GRESIT  ${nume}: am primit ${a}, asteptam ${b}`);
}

export {}; // altfel numele de aici se pot bate cu cele din alte fisiere

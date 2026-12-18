// Ora 3 (Prolog) - liste: [H|T], findall, taietura (!), quicksort
//
// Copiati tot in https://www.typescriptlang.org/play si dati Run (output-ul e la Logs)
// Cu Node 22.18 sau mai nou merge si:  node ora3.ts
// unde e TODO aveti de completat

// O lista e goala [] sau are un prim element H si restul T: [H|T]
// Ca la Haskell: cazul [] si cazul [H|T]. Calculam cosul clientului

// ===== datele magazinului =====

type Categorie = "scule" | "electrice" | "gradina";

type Produs = {
  readonly nume: string;
  readonly categorie: Categorie;
  readonly pret: number;
  readonly stoc: number;
};

const produse: Produs[] = [
  { nume: "ciocan",      categorie: "scule",     pret: 45.5, stoc: 12 },
  { nume: "bormasina",   categorie: "electrice", pret: 389,  stoc: 3 },
  { nume: "furtun",      categorie: "gradina",   pret: 79,   stoc: 0 },
  { nume: "surubelnita", categorie: "scule",     pret: 19.9, stoc: 40 },
];

// ===== exemple de la tabla =====

// [h, ...t] e echivalentul lui [H|T]
const lungime = ([h, ...t]: unknown[]): number => (h === undefined ? 0 : 1 + lungime(t));

const toateProdusele = (): string[] => produse.map((p) => p.nume);

// taietura (!) = return: ne oprim la primul raspuns gasit
const primulScump = (): string | undefined => produse.find((p) => p.pret > 50)?.nume;

// quicksort: pivotul h, restul impartit in mai mici si mai mari
const quicksort = ([h, ...t]: number[]): number[] =>
  h === undefined
    ? []
    : [...quicksort(t.filter((x) => x <= h)), h, ...quicksort(t.filter((x) => x > h))];

// ===== EXERCITII =====

// 1. Suma unei liste de numere, recursiv (ca lungime)
const suma = (xs: number[]): number => -1; // TODO: recursiv, cu [h, ...t]

// 2. Pentru o lista de nume de produse, lista preturilor lor
const preturi = (nume: string[]): number[] => []; // TODO

// 3. Totalul cosului: preturile, apoi suma lor
const totalCos = (cos: string[]): number => -1; // TODO

// 4. Lista numelor sculelor, cu findall
const numeScule = (): string[] => []; // TODO

// 5. Starea unui produs: epuizat daca stocul e 0, altfel in_stoc
const stare = (nume: string): string | undefined => undefined; // TODO: find, apoi if cu return

// 6. Toate preturile, de la mic la mare: map, apoi quicksort
const preturiSortate = (): number[] => []; // TODO

// Bonus: livrare gratuita daca totalul cosului e de cel putin 200 de lei
const livrareGratuita = (cos: string[]): boolean => false; // TODO

// ===== teste =====

verifica("lungime([a, b, c])", lungime(["a", "b", "c"]), 3);
verifica("suma([45.5, 19.9])", suma([45.5, 19.9]), 65.4);
verifica("suma([])", suma([]), 0);
verifica("preturi([ciocan, surubelnita])", preturi(["ciocan", "surubelnita"]), [45.5, 19.9]);
verifica("totalCos([ciocan, surubelnita])", totalCos(["ciocan", "surubelnita"]), 65.4);
verifica("numeScule", numeScule(), ["ciocan", "surubelnita"]);
verifica("primulScump", primulScump(), "bormasina");
verifica("quicksort([3, 1, 2])", quicksort([3, 1, 2]), [1, 2, 3]);
verifica("stare(furtun)", stare("furtun"), "epuizat");
verifica("stare(ciocan)", stare("ciocan"), "in_stoc");
verifica("preturiSortate", preturiSortate(), [19.9, 45.5, 79, 389]);
verifica("bonus: livrareGratuita([bormasina])", livrareGratuita(["bormasina"]), true);
verifica("bonus: livrareGratuita([ciocan])", livrareGratuita(["ciocan"]), false);

// doar pentru teste, nu e nevoie sa o modificati
function verifica<T>(nume: string, primit: T, asteptat: T): void {
  const a = JSON.stringify(primit);
  const b = JSON.stringify(asteptat);
  console.log(a === b ? `OK      ${nume}` : `GRESIT  ${nume}: am primit ${a}, asteptam ${b}`);
}

export {}; // altfel numele de aici se pot bate cu cele din alte fisiere

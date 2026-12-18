// Ora 3 - liste infinite; un program care ruleaza (main si do)
//
// Copiati tot in https://www.typescriptlang.org/play si dati Run (output-ul e la Logs)
// Cu Node 22.18 sau mai nou merge si:  node ora3.ts
// unde e TODO aveti de completat

// Haskell e lenes: o lista fara sfarsit e ok, cat timp cerem doar o parte
// La final scriem un program: main afiseaza raportul de stoc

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

// de la intalnirea 1, ora 1
const reducere = (procent: number) => (pret: number): number => pret - pret * procent / 100;

// unelte pentru liste infinite (le folositi in exercitii)
function* numere(): Generator<number> { let n = 1; while (true) yield n++; }
function* itereaza<T>(f: (x: T) => T, x: T): Generator<T> { while (true) { yield x; x = f(x); } }
function* filtreaza<T>(ok: (x: T) => boolean, g: Iterable<T>): Generator<T> { for (const x of g) if (ok(x)) yield x; }
function ia<T>(n: number, g: Iterable<T>): T[] {
  const r: T[] = [];
  if (n <= 0) return r;
  for (const x of g) { r.push(x); if (r.length >= n) break; }
  return r;
}
function catTimp<T>(ok: (x: T) => boolean, g: Iterable<T>): T[] {
  const r: T[] = [];
  for (const x of g) { if (!ok(x)) break; r.push(x); }
  return r;
}

const primele5Numere: number[] = ia(5, numere());
const dublariDin100: number[] = ia(4, itereaza((x) => x * 2, 100));

// de la intalnirea 1, ora 4
const inStoc = (p: Produs): boolean => p.stoc > 0;
const valoare = (p: Produs): number => p.pret * p.stoc;
const valoareStoc = (ps: Produs[]): number =>
  ps.filter(inStoc).map(valoare).reduce((acc, x) => acc + x, 0);

// ===== EXERCITII =====

// 1. Primele 5 numere pare, dintr-o lista infinita
//    hint: lista construita din [1 ..], cu even, apoi take
const primelePare: number[] = []; // TODO: ia, filtreaza, numere

// 2. Coduri de produs P1, P2, P3, ... (lista infinita), lipite de nume
//    zip se opreste la lista mai scurta: 4 produse -> 4 perechi
const coduriProduse: [string, string][] = []; // TODO

// 3. O linie de raport: "Ciocan: 45.5 lei, 12 buc"   hint: show, ++
const linieProdus = (p: Produs): string => ""; // TODO: template string

// 4. Raportul, cu liniile numerotate: "1. Ciocan: 45.5 lei, 12 buc"
//    hint: zip [1 ..] (de la ora 4)
const raport = (ps: Produs[]): string[] => []; // TODO

// 5. Linia de total: "Total stoc: 2509.0 lei"  (cu valoareStoc)
const linieTotal: string = ""; // TODO

// 6. main: titlul, liniile din raport, apoi totalul
//    hint: putStr (unlines ...) afiseaza o lista de linii
//    Rulati:  runghc ora3.hs
const main = (): void => {
  console.log("Raport stoc");
  // TODO: liniile din raport, apoi totalul
};

// Bonus: alertele pentru produsele epuizate: "Atentie: Furtun epuizat"
//    Adaugati-le in main, dupa linieTotal
const alerte = (ps: Produs[]): string[] => []; // TODO

// ===== teste =====

verifica("primele5Numere", primele5Numere, [1, 2, 3, 4, 5]);
verifica("dublariDin100", dublariDin100, [100, 200, 400, 800]);
verifica("primelePare", primelePare, [2, 4, 6, 8, 10]);
verifica("coduriProduse", coduriProduse, [["P1", "Ciocan"], ["P2", "Bormasina"], ["P3", "Furtun"], ["P4", "Surubelnita"]]);
verifica("valoareStoc(produse)", valoareStoc(produse), 2509);
verifica("linieProdus(ciocan)", linieProdus(ciocan), "Ciocan: 45.5 lei, 12 buc");
verifica("linieProdus(bormasina)", linieProdus(bormasina), "Bormasina: 389 lei, 3 buc");
verifica("raport (primele 2)", raport(produse).slice(0, 2),
  ["1. Ciocan: 45.5 lei, 12 buc", "2. Bormasina: 389 lei, 3 buc"]);
verifica("linieTotal", linieTotal, "Total stoc: 2509 lei");
verifica("bonus: alerte(produse)", alerte(produse), ["Atentie: Furtun epuizat"]);

// programul propriu-zis
main();

// doar pentru teste, nu e nevoie sa o modificati
function verifica<T>(nume: string, primit: T, asteptat: T): void {
  const a = JSON.stringify(primit);
  const b = JSON.stringify(asteptat);
  console.log(a === b ? `OK      ${nume}` : `GRESIT  ${nume}: am primit ${a}, asteptam ${b}`);
}

export {}; // altfel numele de aici se pot bate cu cele din alte fisiere

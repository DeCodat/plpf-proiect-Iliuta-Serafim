// Ora 1 (Prolog) - fapte, reguli, interogari
//
// Copiati tot in https://www.typescriptlang.org/play si dati Run (output-ul e la Logs)
// Cu Node 22.18 sau mai nou merge si:  node ora1.ts
// unde e TODO aveti de completat

// Acelasi magazin ca la Haskell, dar scris ca fapte: ce e adevarat despre produse
// O regula spune cand e adevarat altceva. Prolog cauta singur toate raspunsurile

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

// in TS: filter, apoi map
const inStoc = (): string[] => produse.filter((p) => p.stoc > 0).map((p) => p.nume);

const sculeIeftine = (): string[] =>
  produse.filter((p) => p.categorie === "scule" && p.pret < 30).map((p) => p.nume);

// ===== EXERCITII =====

// 1. P e din categoria C
const dinCategoria = (c: Categorie): string[] => []; // TODO

// 2. P e scump: pretul e peste 50 de lei
const scumpe = (): string[] => []; // TODO

// 3. P e epuizat: stocul e 0
const epuizate = (): string[] => []; // TODO

// 4. P si Q sunt din aceeasi categorie, dar sunt produse diferite
//    hint: aceeasi variabila C de doua ori, apoi P \= Q
const aceeasiCategorie = (): [string, string][] => []; // TODO: perechi [p, q]

// Bonus: valoarea stocului unui produs: V is Pret * Stoc
const valoare = (nume: string): number => -1; // TODO

// ===== teste =====

verifica("inStoc", inStoc(), ["ciocan", "bormasina", "surubelnita"]);
verifica("dinCategoria(scule)", dinCategoria("scule"), ["ciocan", "surubelnita"]);
verifica("scumpe", scumpe(), ["bormasina", "furtun"]);
verifica("epuizate", epuizate(), ["furtun"]);
verifica("aceeasiCategorie", aceeasiCategorie(), [["ciocan", "surubelnita"], ["surubelnita", "ciocan"]]);
verifica("bonus: valoare(ciocan)", valoare("ciocan"), 546);
verifica("bonus: valoare(bormasina)", valoare("bormasina"), 1167);

// doar pentru teste, nu e nevoie sa o modificati
function verifica<T>(nume: string, primit: T, asteptat: T): void {
  const a = JSON.stringify(primit);
  const b = JSON.stringify(asteptat);
  console.log(a === b ? `OK      ${nume}` : `GRESIT  ${nume}: am primit ${a}, asteptam ${b}`);
}

export {}; // altfel numele de aici se pot bate cu cele din alte fisiere

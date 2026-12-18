// Ora 2 - liste construite; paginare cu take, drop, zip
//
// Copiati tot in https://www.typescriptlang.org/play si dati Run (output-ul e la Logs)
// Cu Node 22.18 sau mai nou merge si:  node ora2.ts
// unde e TODO aveti de completat

// [ ce dam | de unde luam, conditii ] - ca map si filter intr-o singura expresie
// Apoi impartim produsele pe pagini si le numerotam, ca un magazin online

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

// in TS: filter, apoi map
const preturiMici: number[] = produse.filter((p) => p.pret < 50).map((p) => p.pret);

// pentru exercitiul 4
const culori: string[] = ["verde", "negru"];
const lungimi: number[] = [10, 20];

// slice(0, n): primele n;  slice(n): fara primele n
const primaPagina: string[] = produse.slice(0, 2).map((p) => p.nume);

// in TS, map ne da si indexul
const numeCuIndex: [number, string][] = produse.map((p, i): [number, string] => [i + 1, p.nume]);

// ===== EXERCITII =====

// 1. Numele sculelor care au stoc: doua conditii, despartite prin virgula
const sculeInStoc: string[] = []; // TODO

// 2. Toate variantele de furtun: fiecare culoare cu fiecare lungime
//    "verde 10m", "verde 20m", ...   hint: doua <- si show
const variante: string[] = []; // TODO: flatMap

// 3. Pagina k, cu n elemente pe pagina (k incepe de la 1)
//    hint: sarim peste (k - 1) * n, apoi luam n
const pagina = <T>(k: number, n: number, xs: T[]): T[] => xs; // TODO: slice

// 4. Numeroteaza o lista de nume: "1. Ciocan", "2. Furtun", ...
//    hint: zip [1 ..] si o lista construita
const numerotate = (xs: string[]): string[] => []; // TODO

// Bonus: primele n cele mai scumpe produse (doar numele)
//    hint: sortOn pret, reverse, take
const celeMaiScumpe = (n: number, ps: Produs[]): string[] => []; // TODO

// ===== teste =====

verifica("preturiMici", preturiMici, [45.5, 19.9]);
verifica("sculeInStoc", sculeInStoc, ["Ciocan", "Surubelnita"]);
verifica("variante", variante, ["verde 10m", "verde 20m", "negru 10m", "negru 20m"]);
verifica("primaPagina", primaPagina, ["Ciocan", "Bormasina"]);
verifica("pagina(1, 2)", pagina(1, 2, produse).map((p) => p.nume), ["Ciocan", "Bormasina"]);
verifica("pagina(2, 2)", pagina(2, 2, produse).map((p) => p.nume), ["Furtun", "Surubelnita"]);
verifica("pagina(3, 2)", pagina(3, 2, produse).map((p) => p.nume), []);
verifica("numerotate", numerotate(["Ciocan", "Furtun"]), ["1. Ciocan", "2. Furtun"]);
verifica("bonus: celeMaiScumpe(2, produse)", celeMaiScumpe(2, produse), ["Bormasina", "Furtun"]);

// doar pentru teste, nu e nevoie sa o modificati
function verifica<T>(nume: string, primit: T, asteptat: T): void {
  const a = JSON.stringify(primit);
  const b = JSON.stringify(asteptat);
  console.log(a === b ? `OK      ${nume}` : `GRESIT  ${nume}: am primit ${a}, asteptam ${b}`);
}

export {}; // altfel numele de aici se pot bate cu cele din alte fisiere

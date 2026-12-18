// Ora 2 (Prolog) - recursivitate si backtracking
//
// Copiati tot in https://www.typescriptlang.org/play si dati Run (output-ul e la Logs)
// Cu Node 22.18 sau mai nou merge si:  node ora2.ts
// unde e TODO aveti de completat

// Categoriile magazinului formeaza un arbore, iar rolurile din aplicatie se mostenesc
// O regula care se apeleaza pe ea insasi merge din aproape in aproape pana la capat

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

const subcategorie: Record<string, string> = { scule: "unelte", electrice: "unelte", gradina: "casa", unelte: "magazin", casa: "magazin" };
const mosteneste: Record<string, string> = { admin: "editor", editor: "viewer" };
const permisiune: Record<string, string[]> = { viewer: ["citeste"], editor: ["scrie"], admin: ["sterge"] };

// ===== exemple de la tabla =====

// acelasi lucru in TS: urcam pana nu mai avem parinte
const inclus = (c: string): string[] => {
  const p: string | undefined = subcategorie[c];
  return p === undefined ? [] : [p, ...inclus(p)];
};

// ===== EXERCITII =====

// 1. Rolul R il contine pe R2, direct sau indirect (ca inclus)
const areRol = (r: string): string[] => []; // TODO

// 2. R poate face actiunea A: o are el sau o are un rol pe care il contine
const poate = (r: string): string[] => []; // TODO: permisiunile lui r, apoi ale rolurilor din areRol(r)

// 3. Produsul P se afla in categoria Sus, oricat de sus ar fi ea
//    hint: categoria lui P este Sus  SAU  e inclusa in Sus  (;)
const produseIn = (sus: string): string[] => []; // TODO

// 4. Factorialul: factorial(0, 1), apoi N! = N * (N - 1)!
const factorial = (n: number): number => -1; // TODO

// Bonus: la ce adancime e o categorie (magazin are adancimea 0)
const adancime = (c: string): number => -1; // TODO

// ===== teste =====

verifica("inclus(scule)", inclus("scule"), ["unelte", "magazin"]);
verifica("areRol(admin)", areRol("admin"), ["editor", "viewer"]);
verifica("poate(admin)", poate("admin"), ["sterge", "scrie", "citeste"]);
verifica("poate(viewer)", poate("viewer"), ["citeste"]);
verifica("produseIn(unelte)", produseIn("unelte"), ["ciocan", "bormasina", "surubelnita"]);
verifica("produseIn(casa)", produseIn("casa"), ["furtun"]);
verifica("factorial(5)", factorial(5), 120);
verifica("bonus: adancime(scule)", adancime("scule"), 2);
verifica("bonus: adancime(magazin)", adancime("magazin"), 0);

// doar pentru teste, nu e nevoie sa o modificati
function verifica<T>(nume: string, primit: T, asteptat: T): void {
  const a = JSON.stringify(primit);
  const b = JSON.stringify(asteptat);
  console.log(a === b ? `OK      ${nume}` : `GRESIT  ${nume}: am primit ${a}, asteptam ${b}`);
}

export {}; // altfel numele de aici se pot bate cu cele din alte fisiere

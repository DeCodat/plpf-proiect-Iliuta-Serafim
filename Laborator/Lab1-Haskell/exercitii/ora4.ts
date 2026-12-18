// Ora 4 - recursivitate, map, filter, reduce
//
// Copiati tot in https://www.typescriptlang.org/play si dati Run

// Acum avem tot raftul magazinului: o lista de produse. Calculam pe toata
// lista deodata, fara bucle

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

// de la ora 1
const pretCuTVA = (cota: number) => (pret: number): number => pret + pret * cota / 100;

// ===== exemple de la tabla =====

// recursiv: intai lista goala, apoi primul element (x) + suma restului
const suma = ([x, ...rest]: number[]): number =>
  x === undefined ? 0 : x + suma(rest);

const inStoc = (p: Produs): boolean => p.stoc > 0;

// cat valoreaza stocul unui produs
const valoare = (p: Produs): number => p.pret * p.stoc;

// se citeste de la stanga la dreapta: filter, apoi map, apoi reduce
const valoareStoc = (ps: Produs[]): number =>
  ps.filter(inStoc).map(valoare).reduce((acc, x) => acc + x, 0);

// ===== EXERCITII =====

// 1. Pretul maxim dintr-o lista, recursiv (ca suma), cu  [x, ...rest]
//    lista goala ->  throw new Error("maxim: lista goala")
const maxim = ([x, ...rest]: number[]): number => {
  if (x === undefined) throw new Error("maxim: lista goala");
  if (rest.length === 0) return x;
  return Math.max(x, maxim(rest));
};

// 2. Numele sculelor (filter, apoi map)
const numeScule: string[] = produse
  .filter((p) => p.categorie === "Scule")
  .map((p) => p.nume);

// 3. Cel mai mare pret din magazin (map, apoi Math.max)
const celMaiScump: number = Math.max(...produse.map((p) => p.pret));

// 4. Cate produse sunt epuizate (filter, apoi .length)
const nrEpuizate: number = produse.filter((p) => !inStoc(p)).length;

// 5. Preturile cu TVA 21%: map cu pretCuTVA(21) (aplicare partiala, ca la ora 1)
const preturiCuTVA = (preturi: number[]): number[] => preturi.map(pretCuTVA(21));

// 6. Totalul unui cos (o lista de produse): suma preturilor
//    La ora 6 il folosim la factura
const totalCos = (cosul: readonly Produs[]): number =>
  suma(cosul.map((p) => p.pret));

// Bonus: scrieti voi map si filter, recursiv (ca suma)
const myMap = <A, B>(f: (x: A) => B, [x, ...rest]: A[]): B[] =>
  x === undefined ? [] : [f(x), ...myMap(f, rest)];

const myFilter = <A>(ok: (x: A) => boolean, [x, ...rest]: A[]): A[] => {
  if (x === undefined) return [];
  const filtrat = myFilter(ok, rest);
  return ok(x) ? [x, ...filtrat] : filtrat;
};

// ===== teste =====

verifica("valoareStoc(produse)", valoareStoc(produse), 2509);
verifica("maxim([45.5, 389, 79])", maxim([45.5, 389, 79]), 389);
verifica("maxim([19.9])", maxim([19.9]), 19.9);
verifica("numeScule", numeScule, ["Ciocan", "Surubelnita"]);
verifica("celMaiScump", celMaiScump, 389);
verifica("nrEpuizate", nrEpuizate, 1);
verifica("preturiCuTVA([100, 200])", preturiCuTVA([100, 200]), [121, 242]);
verifica("totalCos([ciocan, surubelnita])", totalCos([ciocan, surubelnita]), 65.4);
verifica("bonus: myMap", myMap((x: number) => x * 2, [1, 2, 3]), [2, 4, 6]);
verifica("bonus: myFilter", myFilter((x: number) => x % 2 === 0, [1, 2, 3, 4, 5, 6]), [2, 4, 6]);

// doar pentru teste, nu e nevoie sa o modificati
function verifica<T>(nume: string, primit: T, asteptat: T): void {
  const a = JSON.stringify(primit);
  const b = JSON.stringify(asteptat);
  console.log(a === b ? `OK      ${nume}` : `GRESIT  ${nume}: am primit ${a}, asteptam ${b}`);
}

// export {}; // decomenteaza daca rulezi local cu Node / in proiect multi-file
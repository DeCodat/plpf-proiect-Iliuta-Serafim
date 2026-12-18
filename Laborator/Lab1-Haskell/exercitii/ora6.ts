// Ora 6 - recapitulare: factura si raportul de stoc (TypeScript, ~30 min)
//
// Copiati tot in https://www.typescriptlang.org/play si dati Run
// unde e -1 sau [] aveti de completat

// Acelasi raport si aceeasi factura ca in ora6.hs, de data asta in TypeScript
// Tot ce e mai jos, pana la EXERCITII, ati scris deja la orele 1-5

// ===== de la orele trecute =====

// ora 3: tipurile magazinului
type Categorie = "Scule" | "Electrice" | "Gradina";

type Produs = {
  readonly nume: string;
  readonly pret: number;
  readonly stoc: number;
  readonly categorie: Categorie;
};

type Livrare =
  | { tip: "ridicare" }
  | { tip: "curier"; kg: number }
  | { tip: "marfa"; paleti: number };

type Plata =
  | { tip: "numerar" }
  | { tip: "card" }
  | { tip: "rate"; luni: number };

type Comanda = {
  readonly client: string;
  readonly articole: readonly Produs[];
  readonly livrare: Livrare;
  readonly plata: Plata;
};

const ciocan: Produs      = { nume: "Ciocan",      pret: 45.5, stoc: 12, categorie: "Scule" };
const bormasina: Produs   = { nume: "Bormasina",   pret: 389,  stoc: 3,  categorie: "Electrice" };
const furtun: Produs      = { nume: "Furtun",      pret: 79,   stoc: 0,  categorie: "Gradina" };
const surubelnita: Produs = { nume: "Surubelnita", pret: 19.9, stoc: 40, categorie: "Scule" };

const produse: Produs[] = [ciocan, bormasina, furtun, surubelnita];

const comandaAna: Comanda = {
  client: "Ana",
  articole: [ciocan, surubelnita],
  livrare: { tip: "curier", kg: 3 },
  plata: { tip: "card" },
};
const comandaIon: Comanda = {
  client: "Ion",
  articole: [bormasina],
  livrare: { tip: "marfa", paleti: 1 },
  plata: { tip: "rate", luni: 6 },
};

// ora 1
const pretCuTVA = (cota: number) => (pret: number): number => pret + pret * cota / 100;
const reducere = (procent: number) => (pret: number): number => pret - pret * procent / 100;

// ora 3
function costLivrare(l: Livrare): number {
  switch (l.tip) {
    case "ridicare":
      return 0;
    case "curier":
      return l.kg <= 5 ? 20 : 20 + 3 * (l.kg - 5);
    case "marfa":
      return 150 * l.paleti;
  }
}

function costPlata(p: Plata, total: number): number {
  switch (p.tip) {
    case "numerar":
      return 0;
    case "card":
      return total / 100;
    case "rate":
      return p.luni <= 3 ? 0 : (total / 100) * p.luni;
  }
}

// ora 4
const inStoc = (p: Produs): boolean => p.stoc > 0;
const valoare = (p: Produs): number => p.pret * p.stoc;
const valoareStoc = (ps: Produs[]): number =>
  ps.filter(inStoc).map(valoare).reduce((acc, x) => acc + x, 0);
const totalCos = (cosul: readonly Produs[]): number => cosul.reduce((acc, p) => acc + p.pret, 0);

// nou: banii se rotunjesc la 2 zecimale (la bani)
const rotunjit = (x: number): number => Math.round(x * 100) / 100;

// ===== EXERCITII =====

// Raportul de stoc

// 1. Ce produse s-au terminat (stoc 0)? Doar numele
const epuizate = (ps: Produs[]): string[] => []; // TODO

// 2. Valoarea stocului pe categorii
//    hint: Object.fromEntries(categorii.map((c) => [c, ...]))
const categorii: Categorie[] = ["Scule", "Electrice", "Gradina"];
const valoarePeCategorie = (ps: Produs[]): Record<Categorie, number> =>
  ({ Scule: 0, Electrice: 0, Gradina: 0 }); // TODO

// Factura

// 3. Totalul facturii pentru o comanda:
//      - suma preturilor din cos (totalCos), plus TVA 21% (pretCuTVA)
//      - livrarea e gratuita daca suma cu TVA e de cel putin 200 lei
//        (ca la transport, ora 1); altfel se plateste costLivrare
//      - plus costPlata, calculat pe suma cu TVA
//    La final rotunjim la bani, cu rotunjit
const totalFactura = (c: Comanda): number => -1; // TODO

// 4 (bonus). O lista NOUA de produse, cu 10% reducere la Gradina
//    (reducere de la ora 1, copia cu ... de la ora 3). produse nu se modifica
const cuReducere = (ps: Produs[]): Produs[] => ps; // TODO

// ===== teste =====

verifica("valoareStoc(produse)", valoareStoc(produse), 2509);
verifica("epuizate(produse)", epuizate(produse), ["Furtun"]);
verifica("valoarePeCategorie(produse)", valoarePeCategorie(produse), { Scule: 1342, Electrice: 1167, Gradina: 0 });
verifica("totalFactura(comandaAna)", totalFactura(comandaAna), 99.93);
verifica("totalFactura(comandaIon)", totalFactura(comandaIon), 498.93);
verifica("bonus: preturi cu reducere", cuReducere(produse).map((p) => p.pret), [45.5, 389, 71.1, 19.9]);
verifica("bonus: produse neschimbate", produse.map((p) => p.pret), [45.5, 389, 79, 19.9]);

// doar pentru teste, nu e nevoie sa o modificati
function verifica<T>(nume: string, primit: T, asteptat: T): void {
  const a = JSON.stringify(primit);
  const b = JSON.stringify(asteptat);
  console.log(a === b ? `OK      ${nume}` : `GRESIT  ${nume}: am primit ${a}, asteptam ${b}`);
}

export {}; // altfel numele de aici se pot bate cu cele din alte fisiere

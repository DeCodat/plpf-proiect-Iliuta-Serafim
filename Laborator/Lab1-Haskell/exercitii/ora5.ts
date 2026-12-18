// Ora 5 - valori lipsa si erori
//
// Copiati tot in https://www.typescriptlang.org/play si dati Run
// de completat: tot ce e marcat cu TODO

// Clientul cere un produs dupa nume. Poate nu-l avem, poate nu e destul pe
// stoc, poate a gresit cantitatea. Scriem asta in tip, nu o ascundem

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

// Produs | undefined e cam ce e Maybe Produs in Haskell
const cautaProdus = (n: string, ps: Produs[]): Produs | undefined =>
  ps.find((p) => p.nume === n);

const descriere = (n: string): string => {
  const p = cautaProdus(n, produse);
  return p === undefined ? `Nu exista: ${n}` : `${p.nume} costa ${p.pret} lei`;
};

// Result - echivalentul lui Either: ok true (Right) sau ok false (Left)
type Result<T, E> = { ok: true; value: T } | { ok: false; error: E };

type Eroare =
  | { tip: "inexistent"; nume: string }
  | { tip: "stoc"; nume: string; disponibil: number }
  | { tip: "cantitate"; cant: number };

// cat costa n bucati dintr-un produs, daca se poate
function pretLinie(n: string, cant: number, ps: Produs[]): Result<number, Eroare> {
  if (cant <= 0) return { ok: false, error: { tip: "cantitate", cant } };
  const p = cautaProdus(n, ps);
  if (p === undefined) return { ok: false, error: { tip: "inexistent", nume: n } };
  if (p.stoc < cant) return { ok: false, error: { tip: "stoc", nume: n, disponibil: p.stoc } };
  return { ok: true, value: p.pret * cant };
}

// ===== EXERCITII =====

// 1. Primul element din lista, daca are
const primul = <A>(xs: A[]): A | undefined => xs[0];

// 2. Pret pe bucata = total / cantitate
//    cantitate <= 0 -> eroarea "cantitate invalida"
const pretUnitar = (total: number, cant: number): Result<number, string> =>
  cant <= 0 ? { ok: false, error: "cantitate invalida" } : { ok: true, value: total / cant };

// 3. Uitati-va la ce afiseaza pretLinie pe cele 4 cazuri (in teste, jos)

// 4. Mesaj pentru client, pe fiecare tip de eroare (switch pe e.tip, ca la ora 3)
const mesaj = (e: Eroare): string => {
  switch (e.tip) {
    case "inexistent":
      return `Produsul "${e.nume}" nu exista.`;
    case "stoc":
      return `Stoc insuficient pentru "${e.nume}" (disponibil: ${e.disponibil}).`;
    case "cantitate":
      return `Cantitate invalida: ${e.cant}.`;
    default: {
      const _exhaustiv: never = e;
      return _exhaustiv;
    }
  }
};

// Bonus: doar sumele care au mers (flatMap)
const reusite = (rez: Result<number, Eroare>[]): number[] =>
  rez.flatMap((r) => (r.ok ? [r.value] : []));

// ===== teste =====

const rezultate = [
  pretLinie("Ciocan", 2, produse),
  pretLinie("Furtun", 1, produse),
  pretLinie("Drujba", 1, produse),
  pretLinie("Ciocan", 0, produse),
];

verifica('descriere("Drujba")', descriere("Drujba"), "Nu exista: Drujba");
verifica("primul([])", primul([]), undefined);
verifica('primul(["Ciocan", "Furtun"])', primul(["Ciocan", "Furtun"]), "Ciocan");
verifica("pretUnitar(100, 4)", pretUnitar(100, 4), { ok: true, value: 25 });
verifica("pretUnitar(100, 0)", pretUnitar(100, 0), { ok: false, error: "cantitate invalida" });
verifica("bonus: reusite", reusite(rezultate), [91]);

// aici nu exista text corect, important e sa sune bine pentru client
for (const r of rezultate) console.log(r.ok ? `Total: ${r.value} lei` : mesaj(r.error));

// doar pentru teste, nu e nevoie sa o modificati
function verifica<T>(nume: string, primit: T, asteptat: T): void {
  const a = JSON.stringify(primit);
  const b = JSON.stringify(asteptat);
  console.log(a === b ? `OK      ${nume}` : `GRESIT  ${nume}: am primit ${a}, asteptam ${b}`);
}

// export {}; // decomenteaza daca rulezi local cu Node / in proiect multi-file
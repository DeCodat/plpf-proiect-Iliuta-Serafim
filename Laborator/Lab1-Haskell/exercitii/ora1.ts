// Ora 1 - functii pure, calcul lambda
//
// Copiati tot in https://www.typescriptlang.org/play si dati Run (output-ul e la Logs)
// Cu Node 22.18 sau mai nou merge si:  node ora1.ts
// unde e -1 aveti de completat

// Tot laboratorul lucram pe acelasi exemplu: cosul unui client la un magazin
// de bricolaj. Azi incepem cu calculele de baza: TVA, reducere, transport
// Le refolosim la fiecare ora, pana la factura de la ora 6

// ===== exemple de la tabla =====

// pretul cu TVA; cota e in procente. Primeste cate un argument: pretCuTVA(21)(100)
const pretCuTVA = (cota: number) => (pret: number): number => pret + pret * cota / 100;

// pretul dupa o reducere de cateva procente
const reducere = (procent: number) => (pret: number): number => pret - pret * procent / 100;

// ===== EXERCITII =====

// 1. Transport: 20 lei daca totalul e sub 200 lei, altfel e gratuit
//    cu operatorul ternar  conditie ? a : b
const transport = (total: number): number => (total < 200 ? 20 : 0);

// 2. Cat plateste clientul: totalul + transportul
const totalDePlata = (total: number): number => total + transport(total);

// 3. Pretul final al unui produs: intai 10% reducere, apoi TVA 21%
//    Folositi pretCuTVA si reducere, nu rescrieti formulele
const pretFinal = (pret: number): number => pretCuTVA(21)(reducere(10)(pret));

// Bonus: scrieti  const tva21 = pretCuTVA(21);  si puneti mouse-ul pe tva21
//        Ce tip va arata editorul?

// ===== teste =====

verifica("pretCuTVA(21)(100)", pretCuTVA(21)(100), 121);
verifica("reducere(20)(500)", reducere(20)(500), 400);
verifica("transport(150)", transport(150), 20);
verifica("transport(250)", transport(250), 0);
verifica("totalDePlata(150)", totalDePlata(150), 170);
verifica("totalDePlata(250)", totalDePlata(250), 250);
verifica("pretFinal(100)", pretFinal(100), 108.9);

// doar pentru teste, nu e nevoie sa o modificati
function verifica<T>(nume: string, primit: T, asteptat: T): void {
  const a = JSON.stringify(primit);
  const b = JSON.stringify(asteptat);
  console.log(a === b ? `OK      ${nume}` : `GRESIT  ${nume}: am primit ${a}, asteptam ${b}`);
}

export {}; // altfel numele de aici se pot bate cu cele din alte fisiere

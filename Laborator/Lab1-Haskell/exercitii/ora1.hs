-- Ora 1 - functii pure, calcul lambda
--
-- ghci ora1.hs  si apoi  teste
-- dupa ce modificati ceva:  :r  si iar  teste
-- unde e -1 aveti de completat

-- Tot laboratorul lucram pe acelasi exemplu: cosul unui client la un magazin
-- de bricolaj. Azi incepem cu calculele de baza: TVA, reducere, transport
-- Le refolosim la fiecare ora, pana la factura de la ora 6

-- ===== exemple de la tabla =====

-- pretul cu TVA; cota e in procente (21 inseamna 21%)
pretCuTVA :: Double -> Double -> Double
pretCuTVA cota pret = pret + pret * cota / 100

-- pretul dupa o reducere de cateva procente
reducere :: Double -> Double -> Double
reducere procent pret = pret - pret * procent / 100

-- ===== EXERCITII =====

-- 1. Transport: 20 lei daca totalul e sub 200 lei, altfel e gratuit
--    cu if ... then ... else
transport :: Double -> Double
transport total = if total < 200 then 20 else 0

-- 2. Cat plateste clientul: totalul + transportul
totalDePlata :: Double -> Double
totalDePlata total = total + transport total

-- 3. Pretul final al unui produs: intai 10% reducere, apoi TVA 21%
--    Folositi pretCuTVA si reducere, nu rescrieti formulele
pretFinal :: Double -> Double
pretFinal pret = pretCuTVA 21 (reducere 10 pret)

-- Bonus:  :t pretCuTVA 21  in GHCi. Ce tip iese si de ce?

-- ===== teste =====

teste :: IO ()
teste = do
  verifica "pretCuTVA 21 100" (pretCuTVA 21 100) 121
  verifica "reducere 20 500" (reducere 20 500) 400
  verifica "transport 150" (transport 150) 20
  verifica "transport 250" (transport 250) 0
  verifica "totalDePlata 150" (totalDePlata 150) 170
  verifica "totalDePlata 250" (totalDePlata 250) 250
  verifica "pretFinal 100" (pretFinal 100) 108.9

-- doar pentru teste, nu e nevoie sa o modificati
verifica :: (Eq a, Show a) => String -> a -> a -> IO ()
verifica nume primit asteptat
  | primit == asteptat = putStrLn ("OK      " ++ nume)
  | otherwise = putStrLn ("GRESIT  " ++ nume ++ ": am primit " ++ show primit
                          ++ ", asteptam " ++ show asteptat)
main :: IO ()
main = teste
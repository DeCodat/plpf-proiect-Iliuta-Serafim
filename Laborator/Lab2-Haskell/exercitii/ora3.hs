-- Ora 3 - liste infinite; un program care ruleaza (main si do)
--
-- runghc ora3.hs          ruleaza programul (main)
-- ghci ora3.hs  si  teste  verifica functiile
-- unde e TODO aveti de completat

-- Haskell e lenes: o lista fara sfarsit e ok, cat timp cerem doar o parte
-- La final scriem un program: main afiseaza raportul de stoc

-- ===== de la orele trecute =====-- Ora 3 - liste infinite; un program care ruleaza (main si do)
--
-- runghc ora3.hs          ruleaza programul (main)
-- ghci ora3.hs  si  teste  verifica functiile

-- Haskell e lenes: o lista fara sfarsit e ok, cat timp cerem doar o parte
-- La final scriem un program: main afiseaza raportul de stoc

-- ===== de la orele trecute =====

data Categorie = Scule | Electrice | Gradina
  deriving (Show, Eq)

data Produs = Produs
  { nume      :: String,
    pret      :: Double,
    stoc      :: Int,
    categorie :: Categorie
  } deriving Show

ciocan, bormasina, furtun, surubelnita :: Produs
ciocan      = Produs "Ciocan"      45.5 12 Scule
bormasina   = Produs "Bormasina"   389   3 Electrice
furtun      = Produs "Furtun"      79    0 Gradina
surubelnita = Produs "Surubelnita" 19.9 40 Scule

produse :: [Produs]
produse = [ciocan, bormasina, furtun, surubelnita]

-- ===== exemple de la tabla =====

-- de la intalnirea 1, ora 1
reducere :: Double -> Double -> Double
reducere procent pret = pret - pret * procent / 100

-- 1, 2, 3, ... fara sfarsit; take cere doar 5
primele5Numere :: [Int]
primele5Numere = take 5 [1 ..]

-- x, f x, f (f x), ...
dublariDin100 :: [Int]
dublariDin100 = take 4 (iterate (* 2) 100)

-- de la intalnirea 1, ora 4
inStoc :: Produs -> Bool
inStoc p = stoc p > 0

valoare :: Produs -> Double
valoare p = pret p * fromIntegral (stoc p)

valoareStoc :: [Produs] -> Double
valoareStoc = sum . map valoare . filter inStoc

-- do: pasi, unul dupa altul
salut :: IO ()
salut = do
  putStrLn "Raport stoc"
  print (length produse)

-- ===== EXERCITII =====

-- 1. Primele 5 numere pare, dintr-o lista infinita
--    hint: lista construita din [1 ..], cu even, apoi take
primelePare :: [Int]
primelePare = take 5 [x | x <- [1 ..], even x]

-- 2. Coduri de produs P1, P2, P3, ... (lista infinita), lipite de nume
--    zip se opreste la lista mai scurta: 4 produse -> 4 perechi
coduriProduse :: [(String, String)]
coduriProduse = zip ["P" ++ show i | i <- [1 ..]] (map nume produse)

-- 3. O linie de raport: "Ciocan: 45.5 lei, 12 buc"   hint: show, ++
linieProdus :: Produs -> String
linieProdus p = nume p ++ ": " ++ show (pret p) ++ " lei, " ++ show (stoc p) ++ " buc"

-- 4. Raportul, cu liniile numerotate: "1. Ciocan: 45.5 lei, 12 buc"
--    hint: zip [1 ..] (de la ora 4)
raport :: [Produs] -> [String]
raport ps = [show i ++ ". " ++ linieProdus p | (i, p) <- zip [1 ..] ps]

-- 5. Linia de total: "Total stoc: 2509.0 lei"  (cu valoareStoc)
linieTotal :: String
linieTotal = "Total stoc: " ++ show (valoareStoc produse) ++ " lei"

-- Bonus: alertele pentru produsele epuizate: "Atentie: Furtun epuizat"
--    Adaugati-le in main, dupa linieTotal
alerte :: [Produs] -> [String]
alerte ps = ["Atentie: " ++ nume p ++ " epuizat" | p <- ps, not (inStoc p)]

-- 6. main: titlul, liniile din raport, apoi totalul (si bonus: alertele)
--    hint: putStr (unlines ...) afiseaza o lista de linii
--    Rulati:  runghc ora3.hs
main :: IO ()
main = do
  putStrLn "Raport stoc"
  putStr (unlines (raport produse))
  putStrLn linieTotal
  putStr (unlines (alerte produse))

-- ===== teste =====

teste :: IO ()
teste = do
  verifica "primele5Numere" primele5Numere [1, 2, 3, 4, 5]
  verifica "dublariDin100" dublariDin100 [100, 200, 400, 800]
  verifica "primelePare" primelePare [2, 4, 6, 8, 10]
  verifica "coduriProduse" coduriProduse [("P1", "Ciocan"), ("P2", "Bormasina"), ("P3", "Furtun"), ("P4", "Surubelnita")]
  verifica "valoareStoc produse" (valoareStoc produse) 2509
  verifica "linieProdus ciocan" (linieProdus ciocan) "Ciocan: 45.5 lei, 12 buc"
  verifica "linieProdus bormasina" (linieProdus bormasina) "Bormasina: 389.0 lei, 3 buc"
  verifica "raport (primele 2)" (take 2 (raport produse))
    ["1. Ciocan: 45.5 lei, 12 buc", "2. Bormasina: 389.0 lei, 3 buc"]
  verifica "linieTotal" linieTotal "Total stoc: 2509.0 lei"
  verifica "bonus: alerte produse" (alerte produse) ["Atentie: Furtun epuizat"]

-- doar pentru teste, nu e nevoie sa o modificati
verifica :: (Eq a, Show a) => String -> a -> a -> IO ()
verifica nume primit asteptat
  | primit == asteptat = putStrLn ("OK      " ++ nume)
  | otherwise = putStrLn ("GRESIT  " ++ nume ++ ": am primit " ++ show primit
                          ++ ", asteptam " ++ show asteptat)

data Categorie = Scule | Electrice | Gradina
  deriving (Show, Eq)

data Produs = Produs
  { nume      :: String,
    pret      :: Double,
    stoc      :: Int,
    categorie :: Categorie
  } deriving Show

ciocan, bormasina, furtun, surubelnita :: Produs
ciocan      = Produs "Ciocan"      45.5 12 Scule
bormasina   = Produs "Bormasina"   389   3 Electrice
furtun      = Produs "Furtun"      79    0 Gradina
surubelnita = Produs "Surubelnita" 19.9 40 Scule

produse :: [Produs]
produse = [ciocan, bormasina, furtun, surubelnita]

-- ===== exemple de la tabla =====

-- de la intalnirea 1, ora 1
reducere :: Double -> Double -> Double
reducere procent pret = pret - pret * procent / 100

-- 1, 2, 3, ... fara sfarsit; take cere doar 5
primele5Numere :: [Int]
primele5Numere = take 5 [1 ..]

-- x, f x, f (f x), ...
dublariDin100 :: [Int]
dublariDin100 = take 4 (iterate (* 2) 100)

-- de la intalnirea 1, ora 4
inStoc :: Produs -> Bool
inStoc p = stoc p > 0

valoare :: Produs -> Double
valoare p = pret p * fromIntegral (stoc p)

valoareStoc :: [Produs] -> Double
valoareStoc = sum . map valoare . filter inStoc

-- do: pasi, unul dupa altul
salut :: IO ()
salut = do
  putStrLn "Raport stoc"
  print (length produse)

-- ===== EXERCITII =====

-- 1. Primele 5 numere pare, dintr-o lista infinita
--    hint: lista construita din [1 ..], cu even, apoi take
primelePare :: [Int]
primelePare = [] -- TODO

-- 2. Coduri de produs P1, P2, P3, ... (lista infinita), lipite de nume
--    zip se opreste la lista mai scurta: 4 produse -> 4 perechi
coduriProduse :: [(String, String)]
coduriProduse = [] -- TODO

-- 3. O linie de raport: "Ciocan: 45.5 lei, 12 buc"   hint: show, ++
linieProdus :: Produs -> String
linieProdus _ = "" -- TODO

-- 4. Raportul, cu liniile numerotate: "1. Ciocan: 45.5 lei, 12 buc"
--    hint: zip [1 ..] (de la ora 4)
raport :: [Produs] -> [String]
raport _ = [] -- TODO

-- 5. Linia de total: "Total stoc: 2509.0 lei"  (cu valoareStoc)
linieTotal :: String
linieTotal = "" -- TODO

-- 6. main: titlul, liniile din raport, apoi totalul
--    hint: putStr (unlines ...) afiseaza o lista de linii
--    Rulati:  runghc ora3.hs
main :: IO ()
main = do
  putStrLn "Raport stoc"
  -- TODO: liniile din raport, apoi totalul

-- Bonus: alertele pentru produsele epuizate: "Atentie: Furtun epuizat"
--    Adaugati-le in main, dupa linieTotal
alerte :: [Produs] -> [String]
alerte _ = [] -- TODO

-- ===== teste =====

teste :: IO ()
teste = do
  verifica "primele5Numere" primele5Numere [1, 2, 3, 4, 5]
  verifica "dublariDin100" dublariDin100 [100, 200, 400, 800]
  verifica "primelePare" primelePare [2, 4, 6, 8, 10]
  verifica "coduriProduse" coduriProduse [("P1", "Ciocan"), ("P2", "Bormasina"), ("P3", "Furtun"), ("P4", "Surubelnita")]
  verifica "valoareStoc produse" (valoareStoc produse) 2509
  verifica "linieProdus ciocan" (linieProdus ciocan) "Ciocan: 45.5 lei, 12 buc"
  verifica "linieProdus bormasina" (linieProdus bormasina) "Bormasina: 389.0 lei, 3 buc"
  verifica "raport (primele 2)" (take 2 (raport produse))
    ["1. Ciocan: 45.5 lei, 12 buc", "2. Bormasina: 389.0 lei, 3 buc"]
  verifica "linieTotal" linieTotal "Total stoc: 2509.0 lei"
  verifica "bonus: alerte produse" (alerte produse) ["Atentie: Furtun epuizat"]

-- doar pentru teste, nu e nevoie sa o modificati
verifica :: (Eq a, Show a) => String -> a -> a -> IO ()
verifica nume primit asteptat
  | primit == asteptat = putStrLn ("OK      " ++ nume)
  | otherwise = putStrLn ("GRESIT  " ++ nume ++ ": am primit " ++ show primit
                          ++ ", asteptam " ++ show asteptat)

-- Ora 2 - substitutie si conversiile alfa, beta, eta
--
-- ghci ora2.hs  si  teste
-- unde e -1 aveti de completat

-- Aceleasi functii ca la ora 1. Azi ne uitam la ce face calculatorul
-- cand le apelam: pune argumentul in locul parametrului (beta)

-- ===== de la ora 1 =====

pretCuTVA :: Double -> Double -> Double
pretCuTVA cota pret = pret + pret * cota / 100

reducere :: Double -> Double -> Double
reducere procent pret = pret - pret * procent / 100

-- ===== exemple de la tabla =====

-- aplica o functie de doua ori:  f (f x)
deDouaOri :: (a -> a) -> a -> a
deDouaOri f x = f (f x)

-- aplicare partiala: dam doar cota si primim o functie care asteapta pretul,
-- deci  (pretCuTVA 21) 100  e acelasi lucru cu  pretCuTVA 21 100

-- ===== EXERCITII =====

-- 1. Reduceti pe hartie, pas cu pas:  deDouaOri (\y -> y + 20) 100
--    Apoi scrieti expresia aici. Trebuie sa dea 140
ex1 :: Double
ex1 = deDouaOri (\y -> y + 20) 100

-- 2. Calculatorul de TVA 21%, scris fara parametru (eta):
--    din  \pret -> pretCuTVA 21 pret  ce ramane?
tva21 :: Double -> Double
tva21 = pretCuTVA 21

-- 3. Doua reduceri de 10%, una dupa alta, cu deDouaOri
--    Iese la fel ca o reducere de 20%? Comparati cu  reducere 20 100
douaReduceri :: Double -> Double
douaReduceri = deDouaOri (reducere 10)

-- Bonus: k x y = x  si  s f g x = f x (g x). Ce face  s k k ?
--        Definiti-le in GHCi (let k x y = x ...) si incercati  s k k 5

-- ===== teste =====

teste :: IO ()
teste = do
  verifica "ex1" ex1 140
  verifica "tva21 100" (tva21 100) 121
  verifica "douaReduceri 100" (douaReduceri 100) 81

-- doar pentru teste, nu e nevoie sa o modificati
verifica :: (Eq a, Show a) => String -> a -> a -> IO ()
verifica nume primit asteptat
  | primit == asteptat = putStrLn ("OK      " ++ nume)
  | otherwise = putStrLn ("GRESIT  " ++ nume ++ ": am primit " ++ show primit
                          ++ ", asteptam " ++ show asteptat)
main :: IO ()
main = teste
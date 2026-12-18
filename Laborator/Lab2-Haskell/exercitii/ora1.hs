-- Ora 1 - generice; Eq, Ord, Show, deriving
--
-- ghci ora1.hs  si  teste

-- Prima parte: functii care merg pe orice tip (generice)
-- A doua parte: ce stie sa faca un tip (Eq, Ord, Show) si cum le primim cu deriving

import Data.List (sortOn)

-- ===== de la orele trecute =====

data Categorie = Scule | Electrice | Gradina
  deriving (Show, Eq, Ord)

data Produs = Produs
  { nume      :: String,
    pret      :: Double,
    stoc      :: Int,
    categorie :: Categorie
  } deriving (Show, Eq)

ciocan, bormasina, furtun, surubelnita :: Produs
ciocan      = Produs "Ciocan"      45.5 12 Scule
bormasina   = Produs "Bormasina"   389   3 Electrice
furtun      = Produs "Furtun"      79    0 Gradina
surubelnita = Produs "Surubelnita" 19.9 40 Scule

produse :: [Produs]
produse = [ciocan, bormasina, furtun, surubelnita]

-- ===== exemple de la tabla =====

-- a = orice tip; il alege cel care apeleaza
-- in Haskell exista deja: head. Pe lista goala da eroare;
-- varianta sigura, cu Maybe, e primul de la laboratorul 1 (ora5)
primulElement :: [a] -> a
primulElement (x:_) = x

-- doua tipuri, pot fi diferite; in Haskell se scrie direct (x, y)
facePereche :: a -> b -> (a, b)
facePereche x y = (x, y)

-- ordinea din data conteaza pentru Ord: Comandat < Livrat < Anulat
data Stare = Comandat | Livrat | Anulat
  deriving (Show, Eq, Ord)

-- pentru Plata scriem noi Show (exercitiul 4)
data Plata = Numerar | Card | Rate Int

-- o copie a ciocanului, cu alt stoc
ciocanDinDepozit :: Produs
ciocanDinDepozit = ciocan { stoc = 0 }

-- ===== EXERCITII =====

-- 1. Ultimul element dintr-o lista, recursiv (in Haskell exista deja: last)
--    lista goala ->  error "ultimulElement: lista goala"
--    hint: cazul [x] e cazul de baza
ultimulElement :: [a] -> a
ultimulElement []     = error "ultimulElement: lista goala"
ultimulElement [x]    = x
ultimulElement (_:xs) = ultimulElement xs

-- 2. O lista cu acelasi element de n ori, recursiv (in Haskell exista deja: replicate)
--    repetaDeNOri 3 'x'  ->  "xxx"
repetaDeNOri :: Int -> a -> [a]
repetaDeNOri n x
  | n <= 0    = []
  | otherwise = x : repetaDeNOri (n - 1) x

-- 3. Numele produselor, de la cel mai ieftin la cel mai scump
--    hint: sortOn pret, apoi map nume
numeDupaPret :: [Produs] -> [String]
numeDupaPret = map nume . sortOn pret

-- 4. Show scris de noi pentru Plata:
--    Numerar -> "numerar",  Card -> "card",  Rate 3 -> "3 rate"
instance Show Plata where
  show Numerar  = "numerar"
  show Card     = "card"
  show (Rate n) = show n ++ " rate"

-- Bonus: == din deriving compara toate campurile, deci
--    ciocan == ciocanDinDepozit  e False. Scrieti o comparatie fara stoc
acelasiProdus :: Produs -> Produs -> Bool
acelasiProdus p q =
  nume p == nume q && pret p == pret q && categorie p == categorie q

-- ===== teste =====

teste :: IO ()
teste = do
  verifica "primulElement [10, 20, 30]" (primulElement [10, 20, 30 :: Int]) 10
  verifica "ultimulElement [10, 20, 30]" (ultimulElement [10, 20, 30 :: Int]) 30
  verifica "ultimulElement \"Ciocan\"" (ultimulElement "Ciocan") 'n'
  verifica "repetaDeNOri 3 'x'" (repetaDeNOri 3 'x') "xxx"
  verifica "repetaDeNOri 2 True" (repetaDeNOri 2 True) [True, True]
  verifica "Scule < Gradina" (Scule < Gradina) True
  verifica "numeDupaPret produse" (numeDupaPret produse) ["Surubelnita", "Ciocan", "Furtun", "Bormasina"]
  verifica "show Numerar" (show Numerar) "numerar"
  verifica "show Card" (show Card) "card"
  verifica "show (Rate 3)" (show (Rate 3)) "3 rate"
  verifica "ciocan == ciocanDinDepozit" (ciocan == ciocanDinDepozit) False
  verifica "bonus: acelasiProdus ciocan ciocanDinDepozit" (acelasiProdus ciocan ciocanDinDepozit) True
  verifica "bonus: acelasiProdus ciocan furtun" (acelasiProdus ciocan furtun) False

-- doar pentru teste, nu e nevoie sa o modificati
verifica :: (Eq a, Show a) => String -> a -> a -> IO ()
verifica nume primit asteptat
  | primit == asteptat = putStrLn ("OK      " ++ nume)
  | otherwise = putStrLn ("GRESIT  " ++ nume ++ ": am primit " ++ show primit
                          ++ ", asteptam " ++ show asteptat)

main :: IO ()
main = teste
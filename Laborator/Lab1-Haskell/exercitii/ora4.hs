-- Ora 4 - recursivitate, map, filter, fold
--
-- ghci ora4.hs  si  teste

-- Acum avem tot raftul magazinului: o lista de produse. Calculam pe toata
-- lista deodata, fara bucle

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

-- de la ora 1
pretCuTVA :: Double -> Double -> Double
pretCuTVA cota pret = pret + pret * cota / 100

-- ===== exemple de la tabla =====

-- recursiv: intai lista goala, apoi primul element (x) + suma restului (xs)
suma :: [Double] -> Double
suma []     = 0
suma (x:xs) = x + suma xs

inStoc :: Produs -> Bool
inStoc p = stoc p > 0

-- cat valoreaza stocul unui produs; fromIntegral face din Int un Double
valoare :: Produs -> Double
valoare p = pret p * fromIntegral (stoc p)

-- se citeste de la dreapta la stanga: filter, apoi map, apoi foldl
-- foldl (+) 0 aduna pe rand, pornind de la 0 (ca .reduce din TS); sum face acelasi lucru
valoareStoc :: [Produs] -> Double
valoareStoc = foldl (+) 0 . map valoare . filter inStoc

-- ===== EXERCITII =====

-- 1. Pretul maxim dintr-o lista, recursiv (ca suma)
--    lista goala ->  error "maxim: lista goala"
maxim :: [Double] -> Double
maxim []     = error "maxim: lista goala"
maxim [x]    = x
maxim (x:xs) = max x (maxim xs)

-- 2. Numele sculelor (filter, apoi map)
numeScule :: [String]
numeScule = map nume (filter (\p -> categorie p == Scule) produse)

-- 3. Cel mai mare pret din magazin (map, apoi maximum)
celMaiScump :: Double
celMaiScump = maximum (map pret produse)

-- 4. Cate produse sunt epuizate (filter, apoi length)
nrEpuizate :: Int
nrEpuizate = length (filter (not . inStoc) produse)

-- 5. Preturile cu TVA 21%: map cu pretCuTVA 21 (aplicare partiala, ca la ora 1)
preturiCuTVA :: [Double] -> [Double]
preturiCuTVA = map (pretCuTVA 21)

-- 6. Totalul unui cos (o lista de produse): suma preturilor
totalCos :: [Produs] -> Double
totalCos = suma . map pret

-- Bonus: scrieti voi map si filter, recursiv (ca suma)
myMap :: (a -> b) -> [a] -> [b]
myMap _ []     = []
myMap f (x:xs) = f x : myMap f xs

myFilter :: (a -> Bool) -> [a] -> [a]
myFilter _ []     = []
myFilter p (x:xs)
  | p x       = x : myFilter p xs
  | otherwise = myFilter p xs

-- ===== teste =====

teste :: IO ()
teste = do
  verifica "valoareStoc produse" (valoareStoc produse) 2509
  verifica "maxim [45.5, 389, 79]" (maxim [45.5, 389, 79]) 389
  verifica "maxim [19.9]" (maxim [19.9]) 19.9
  verifica "numeScule" numeScule ["Ciocan", "Surubelnita"]
  verifica "celMaiScump" celMaiScump 389
  verifica "nrEpuizate" nrEpuizate 1
  verifica "preturiCuTVA [100, 200]" (preturiCuTVA [100, 200]) [121, 242]
  verifica "totalCos [ciocan, surubelnita]" (totalCos [ciocan, surubelnita]) 65.4
  verifica "bonus: myMap (* 2) [1, 2, 3]" (myMap (* 2) [1, 2, 3 :: Int]) [2, 4, 6]
  verifica "bonus: myFilter even [1 .. 10]" (myFilter even [1 .. 10 :: Int]) [2, 4, 6, 8, 10]

-- doar pentru teste, nu e nevoie sa o modificati
verifica :: (Eq a, Show a) => String -> a -> a -> IO ()
verifica nume primit asteptat
  | primit == asteptat = putStrLn ("OK      " ++ nume)
  | otherwise = putStrLn ("GRESIT  " ++ nume ++ ": am primit " ++ show primit
                          ++ ", asteptam " ++ show asteptat)
main :: IO ()
main = teste
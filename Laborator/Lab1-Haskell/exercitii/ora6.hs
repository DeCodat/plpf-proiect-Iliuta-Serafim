-- Ora 6 - recapitulare: factura si raportul de stoc (Haskell, ~15 min)
--
-- ghci ora6.hs  si  teste

-- Punem cap la cap tot laboratorul. Tot ce e mai jos, pana la EXERCITII,
-- ati scris deja la orele 1-5; acum doar le folosim

-- ===== de la orele trecute =====

-- ora 3: tipurile magazinului
data Categorie = Scule | Electrice | Gradina
  deriving (Show, Eq)

data Produs = Produs
  { nume      :: String,
    pret      :: Double,
    stoc      :: Int,
    categorie :: Categorie
  } deriving Show

data Livrare = Ridicare | Curier Double | Marfa Int
  deriving Show

data Plata = Numerar | Card | Rate Int
  deriving Show

data Comanda = Comanda
  { client   :: String,
    articole :: [Produs],
    livrare  :: Livrare,
    plata    :: Plata
  } deriving Show

ciocan, bormasina, furtun, surubelnita :: Produs
ciocan      = Produs "Ciocan"      45.5 12 Scule
bormasina   = Produs "Bormasina"   389   3 Electrice
furtun      = Produs "Furtun"      79    0 Gradina
surubelnita = Produs "Surubelnita" 19.9 40 Scule

produse :: [Produs]
produse = [ciocan, bormasina, furtun, surubelnita]

comandaAna, comandaIon :: Comanda
comandaAna = Comanda "Ana" [ciocan, surubelnita] (Curier 3) Card
comandaIon = Comanda "Ion" [bormasina] (Marfa 1) (Rate 6)

-- ora 1
pretCuTVA :: Double -> Double -> Double
pretCuTVA cota pret = pret + pret * cota / 100

reducere :: Double -> Double -> Double
reducere procent pret = pret - pret * procent / 100

-- ora 3
costLivrare :: Livrare -> Double
costLivrare Ridicare = 0
costLivrare (Curier kg)
  | kg <= 5   = 20
  | otherwise = 20 + 3 * (kg - 5)
costLivrare (Marfa paleti) = 150 * fromIntegral paleti

costPlata :: Plata -> Double -> Double
costPlata Numerar _ = 0
costPlata Card total = total / 100
costPlata (Rate n) total
  | n <= 3    = 0
  | otherwise = total / 100 * fromIntegral n

-- ora 4
inStoc :: Produs -> Bool
inStoc p = stoc p > 0

valoare :: Produs -> Double
valoare p = pret p * fromIntegral (stoc p)

valoareStoc :: [Produs] -> Double
valoareStoc = foldl (+) 0 . map valoare . filter inStoc

totalCos :: [Produs] -> Double
totalCos cosul = sum (map pret cosul)

-- nou: banii se rotunjesc la 2 zecimale (la bani)
rotunjit :: Double -> Double
rotunjit x = fromIntegral (round (x * 100) :: Integer) / 100

-- ===== EXERCITII =====

-- Raportul de stoc

-- 1. Ce produse s-au terminat (stoc 0)? Doar numele
epuizate :: [Produs] -> [String]
epuizate ps = map nume (filter (not . inStoc) ps)

-- 2. Valoarea stocului pe categorii, ca lista de perechi
valoarePeCategorie :: [Produs] -> [(Categorie, Double)]
valoarePeCategorie ps =
  [ (c, valoareStoc (filter (\p -> categorie p == c) ps))
  | c <- [Scule, Electrice, Gradina]
  ]

-- Factura

-- 3. Totalul facturii pentru o comanda:
--      - suma preturilor din cos (totalCos), plus TVA 21% (pretCuTVA)
--      - livrarea e gratuita daca suma cu TVA e de cel putin 200 lei
--        (ca la transport, ora 1); altfel se plateste costLivrare
--      - plus costPlata, calculat pe suma cu TVA
--    La final rotunjim la bani, cu rotunjit
totalFactura :: Comanda -> Double
totalFactura c = rotunjit (cuTVA + livrareFinala + comisionPlata)
  where
    cuTVA         = pretCuTVA 21 (totalCos (articole c))
    livrareFinala = if cuTVA >= 200 then 0 else costLivrare (livrare c)
    comisionPlata = costPlata (plata c) cuTVA

-- 4 (bonus). O lista NOUA de produse, cu 10% reducere la Gradina
--    (reducere de la ora 1, copia de la ora 3). produse nu se modifica
cuReducere :: [Produs] -> [Produs]
cuReducere = map aplica
  where
    aplica p
      | categorie p == Gradina = p { pret = reducere 10 (pret p) }
      | otherwise              = p

-- ===== teste =====

teste :: IO ()
teste = do
  verifica "valoareStoc produse" (valoareStoc produse) 2509
  verifica "epuizate produse" (epuizate produse) ["Furtun"]
  verifica "valoarePeCategorie produse" (valoarePeCategorie produse)
    [(Scule, 1342), (Electrice, 1167), (Gradina, 0)]
  verifica "totalFactura comandaAna" (totalFactura comandaAna) 99.93
  verifica "totalFactura comandaIon" (totalFactura comandaIon) 498.93
  verifica "bonus: preturi cu reducere" (map pret (cuReducere produse)) [45.5, 389, 71.1, 19.9]
  verifica "bonus: produse neschimbate" (map pret produse) [45.5, 389, 79, 19.9]

-- doar pentru teste, nu e nevoie sa o modificati
verifica :: (Eq a, Show a) => String -> a -> a -> IO ()
verifica nume primit asteptat
  | primit == asteptat = putStrLn ("OK      " ++ nume)
  | otherwise = putStrLn ("GRESIT  " ++ nume ++ ": am primit " ++ show primit
                          ++ ", asteptam " ++ show asteptat)
main :: IO ()
main = teste
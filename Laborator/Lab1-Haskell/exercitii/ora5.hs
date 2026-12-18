-- Ora 5 - valori lipsa si erori
--
-- ghci ora5.hs  si  teste
-- de completat: tot ce e marcat cu TODO

-- Clientul cere un produs dupa nume. Poate nu-l avem, poate nu e destul pe
-- stoc, poate a gresit cantitatea. Scriem asta in tip, nu o ascundem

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

-- Maybe: produsul poate sa lipseasca (Just p sau Nothing)
cautaProdus :: String -> [Produs] -> Maybe Produs
cautaProdus _ [] = Nothing
cautaProdus n (p:ps)
  | nume p == n = Just p
  | otherwise   = cautaProdus n ps

descriere :: String -> String
descriere n = case cautaProdus n produse of
  Nothing -> "Nu exista: " ++ n
  Just p  -> nume p ++ " costa " ++ show (pret p) ++ " lei"

-- Either: ori rezultatul (Right), ori de ce n-a mers (Left)
data Eroare
  = ProdusInexistent String
  | StocInsuficient String Int
  | CantitateInvalida Int
  deriving Show

-- cat costa n bucati dintr-un produs, daca se poate
pretLinie :: String -> Int -> [Produs] -> Either Eroare Double
pretLinie n cant ps
  | cant <= 0 = Left (CantitateInvalida cant)
  | otherwise = case cautaProdus n ps of
      Nothing -> Left (ProdusInexistent n)
      Just p
        | stoc p < cant -> Left (StocInsuficient n (stoc p))
        | otherwise     -> Right (pret p * fromIntegral cant)

-- ===== EXERCITII =====

-- 1. Primul element din lista, daca are
primul :: [a] -> Maybe a
primul []    = Nothing
primul (x:_) = Just x

-- 2. Pret pe bucata = total / cantitate
--    cantitate <= 0 ->  Left "cantitate invalida"
--    hint: total / fromIntegral cant
pretUnitar :: Double -> Int -> Either String Double
pretUnitar total cant
  | cant <= 0 = Left "cantitate invalida"
  | otherwise = Right (total / fromIntegral cant)

-- 3. Rulati pretLinie in GHCi pe toate 4 cazurile:
--      pretLinie "Ciocan" 2 produse     -> Right 91.0
--      pretLinie "Furtun" 1 produse     -> Left (StocInsuficient "Furtun" 0)
--      pretLinie "Drujba" 1 produse     -> Left (ProdusInexistent "Drujba")
--      pretLinie "Ciocan" 0 produse     -> Left (CantitateInvalida 0)

-- Bonus: din lista de rezultate pastrati doar sumele care au mers
--        hint: [x | Right x <- rez]
reusite :: [Either Eroare Double] -> [Double]
reusite rez = [x | Right x <- rez]

-- ===== teste =====

teste :: IO ()
teste = do
  verifica "descriere \"Drujba\"" (descriere "Drujba") "Nu exista: Drujba"
  verifica "primul []" (primul ([] :: [String])) Nothing
  verifica "primul [\"Ciocan\", \"Furtun\"]" (primul ["Ciocan", "Furtun"]) (Just "Ciocan")
  verifica "pretUnitar 100 4" (pretUnitar 100 4) (Right 25)
  verifica "pretUnitar 100 0" (pretUnitar 100 0) (Left "cantitate invalida")
  verifica "bonus: reusite"
    (reusite [pretLinie "Ciocan" 2 produse, pretLinie "Furtun" 1 produse]) [91]

-- doar pentru teste, nu e nevoie sa o modificati
verifica :: (Eq a, Show a) => String -> a -> a -> IO ()
verifica nume primit asteptat
  | primit == asteptat = putStrLn ("OK      " ++ nume)
  | otherwise = putStrLn ("GRESIT  " ++ nume ++ ": am primit " ++ show primit
                          ++ ", asteptam " ++ show asteptat)
main :: IO ()
main = teste
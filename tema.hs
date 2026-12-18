-- Tema 11: Hotel (Haskell)
-- Rulare: runghc tema.hs

data TipCamera = Single | Dubla | Apartament
  deriving (Show, Eq)

data Camera = Camera
  { numar      :: Int,
    tip        :: TipCamera,
    pretNoapte :: Double,
    ocupata    :: Bool
  } deriving (Show, Eq)

camere :: [Camera]
camere =
  [ Camera 101 Single     150 False,
    Camera 102 Dubla      220 True,
    Camera 201 Dubla      240 False,
    Camera 301 Apartament 450 True
  ]

-- H1. Numerele camerelor libere (ex: 101, 201)
camereLibere :: [Camera] -> [Int]
camereLibere cs = [numar c | c <- cs, not (ocupata c)]

-- H2. Reducerea in procente dupa numarul de nopti:
--     >= 7 nopti -> 20, >= 3 nopti -> 10, altfel -> 0
reducereNopti :: Int -> Int
reducereNopti nopti
  | nopti >= 7 = 20
  | nopti >= 3 = 10
  | otherwise  = 0

-- H3. Cautarea unei camere dupa numar
cautaCamera :: Int -> [Camera] -> Maybe Camera
cautaCamera _ [] = Nothing
cautaCamera nr (c:cs)
  | numar c == nr = Just c
  | otherwise     = cautaCamera nr cs

-- Bonus. Numerele camerelor de un anumit tip (ex: Dubla -> [102, 201])
camereDupaTip :: TipCamera -> [Camera] -> [Int]
camereDupaTip t cs = map numar (filter (\c -> tip c == t) cs)

-- ===== teste =====

verifica :: (Eq a, Show a) => String -> a -> a -> IO ()
verifica nume primit asteptat
  | primit == asteptat = putStrLn ("OK      " ++ nume)
  | otherwise = putStrLn ("GRESIT  " ++ nume ++ ": am primit " ++ show primit
                          ++ ", asteptam " ++ show asteptat)

main :: IO ()
main = do
  verifica "H1 camereLibere camere" (camereLibere camere) [101, 201]
  verifica "H1 camereLibere []" (camereLibere []) []
  verifica "H2 reducereNopti 2" (reducereNopti 2) 0
  verifica "H2 reducereNopti 4" (reducereNopti 4) 10
  verifica "H2 reducereNopti 8" (reducereNopti 8) 20
  verifica "H3 cautaCamera 201" (fmap numar (cautaCamera 201 camere)) (Just 201)
  verifica "H3 cautaCamera 999" (cautaCamera 999 camere) Nothing
  verifica "Bonus camereDupaTip Dubla" (camereDupaTip Dubla camere) [102, 201]
  verifica "Bonus camereDupaTip Single" (camereDupaTip Single camere) [101]
-- definindo o peso máximo suportado pela vassoura de Kiki (em kg) fora da main
pesoMaximo :: Double
pesoMaximo = 5.0

-- tentativa de redefinição de pesoMaximo no mesmo escopo:
-- pesoMaximo = 10.0
-- -> Erro no OneCompiler: Multiple declarations of 'pesoMaximo'
-- Comentário: Em Haskell vigora a imutabilidade pura. Uma definição de valor
-- não é uma atribuição de variável mutável, mas uma vinculação constante definitiva.
-- Redefinir o mesmo identificador no mesmo escopo causa erro em tempo de compilação.

-- tipo Encomenda com campos nomeados (record syntax)
-- as funções destinatario, peso e frete são criadas automaticamente pelo Haskell
data Encomenda = Encomenda
  { destinatario :: String
  , peso         :: Double
  , frete        :: Double
  } deriving (Show)

-- função descrever lendo os atributos pelas funções de campo geradas automaticamente
descrever :: Encomenda -> String
descrever e =
  "Destinatario: " ++ destinatario e ++ " | Peso: " ++ show (peso e) ++ " kg | Frete: R$ " ++ show (frete e)

-- função que filtra encomendas usando filter e expressão lambda (\e -> ...)
-- mantém apenas encomendas com peso menor ou igual ao pesoMaximo da vassoura
cabemNaVassoura :: [Encomenda] -> [Encomenda]
cabemNaVassoura lista = filter (\e -> peso e <= pesoMaximo) lista

-- função que calcula o total de fretes combinando map (alta ordem) e sum (redução)
totalDeFretes :: [Encomenda] -> Double
totalDeFretes lista = sum (map frete lista)

-- execução principal (main)
main :: IO ()
main = do
  -- lista com 4 encomendas (algumas mais pesadas que 5.0 kg)
  let encomendas =
        [ Encomenda { destinatario = "Padaria Osono", peso = 2.5, frete = 15.0 }
        , Encomenda { destinatario = "Tombo",         peso = 1.2, frete = 10.0 }
        , Encomenda { destinatario = "Madame",        peso = 7.0, frete = 35.0 }  -- mais pesada que o limite
        , Encomenda { destinatario = "Velha Senhora", peso = 4.0, frete = 22.5 }
        ]

  -- exibindo todas as encomendas com mapM_
  putStrLn "=== Todas as Encomendas do Dia ==="
  mapM_ (\e -> putStrLn (descrever e)) encomendas

  -- filtrando apenas as que cabem na vassoura
  let entregaveis = cabemNaVassoura encomendas

  putStrLn "\n=== Encomendas que Cabem na Vassoura (<= 5.0 kg) ==="
  mapM_ (\e -> putStrLn (descrever e)) entregaveis

  -- exibindo o total de fretes das encomendas entregaveis
  putStrLn "\n=== Total de Fretes das Encomendas que Cabem ==="
  putStrLn ("Total: R$ " ++ show (totalDeFretes entregaveis))
-- definindo o tipo Cafe com campos posicionais (nome, preço, intensidade)
-- Show permite que valores de Cafe possam ser convertidos em texto ou impressos
data Cafe = Cafe String Double Int deriving (Show)

-- função para descrever o café usando pattern matching nos parâmetros posicionais
-- o caractere '_' descarta a intensidade, pois queremos apenas nome e preço
descrever :: Cafe -> String
descrever (Cafe nome preco _) = nome ++ " - R$ " ++ show preco

-- função para classificar a força do café usando guards (|)
forca :: Cafe -> String
forca (Cafe _ _ intensidade)
  | intensidade >= 8 = "Forte"
  | intensidade >= 5 = "Equilibrado"
  | otherwise        = "Suave"

-- função para calcular o preço do pedido com if ... then ... else
-- se comLeite for True, soma 2.0 ao preço do café; caso contrário, devolve o preço normal
precoDoPedido :: Bool -> Cafe -> Double
precoDoPedido comLeite (Cafe _ preco _) =
  if comLeite
    then preco + 2.0
    else preco

-- função principal (main) executada pelo compilador (GHC no OneCompiler)
main :: IO ()
main = do
  -- criando 3 cafés, um em cada faixa de intensidade
  let cafe1 = Cafe "Blend Suave" 8.5 3        -- intensidade 3 -> Suave
  let cafe2 = Cafe "Leblanc Especial" 12.0 6  -- intensidade 6 -> Equilibrado
  let cafe3 = Cafe "Grao de Toquio" 15.0 9    -- intensidade 9 -> Forte

  -- exibindo a descrição e a força de cada um usando putStrLn
  putStrLn (descrever cafe1 ++ " | Forca: " ++ forca cafe1)
  putStrLn (descrever cafe2 ++ " | Forca: " ++ forca cafe2)
  putStrLn (descrever cafe3 ++ " | Forca: " ++ forca cafe3)

  -- exibindo com print o preço de um deles sem leite e com leite
  putStrLn "--- Pedido do Leblanc Especial ---"
  putStrLn "Preco sem leite:"
  print (precoDoPedido False cafe2)
  putStrLn "Preco com leite (+ R$ 2.0):"
  print (precoDoPedido True cafe2)
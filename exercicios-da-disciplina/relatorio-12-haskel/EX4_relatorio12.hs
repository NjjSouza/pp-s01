-- tipo Etapa com três opções e deriving (Show, Eq)
-- Show permite conversão em texto e Eq permite comparação com operador de igualdade (==)
data Etapa = NaFila | NoBanho | Concluido deriving (Show, Eq)

-- tipo Atendimento com campos nomeados
data Atendimento = Atendimento
  { cliente :: String
  , servico :: String
  , valor   :: Double
  , etapa   :: Etapa
  } deriving (Show)

-- função descrever exibindo cliente, serviço e etapa (com show na etapa)
descrever :: Atendimento -> String
descrever a =
  "Cliente: " ++ cliente a ++ " | Servico: " ++ servico a ++ " | Etapa: " ++ show (etapa a) ++ " | Valor: R$ " ++ show (valor a)

-- função concluir criando uma nova instância com etapa = Concluido sem alterar a original
concluir :: Atendimento -> Atendimento
concluir a = a { etapa = Concluido }

-- função arrecadado somando os valores apenas dos atendimentos concluídos
-- utiliza filter com uma função lambda de comparação (==), map para extrair o valor e sum para reduzir
arrecadado :: [Atendimento] -> Double
arrecadado atendimentos =
  sum (map valor (filter (\a -> etapa a == Concluido) atendimentos))

-- execução principal (main)
main :: IO ()
main = do
  -- três atendimentos iniciais, nenhum concluído
  let atend1 = Atendimento { cliente = "Sem Rosto",       servico = "Banho de Ervas Ricas", valor = 120.0, etapa = NoBanho }
  let atend2 = Atendimento { cliente = "Espirito do Rio", servico = "Banho Purificante",   valor = 250.0, etapa = NaFila }
  let atend3 = Atendimento { cliente = "Deus Radish",     servico = "Sauna Aromatica",      valor = 80.0,  etapa = NaFila }

  let listaOriginal = [atend1, atend2, atend3]

  -- lista nova onde alguns passam por concluir, mas não todos
  let listaAtualizada = [concluir atend1, atend2, concluir atend3]

  putStrLn "=== Atendimentos Originais ==="
  mapM_ (\a -> putStrLn (descrever a)) listaOriginal
  putStrLn ("Total Arrecadado (Original): R$ " ++ show (arrecadado listaOriginal))

  putStrLn "\n=== Atendimentos Apos Conclusao (Lista Atualizada) ==="
  mapM_ (\a -> putStrLn (descrever a)) listaAtualizada
  putStrLn ("Total Arrecadado (Atualizada): R$ " ++ show (arrecadado listaAtualizada))

  -- Comentário: A lista original permaneceu inalterada graças ao princípio de imutabilidade.
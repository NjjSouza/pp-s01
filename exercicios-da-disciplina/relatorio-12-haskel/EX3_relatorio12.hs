-- tipo Esboco com campos nomeados
data Esboco = Esboco
  { titulo  :: String
  , tecnica :: String
  , horas   :: Int
  } deriving (Show)

-- identifica o esboço mais recente usando pattern matching
-- trata tanto lista vazia ([]) quanto lista com pelo menos um elemento (e:_)
esbocoMaisRecente :: [Esboco] -> String
esbocoMaisRecente []    = "O caderno de esbocos esta vazio!"
esbocoMaisRecente (e:_) = "Mais recente: " ++ titulo e ++ " (Tecnica: " ++ tecnica e ++ ")"

-- conta elementos da lista usando recursão pura (sem usar length)
contarEsbocos :: [Esboco] -> Int
contarEsbocos []     = 0                     -- caso base: caderno vazio tem 0 esboços
contarEsbocos (_:xs) = 1 + contarEsbocos xs  -- caso recursivo: 1 somado ao tamanho do resto

-- soma as horas de dedicação usando recursão pura (sem usar sum nem map)
horasDesenhando :: [Esboco] -> Int
horasDesenhando []     = 0                           -- caso base: 0 horas para lista vazia
horasDesenhando (e:xs) = horas e + horasDesenhando xs -- soma horas da cabeça com o total do resto

-- execução principal (main)
main :: IO ()
main = do
  -- criando um caderno inicial com 3 esboços
  -- em Haskell, o elemento colocado na frente com cons (:) é o mais recente
  let cadernoOriginal =
        [ Esboco { titulo = "Dragao Ancestral",  tecnica = "Nanquim", horas = 5 }
        , Esboco { titulo = "Castelo em Ruinas", tecnica = "Grafite", horas = 3 }
        , Esboco { titulo = "Floresta Noturna",  tecnica = "Carvao",  horas = 4 }
        ]

  putStrLn "=== Caderno Original ==="
  putStrLn (esbocoMaisRecente cadernoOriginal)
  putStrLn ("Numero de esbocos: " ++ show (contarEsbocos cadernoOriginal))
  putStrLn ("Total de horas desenhando: " ++ show (horasDesenhando cadernoOriginal) ++ "h")

  putStrLn "\n=== Testando Caderno Vazio ==="
  let cadernoVazio = [] :: [Esboco]
  putStrLn (esbocoMaisRecente cadernoVazio)

  -- criando um caderno novo adicionando um esboço na frente com operador cons (:)
  let novoEsboco = Esboco { titulo = "Gargula Sombria", tecnica = "Aquarela", horas = 2 }
  let cadernoNovo = novoEsboco : cadernoOriginal

  putStrLn "\n=== Comparacao Apos Adicionar Novo Esboco (Imutabilidade) ==="
  putStrLn ("Caderno Novo     -> " ++ esbocoMaisRecente cadernoNovo ++ " | Total de esbocos: " ++ show (contarEsbocos cadernoNovo))
  putStrLn ("Caderno Original -> " ++ esbocoMaisRecente cadernoOriginal ++ " | Total de esbocos: " ++ show (contarEsbocos cadernoOriginal))

  -- tentativa de obter o primeiro elemento de uma lista vazia usando head:
  -- putStrLn (titulo (head cadernoVazio))
  -- -> Erro no OneCompiler: *** Exception: Prelude.head: empty list
  -- Comentário: A função 'head' é parcial e gera uma falha em tempo de execução (runtime error)
  -- se chamada em lista vazia ([]). Em Haskell e no paradigma funcional, a alternativa correta
  -- e segura é o uso de pattern matching com tratamento explícito para o caso base [].
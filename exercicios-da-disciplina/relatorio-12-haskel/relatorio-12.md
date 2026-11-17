# ▸ Relatório 12 - Linguagem Haskel ✿

---

## ▸ Exercícios Propostos ✿

### 01. Enunciado: O Café do Leblanc

**Cenário:** Em Persona 5, o Leblanc é um pequeno café em Tóquio. O dono prepara cafés com grãos de várias origens, e cada café da casa tem um nome, um preço e uma intensidade, de 1 (bem suave) a 10 (muito forte). Ele quer um programa que descreva os cafés do dia, diga a força de cada um e calcule o preço quando o cliente pede leite.

**Tarefa:**
1. Defina o tipo `Cafe` com campos posicionais (sem chaves), nesta ordem: nome (`String`), preço (`Double`) e intensidade (`Int`).
2. Implemente `descrever :: Cafe -> String`, que retorna um texto com o nome e o preço do café. Separe os campos com pattern matching no parâmetro e converta o preço com `show`.
3. Implemente `forca :: Cafe -> String` com guards, que retorna:
   - `"Forte"` para intensidade 8 ou mais;
   - `"Equilibrado"` de 5 a 7;
   - `"Suave"` nos demais casos (`otherwise`).
4. Implemente `precoDoPedido :: Bool -> Cafe -> Double` com `if ... then ... else`. O primeiro argumento diz se o cliente pediu leite (`True`) ou não (`False`), e o leite custa 2.0 a mais.
5. Na main:
   - crie três cafés à sua escolha, um em cada faixa de intensidade;
   - exiba com `putStrLn` a descrição e a força de cada um;
   - exiba com `print` o preço de um deles pedido com leite e sem leite.

Faça cada exercício em um arquivo `.hs` próprio, com a sua main.

#### Resolução:

* [Ex1](EX1_relatorio12.hs)

#### Exemplo de saída:

**Saída:**

```text
Blend Suave - R$ 8.5 | Forca: Suave
Leblanc Especial - R$ 12.0 | Forca: Equilibrado
Grao de Toquio - R$ 15.0 | Forca: Forte
--- Pedido do Leblanc Especial ---
Preco sem leite:
12.0
Preco com leite (+ R$ 2.0):
14.0
```

---

### 02. Enunciado: As Entregas da Kiki

**Cenário:** Em O Serviço de Entregas da Kiki, filme do Studio Ghibli, Kiki é uma bruxa de 13 anos que se muda para uma cidade à beira-mar e abre um serviço de entregas: ela leva as encomendas voando na sua vassoura, uma viagem por encomenda. A vassoura só aguenta um peso máximo por viagem, então Kiki quer saber quais encomendas do dia consegue levar e quanto vai receber de frete (o valor cobrado pela entrega) por elas.

**Tarefa:**
1. Fora da main, defina `pesoMaximo :: Double`, com o peso (em kg) que a vassoura aguenta, à sua escolha.
2. Defina o tipo `Encomenda` com campos nomeados (com chaves): `destinatario :: String`, `peso :: Double` e `frete :: Double`.
3. Implemente `descrever :: Encomenda -> String`, que retorna o destinatário, o peso e o frete, lidos com as funções de campo (`destinatario e`, …).
4. Implemente `cabemNaVassoura :: [Encomenda] -> [Encomenda]`, que usa `filter` com uma lambda para manter só as encomendas com peso menor ou igual a `pesoMaximo`.
5. Implemente `totalDeFretes :: [Encomenda] -> Double`, que soma os fretes com `map` e `sum`.
6. Na main:
   - crie uma lista com pelo menos quatro encomendas à sua escolha, algumas mais pesadas que o máximo;
   - com `mapM_`, exiba todas e depois só as que cabem na vassoura;
   - exiba o total de fretes das encomendas que cabem.
7. Logo abaixo da definição de `pesoMaximo`, tente defini-lo de novo com outro valor e observe o erro: o programa nem compila. Depois, transforme essa linha em comentário (`--`) para o programa voltar a rodar.

#### Resolução:

* [Ex2](EX2_relatorio12.hs)

#### Exemplo de saída:

**Saída:**

```text
=== Todas as Encomendas do Dia ===
Destinatario: Padaria Osono | Peso: 2.5 kg | Frete: R$ 15.0
Destinatario: Tombo | Peso: 1.2 kg | Frete: R$ 10.0
Destinatario: Madame | Peso: 7.0 kg | Frete: R$ 35.0
Destinatario: Velha Senhora | Peso: 4.0 kg | Frete: R$ 22.5

=== Encomendas que Cabem na Vassoura (<= 5.0 kg) ===
Destinatario: Padaria Osono | Peso: 2.5 kg | Frete: R$ 15.0
Destinatario: Tombo | Peso: 1.2 kg | Frete: R$ 10.0
Destinatario: Velha Senhora | Peso: 4.0 kg | Frete: R$ 22.5

=== Total de Fretes das Encomendas que Cabem ===
Total: R$ 47.5
```

---

### 03. Enunciado: O Caderno de Esboços

**Cenário:** Uma ilustradora desenha criaturas, ruínas e paisagens sombrias e guarda tudo num caderno de esboços. No programa, o caderno é uma lista, e cada esboço novo entra na frente dela: o primeiro da lista é sempre o mais recente. Ela quer saber qual foi o último desenho, quantos esboços já fez e quantas horas passou desenhando.

**Tarefa:**
1. Defina o tipo `Esboco` com campos nomeados: `titulo :: String`, `tecnica :: String` (nanquim, grafite, carvão…) e `horas :: Int`.
2. Implemente `esbocoMaisRecente :: [Esboco] -> String` com pattern matching:
   - para a lista vazia (`[]`), retorna um aviso de que o caderno está vazio;
   - para `(e:_)`, retorna o título e a técnica do primeiro esboço.
3. Implemente `contarEsbocos :: [Esboco] -> Int` com recursão, sem usar `length`. No caso base, o caderno vazio tem 0 esboços.
4. Implemente `horasDesenhando :: [Esboco] -> Int` com recursão, sem usar `sum` nem `map`. Ela soma as horas do primeiro esboço ao total do resto.
5. Na main:
   - crie um caderno com pelo menos três esboços à sua escolha;
   - exiba o esboço mais recente, o número de esboços e o total de horas;
   - exiba também o esboço mais recente de um caderno vazio (`[]`).
6. Ainda na main, crie um caderno novo, colocando mais um esboço à sua escolha na frente do anterior, com `:`. Exiba o esboço mais recente e o número de esboços dos dois cadernos: o anterior deve continuar igual.
7. Tente exibir, com `head`, o título do primeiro esboço de um caderno vazio e observe o erro ao executar. Depois, transforme essa linha em comentário (`--`) para o programa voltar a rodar.

#### Resolução:

* [Ex3](EX3_relatorio12.hs)

#### Exemplo de saída:

**Saída:**

```text
=== Caderno Original ===
Mais recente: Dragao Ancestral (Tecnica: Nanquim)
Numero de esbocos: 3
Total de horas desenhando: 12h

=== Testando Caderno Vazio ===
O caderno de esbocos esta vazio!

=== Comparacao Apos Adicionar Novo Esboco (Imutabilidade) ===
Caderno Novo     -> Mais recente: Gargula Sombria (Tecnica: Aquarela) | Total de esbocos: 4
Caderno Original -> Mais recente: Dragao Ancestral (Tecnica: Nanquim) | Total de esbocos: 3
```

---

### 04. Enunciado: A Casa de Banhos da Yubaba

**Cenário:** Em A Viagem de Chihiro, filme do Studio Ghibli, a bruxa Yubaba administra uma casa de banhos frequentada por espíritos, como deuses e criaturas mágicas. Cada atendimento registra o espírito, o serviço contratado, o valor e a etapa em que ele está: na fila, no banho ou concluído. Só os atendimentos concluídos já foram pagos.

**Tarefa:**
1. Crie o tipo `Etapa`, com as opções `NaFila`, `NoBanho` e `Concluido`, e `deriving (Show, Eq)`.
2. Defina o tipo `Atendimento` com campos nomeados: `cliente :: String`, `servico :: String`, `valor :: Double` e `etapa :: Etapa`.
3. Implemente `descrever :: Atendimento -> String`, que retorna o cliente, o serviço e a etapa (use `show` na etapa).
4. Implemente `concluir :: Atendimento -> Atendimento`, que retorna um atendimento novo, igual ao recebido, mas com a etapa `Concluido` (use a cópia com `{ etapa = ... }`).
5. Implemente `arrecadado :: [Atendimento] -> Double`, que soma o valor só dos atendimentos concluídos: use `filter` com uma lambda que compara a etapa com `==`, depois `map` e `sum`.
6. Na main, crie três atendimentos à sua escolha, nenhum concluído, e monte com eles uma lista. Depois, crie uma lista nova em que alguns deles, mas não todos, passam por `concluir`.
7. Ainda na main, exiba as duas listas com `mapM_` e o valor arrecadado em cada uma: a lista original deve continuar igual.

#### Resolução:

* [Ex4](EX4_relatorio12.hs)

#### Exemplo de saída:

**Saída:**

```text
=== Atendimentos Originais ===
Cliente: Sem Rosto | Servico: Banho de Ervas Ricas | Etapa: NoBanho | Valor: R$ 120.0
Cliente: Espirito do Rio | Servico: Banho Purificante | Etapa: NaFila | Valor: R$ 250.0
Cliente: Deus Radish | Servico: Sauna Aromatica | Etapa: NaFila | Valor: R$ 80.0
Total Arrecadado (Original): R$ 0.0

=== Atendimentos Apos Conclusao (Lista Atualizada) ===
Cliente: Sem Rosto | Servico: Banho de Ervas Ricas | Etapa: Concluido | Valor: R$ 120.0
Cliente: Espirito do Rio | Servico: Banho Purificante | Etapa: NaFila | Valor: R$ 250.0
Cliente: Deus Radish | Servico: Sauna Aromatica | Etapa: Concluido | Valor: R$ 80.0
Total Arrecadado (Atualizada): R$ 200.0
```

---
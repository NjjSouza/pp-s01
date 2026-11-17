# ▸ Relatório 13 - Linguagem Lisp ✿

---

## ▸ Exercícios Propostos ✿

### 01. Enunciado: A Farmácia da Maomao

**Cenário:** Em *Os Diários da Apotecária*, Maomao é uma jovem farmacêutica que prepara remédios com ervas no palácio imperial e, por curiosidade, costuma testar venenos em si mesma. Cada erva do seu estoque tem um nome, um preço por grama e uma toxicidade, de 0 (inofensiva) a 10 (veneno mortal). Ela quer um programa que classifique as ervas e calcule o preço de cada dose.

**Tarefa:**
1. Com `defstruct`, crie a estrutura `erva`, com os campos `nome`, `preco-por-grama` e `toxicidade`.
2. Crie a função `(classifica-erva erva)` com `cond`, que retorna:
   - `"veneno"` para toxicidade 7 ou mais;
   - `"use com cuidado"` de 4 a 6;
   - `"segura"` nos demais casos (`t`).
3. Crie a função `(preco-da-dose erva gramas)`, que retorna o preço por grama multiplicado pela quantidade de gramas.
4. Crie a função `(descreve-erva erva)`, que retorna (com `format nil`) um texto com o nome, o preço por grama (com 2 casas decimais) e a classificação.
5. Crie a função `(aviso erva)` com `if`: se a toxicidade for 7 ou mais, retorna um aviso de que Maomao vai testar a erva em si mesma antes; senão, retorna que ela está liberada para o paciente.
6. Na main:
   - crie três ervas à sua escolha, uma em cada classificação, e guarde-as em uma lista;
   - com `dolist`, exiba a descrição e o aviso de cada uma;
   - exiba o preço de uma dose de uma delas, com a quantidade de gramas à sua escolha.

Faça cada exercício em um arquivo `.lsp` próprio e chame `(main)` no fim dele.

#### Resolução:

* [Ex1](EX1_relatorio13.lsp)

#### Exemplo de saída:

**Saída:**

```text
=== Catalogo de Ervas da Maomao ===
Flor de Lotu da Lua - R$ 5.50/g (segura)
   Liberada para uso pelo paciente.
Raiz de Ginseng Selvagem - R$ 12.00/g (use com cuidado)
   Liberada para uso pelo paciente.
Genciana Roxa Mortal - R$ 35.00/g (veneno)
   Aviso: Toxicidade alta! Maomao vai testar a erva em si mesma antes.

=== Calculo de Dose ===
Dose de 15g de Raiz de Ginseng Selvagem: R$ 180.00
```

---

### 02. Enunciado: O Scanner de 4546B

**Cenário:** Em *Subnautica*, jogo de sobrevivência, uma nave cai em 4546B, um planeta coberto por oceano. Com um scanner de mão, o sobrevivente registra cada criatura marinha que encontra: o nome, o bioma (a região do oceano onde ela vive), a profundidade em metros e o perigo que ela representa. As maiores e mais perigosas são os leviatãs, monstros marinhos gigantes.

**Tarefa:**
1. Com `defstruct`, crie a estrutura `criatura`, com os campos `nome`, `bioma`, `profundidade` e `perigo`. O perigo é sempre uma das keywords `:inofensiva`, `:agressiva` ou `:leviata`.
2. Crie a função `(texto-do-perigo perigo)` com `case`, que retorna `"Inofensiva"`, `"Agressiva"` ou `"Leviata: mantenha distancia"`, e `"Desconhecido"` para qualquer outra keyword (`otherwise`).
3. Crie a função `(descreve-criatura c)`, que retorna, com `format nil`, o nome, o bioma, a profundidade e o texto do perigo.
4. Crie a função `(abaixo-de metros catalogo)`, que usa `remove-if-not` com uma `lambda` para devolver só as criaturas com profundidade maior que `metros`.
5. Fora da main, defina com `defparameter` o `*catalogo*`: uma lista com pelo menos quatro criaturas à sua escolha, com pelo menos uma de cada perigo.
6. Na main:
   - gere os textos do catálogo inteiro com `mapcar` e `#'descreve-criatura`, e exiba-os com `dolist`;
   - exiba do mesmo jeito só as criaturas abaixo de uma profundidade à sua escolha;
   - exiba quantas são (`length`).

#### Resolução:

* [Ex2](EX2_relatorio13.lsp)

#### Exemplo de saída:

**Saída:**

```text
=== Todas as Criaturas Escaneadas no Planeta 4546B ===
Peeper | Bioma: Safe Shallows | Profundidade: 50m | Perigo: Inofensiva
Stalker | Bioma: Kelp Forest | Profundidade: 120m | Perigo: Agressiva
Sandshark | Bioma: Grassy Plateaus | Profundidade: 180m | Perigo: Agressiva
Reaper Leviathan | Bioma: Crash Zone | Profundidade: 300m | Perigo: Leviata: mantenha distancia

=== Criaturas Abaixo de 100m ===
Stalker | Bioma: Kelp Forest | Profundidade: 120m | Perigo: Agressiva
Sandshark | Bioma: Grassy Plateaus | Profundidade: 180m | Perigo: Agressiva
Reaper Leviathan | Bioma: Crash Zone | Profundidade: 300m | Perigo: Leviata: mantenha distancia
Total de criaturas encontradas abaixo de 100m: 3
```

---

### 03. Enunciado: As Joias da Alma

**Cenário:** Em *Puella Magi Madoka Magica*, garotas comuns fazem um contrato com o Kyubey: ele realiza um desejo de cada uma e, em troca, elas viram garotas mágicas e lutam contra bruxas. A alma de cada garota fica guardada em uma Joia da Alma, que escurece conforme ela usa magia; para limpá-la, ela usa uma Semente da Aflição, deixada pelas bruxas derrotadas. O grupo quer acompanhar o quanto as joias já escureceram.

**Tarefa:**
1. Com `defstruct`, crie a estrutura `garota-magica`, com os campos `nome`, `escuridao` (de 0, joia limpa, a 100) e `bruxas` (quantas bruxas ela já derrotou).
2. Crie a função `(escuridao-total grupo)` com recursão (`null`, `car` e `cdr`), sem `reduce` nem `mapcar`: o grupo vazio vale 0, e cada garota soma a escuridão da joia dela ao total do resto.
3. Crie a função `(total-de-bruxas grupo)`, que soma as bruxas derrotadas por todas as garotas com `reduce` e `mapcar` (`#'garota-magica-bruxas`).
4. Crie a função `(purifica g quantidade)`, que retorna uma garota nova (com `make-garota-magica`), igual à recebida, mas com a escuridão diminuída pela quantidade. Use `if`: se a quantidade for maior ou igual à escuridão, a joia nova fica limpa (0). A original não muda.
5. Na main:
   - crie um grupo com pelo menos três garotas à sua escolha e exiba a escuridão total e o total de bruxas derrotadas;
   - uma nova garota faz o contrato: com `cons`, crie um grupo novo com ela na frente e exiba a escuridão total dos dois grupos.
6. Ainda na main, purifique uma das garotas com `purifica` e exiba a escuridão da original e a da nova.

#### Resolução:

* [Ex3](EX3_relatorio13.lsp)

#### Exemplo de saída:

**Saída:**

```text
=== Grupo Inicial de Garotas Magicas ===
Escuridao total das joias: 155
Total de bruxas derrotadas: 24

=== Novo Contrato com Kyubey (Entrada via CONS) ===
Escuridao total do Grupo Expandido: 165
Escuridao total do Grupo Original (inalterado): 155

=== Purificacao da Joia da Alma ===
Escuridao da Sayaka Original: 75
Escuridao da Sayaka Purificada (Nova Instancia): 35
```

---

### 04. Enunciado: Os Domínios de Teyvat

**Cenário:** Em *Genshin Impact*, o Viajante explora o mundo de Teyvat, em que cada lugar está ligado a um elemento, como Pyro (fogo), Hydro (água), Cryo (gelo), Electro (eletricidade) e Anemo (vento). Os domínios são masmorras que dão recompensas em mora, a moeda do jogo, e cada um tem uma dificuldade de 1 a 5. O Viajante quer montar uma rota com os domínios que consegue enfrentar e saber quanta mora vai ganhar.

**Tarefa:**
1. Com `defstruct`, crie a estrutura `dominio`, com os campos `nome`, `elemento` (uma keyword, como `:pyro` ou `:cryo`), `dificuldade` e `mora`.
2. Crie a função `(bonus-elemental elemento)` com `case`, que retorna o multiplicador da recompensa: 1.5 para `:electro`, 1.2 para `:hydro` e 1 para os demais (`otherwise`).
3. Crie a função `(recompensa-final d)`, que retorna a mora do domínio multiplicada pelo bônus do seu elemento.
4. Crie a função `(rota lista dificuldade-maxima)`, que usa `let*` para, em sequência, filtrar com `remove-if-not` os domínios com dificuldade menor ou igual à máxima e transformar os que sobraram em textos com `mapcar` (nome e recompensa final, com `format nil`). Retorna a lista de textos.
5. Na main:
   - crie uma lista com pelo menos cinco domínios à sua escolha, com elementos e dificuldades variados;
   - exiba com `dolist` a rota para uma dificuldade máxima à sua escolha;
   - exiba o total de mora da lista inteira, com `reduce` e `mapcar` (`#'recompensa-final`).
6. Ainda na main, o Lisp permite alterar valores: crie uma cópia de um domínio com `copy-dominio`, altere a mora da cópia com `setf` e exiba a mora da cópia e a do original, que continua igual.

#### Resolução:

* [Ex4](EX4_relatorio13.lsp)

#### Exemplo de saída:

**Saída:**

```text
=== Rota de Exploracao do Viajante (Dificuldade Maxima: 3) ===
-> Jardim de Cecilia (:HYDRO, Dif. 2) - Recompensa: 36000 mora
-> Corte da Hibernacao (:ELECTRO, Dif. 3) - Recompensa: 60000 mora
-> Labirinto de Liangshan (:ANEMO, Dif. 1) - Recompensa: 20000 mora

Total de Mora de todos os dominios: 226000 mora

=== Demonstracao de Mutabilidade (copy-dominio e setf) ===
Mora do dominio original (Palacio de Guizang): 50000
Mora da copia alterada (Palacio de Guizang): 99999
```

---
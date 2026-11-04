# ▸ Relatório 11 - Linguagem Java (POO) ✿

---

## ▸ Exercícios Propostos ✿

### 01. Enunciado:

> **"Cenário:** Em *O Castelo Animado*, filme do Studio Ghibli, um castelo mágico anda sozinho pelos campos, movido por um demônio do fogo que vive na lareira. Lá moram magos e o próprio demônio, e todo morador sabe se apresentar, cada um do seu jeito. Não existe um "morador genérico": todo morador é de um tipo específico.
>
> **Tarefa:**
>
> 1. Crie a classe abstrata `Morador`:
>    * atributo `private String nome`, recebido no construtor;
>    * getter `public String getNome()`;
>    * método abstrato `public abstract void apresentar();`.
> 2. Crie a classe `Mago`, que herda de `Morador`:
>    * atributo `private String feitico`;
>    * construtor `Mago(String nome, String feitico)`, que repassa o nome com `super(nome);`
>    * sobrescreva `apresentar()` com `@Override`, imprimindo o nome (use `getNome()`) e o feitiço.
> 3. Crie a classe `DemonioDoFogo`, que herda de `Morador`:
>    * construtor `DemonioDoFogo(String nome)`, que repassa o nome com `super(nome);`
>    * sobrescreva `apresentar()` com `@Override`, imprimindo o nome e que ele faz o castelo andar.
> 4. Na `main`, crie um `Mago` e um `DemonioDoFogo`, à sua escolha, guardando os dois em variáveis do tipo `Morador`. Chame `apresentar()` nos dois.
> 5. Tente criar um objeto `Morador` diretamente no `main` e observe o erro: o programa nem chega a compilar. Depois, transforme essa linha em comentário (`//`) para o programa voltar a rodar."

#### Resolução:

* [Ex1](EX1_relatorio11.java)

#### Exemplo de saída:

**Saída:**

```text
Eu sou o mago Howl e uso o feitico de Transformacao!
Eu sou Calcifer, o demonio do fogo, e eu faco este castelo andar!
```

---

### 02. Enunciado:

> **"Cenário:** Em *Persona 5*, o Leblanc é um pequeno café em Tóquio, famoso pelo café coado na hora e pelo curry da casa. O cardápio tem itens comuns, vendidos pelo preço cadastrado, e combos, que saem com desconto.
>
> **Tarefa:**
>
> 1. Crie a classe `ItemDoCardapio`:
>    * atributos `private String nome` e `private double preco`, recebidos no construtor;
>    * getters `public String getNome()` e `public double getPreco()`;
>    * método `public double precoFinal()`, que retorna o preço.
> 2. Crie a classe `ComboLeblanc`, que herda de `ItemDoCardapio`:
>    * construtor `ComboLeblanc(String nome, double preco)`, que repassa os dois valores com `super(nome, preco);`
>    * sobrescreva `precoFinal()` com `@Override`, retornando o preço com 10% de desconto (`getPreco() * 0.9`).
> 3. Crie a classe `CafeLeblanc`:
>    * atributo `private ArrayList<ItemDoCardapio> cardapio`, criado vazio no construtor, que não recebe parâmetros;
>    * método `public void adicionar(ItemDoCardapio item)`, que adiciona um item já criado ao cardápio;
>    * método `public void mostrarCardapio()`, que percorre o cardápio com um *for-each* e imprime o nome e o `precoFinal()` de cada item.
> 4. No `main`, crie dois `ItemDoCardapio` e um `ComboLeblanc`, com nomes e preços à sua escolha. Crie o `CafeLeblanc`, adicione os três itens e chame `mostrarCardapio()`."

#### Resolução:

* [Ex2](EX2_relatorio11.java)

#### Exemplo de saída:

**Saída:**

```text
=== CARDAPIO DO CAFE LEBLANC ===
Cafe Coado Leblanc - R$ 10.0
Curry da Casa - R$ 25.0
Combo Leblanc (Curry + Cafe) - R$ 27.0
```

--- 

### 03. Enunciado:

> **"Cenário:** Em *Dandadan*, dois estudantes do ensino médio descobrem que fantasmas e alienígenas existem de verdade e passam a anotar, em um mapa, os locais da cidade onde cada ser sobrenatural foi visto. Alienígenas e espíritos não têm nada em comum, a não ser uma coisa: todos se manifestam quando alguém investiga o local.
>
> **Tarefa:**
>
> 1. **Interface:** crie a interface `Sobrenatural`, com o método `void manifestar();`.
> 2. Crie a classe `Alienigena`, que implementa `Sobrenatural`:
>    * atributo `private String nome`, recebido no construtor;
>    * implemente `public void manifestar()` com `@Override`, imprimindo o nome e um comportamento de alienígena à sua escolha.
> 3. Crie a classe `EspiritoYoukai`, que também implementa `Sobrenatural`, do mesmo jeito: atributo `private String nome`, recebido no construtor, e `public void manifestar()` com um comportamento de espírito à sua escolha.
> 4. Crie a classe `MapaDeAvistamentos`:
>    * atributo `private HashMap<String, Sobrenatural> avistamentos`, criado vazio no construtor, que não recebe parâmetros; a chave do mapa é o nome do local;
>    * método `public void registrar(String local, Sobrenatural ser)`, que guarda o ser no mapa, usando o local como chave;
>    * método `public void investigar(String local)`, que busca o local no mapa: se não encontrar nada (`null`), imprime que o local está tranquilo; se encontrar, chama `manifestar()` do ser.
> 5. Na `main`, crie um `Alienigena` e um `EspiritoYoukai`, à sua escolha, e registre cada um em um local à sua escolha. Depois, investigue os dois locais e um terceiro local, que não foi registrado."

#### Resolução:

* [Ex3](EX3_relatorio11.java)

#### Exemplo de saída:

**Saída:**

```text
--- Investigando locais registrados ---
Investigando 'Hospital Abandonado': O alienigena Serpente de Serpo surge em uma nave espacial emitindo luzes misteriosas!
Investigando 'Tunel Subterraneo': O espirito Turbo Vovo aparece flutuando em alta velocidade e solta uma gargalhada sinistra!

--- Investigando local nao registrado ---
Investigando 'Escola Municipal': O local esta tranquilo, nenhuma atividade sobrenatural.
```

---

### 04. Enunciado:

> **"Cenário:** Em *Dungeon Meshi* (*Delicious in Dungeon*), um grupo de aventureiros explora uma masmorra e, sem comida, aprende com um cozinheiro anão a preparar os monstros que derrota. Todo monstro vira ingrediente, mas cada tipo tem a sua própria receita. O cozinheiro carrega sempre a sua panela, que é dele e nasce com ele (composição), e junta os monstros que o grupo derrota pelo caminho (agregação).
>
> **Tarefa:**
>
> 1. Crie a classe abstrata `Monstro`:
>    * atributo `private String nome`, recebido no construtor, e o getter `public String getNome()`;
>    * método abstrato `public abstract String receita();`, que nas filhas vai retornar o modo de preparo.
> 2. Crie as classes `Slime` e `Mandragora`, que herdam de `Monstro`. Cada uma tem um construtor (`Slime(String nome)` e `Mandragora(String nome)`) que repassa o nome com `super(nome)`, e sobrescreve `receita()` com `@Override`, retornando um modo de preparo à sua escolha.
> 3. **Parte composta:** crie a classe `Panela`, com o atributo `private String material`, recebido no construtor, e o getter `public String getMaterial()`.
> 4. Crie a classe `Cozinheiro`:
>    * atributos `private String nome`, `private Panela panela` e `private ArrayList<Monstro> ingredientes`;
>    * construtor `Cozinheiro(String nome, String materialDaPanela)`, que cria a `Panela` dentro dele, com o material recebido, e cria a lista de ingredientes vazia;
>    * método `public void adicionarIngrediente(Monstro monstro)`, que adiciona um monstro já criado à lista;
>    * método `public void servirBanquete()`, que imprime o nome do cozinheiro e o material da panela e, com um *for-each*, o nome e a `receita()` de cada ingrediente.
> 5. No `main`, crie um `Slime` e uma `Mandragora`, à sua escolha, antes do cozinheiro. Depois, crie o cozinheiro, com o nome e o material da panela à sua escolha, adicione os dois monstros e chame `servirBanquete()`.
> 6. Explique, em um comentário no código, o que é composição e o que é agregação no seu programa."

#### Resolução:

* [Ex4](EX4_relatorio11.java)

#### Exemplo de saída:

**Saída:**

```text
Cozinheiro: Senshi | Panela de: Ferro Fundido
=== Banquete da Masmorra ===
- Slime Verde: Desidratar com sal marinho, ferver ate virar gelatina transparente e servir como sobremesa gelada.
- Mandragora Gritadeira: Retirar as folhas amargas com cuidado, cozinhar a raiz no vapor e refogar com ervas da floresta.
```

---

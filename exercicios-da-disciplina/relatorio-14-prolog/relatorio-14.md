# ▸ Relatório 14 - Linguagem Prolog ✿

---

## ▸ Exercícios Propostos ✿

### 01. Enunciado: Aprendiz de Elite

**Cenário:** No universo de *Naruto*, ninja são treinados por mestres e cada um possui uma ou mais naturezas de chakra (como fogo, raio, vento, terra e água). Boruto, filho de Naruto, foi treinado tanto por Sasuke quanto pelo próprio Naruto. Os chamados aprendizes de elite são aqueles que estudaram com os mestres mais renomados e dominam elementos de combate direto.

**Tarefa:**
1. Inclua na base de conhecimento os fatos de que Boruto foi treinado por Sasuke e por Naruto.
2. Crie a regra `aprendiz_de_elite(Ninja)`, que é verdadeira se o ninja for discípulo de Kakashi ou de Sasuke e tiver natureza de chakra raio ou fogo.
3. Faça uma query para descobrir quem são os aprendizes de elite.

#### Resolução:

* [Ex1](EX1_relatorio14.pl)
* [Banco de Dados](banco-14.pl)

#### Exemplo de saída:

**Saída:**

```text
=== Aprendizes de Elite ===
boruto
sasuke
```

---

### 02. Enunciado: Ninja Versátil

**Cenário:** Em *Naruto*, dominar múltiplas naturezas de chakra é sinal de grande talento e dedicação. Os ninja da Vila Oculta da Folha (Konoha) têm acesso aos melhores treinamentos e, por isso, muitos deles desenvolvem mais de um elemento ao longo de suas carreiras.

**Tarefa:**
1. Crie a regra `ninja_versatil(Ninja)`, que é verdadeira se o ninja tiver pelo menos duas naturezas de chakra distintas no banco de dados e for da vila Konoha.
2. Use `natureza(Ninja, X)` e `natureza(Ninja, Y)` com `X \= Y` para garantir que as duas naturezas sejam diferentes.
3. Faça uma query para descobrir quem é (ou quem são) o(s) ninja(s) versátil(eis).

#### Resolução:

* [Ex2](EX2_relatorio14.pl)
* [Banco de Dados](banco-14.pl)

#### Exemplo de saída:

**Saída:**

```text
=== Ninjas Versateis de Konoha ===
hashirama
hiruzen
jiraiya
kakashi
sasuke
```

---

### 03. Enunciado: Rivais de Treino

**Cenário:** Em *Naruto*, é comum que discípulos de um mesmo mestre desenvolvam uma rivalidade ao longo do treinamento. Essa rivalidade é ainda mais marcante quando os ninja vêm de clãs diferentes, carregando histórias e habilidades distintas que naturalmente os colocam em competição.

**Tarefa:**
1. Crie a regra `rivais(A, B)`, que é verdadeira se A e B tiverem o mesmo mestre, não forem o mesmo ninja e pertencerem a clãs diferentes.
2. Faça uma query para descobrir quem é (ou quem são) o(s) rival(is) de Naruto.

#### Resolução:

* [Ex3](EX3_relatorio14.pl)
* [Banco de Dados](banco-14.pl)

#### Exemplo de saída:

**Saída:**

```text
=== Rivais de Treino de Naruto ===
minato
sasuke
```

---

### 04. Enunciado: Linhagem

**Cenário:** Em *Naruto*, o conhecimento ninja é transmitido de geração em geração: um mestre treina seus discípulos, que por sua vez se tornam mestres de outros ninja. Jiraiya, um dos lendários Sannin, possui uma extensa linhagem de discípulos diretos e indiretos que moldaram o mundo ninja.

**Tarefa:**
1. Crie a regra `linhagem(Mestre, Discipulo)`, que define a cadeia de treinamento.
   - **Caso base:** `linhagem(M, D)` é verdadeiro se M for mestre direto de D.
   - **Passo recursivo:** `linhagem(M, D)` é verdadeiro se M for mestre de um intermediário Z e Z estiver na linhagem de D.
2. Faça uma query para descobrir quem faz parte da linhagem de Jiraiya, considerando discípulos diretos e indiretos.

#### Resolução:

* [Ex4](EX4_relatorio14.pl)
* [Banco de Dados](banco-14.pl)

#### Exemplo de saída:

**Saída:**

```text
=== Linhagem de Jiraiya ===
boruto
kakashi
konohamaru
minato
nagato
naruto
obito
rin
sakura
sasuke
```

---
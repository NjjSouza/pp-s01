# ▸ Relatório 15 - Linguagem Prolog ✿

---

## ▸ Exercícios Propostos ✿

### 01. Enunciado: Mercador Apto

**Tarefa:**
1. As alianças valem nos dois sentidos. Crie a regra `aliado(R1, R2)`, verdadeira SE existir `alianca(R1, R2)` OU `alianca(R2, R1)`.
2. Crie a regra `mercador_apto(Mercador, Reino)`, verdadeira SE o Mercador tiver licença para o Reino E a sua cidade-base for desse Reino OU de um reino aliado a ele, E o Mercador NÃO estiver banido.
3. Query: quais mercadores estão aptos a negociar em `aurelia`?

#### Resolução:

* [Ex1](EX1_relatorio15.pl)
* [Banco de Dados](banco-15.pl)

#### Exemplo de saída:

**Saída:**

```text
=== Mercadores Aptos em Aurelia ===
lia
oren
tavi
```

---

### 02. Enunciado: Troca entre Vizinhos

**Tarefa:**
1. Crie a regra `troca(C1, C2)`, verdadeira SE existir uma rota direta entre C1 e C2 (em qualquer sentido), as duas cidades forem de reinos diferentes E C1 produzir algum produto que C2 NÃO produz.
2. Query: com quais cidades `rocha_negra` pode fazer troca?

#### Resolução:

* [Ex2](EX2_relatorio15.pl)
* [Banco de Dados](banco-15.pl)

#### Exemplo de saída:

**Saída:**

```text
=== Trocas de Rocha Negra ===
gelo_alto
pinhal
```

---

### 03. Enunciado: Viagem por um Só Meio

**Tarefa:**
1. Crie a regra `por_meio(Origem, Destino, Meio)`, verdadeira SE der para ir de Origem até Destino usando só rotas daquele Meio:
    - **Caso base:** existe uma rota de Origem para Destino por esse Meio.
    - **Passo recursivo:** existe uma rota de Origem para um intermediário Z por esse Meio E de Z se chega ao Destino pelo mesmo Meio.
2. Query: aonde se chega saindo de `solaris` só por estrada?

#### Resolução:

* [Ex3](EX3_relatorio15.pl)
* [Banco de Dados](banco-15.pl)

#### Exemplo de saída:

**Saída:**

```text
=== Destinos de Solaris por Estrada ===
forte_cinza
gelo_alto
pinhal
rocha_negra
vila_rio
```

---

### 04. Enunciado: Rota Segura

**Tarefa:**
1. Crie a regra `rota_segura(Origem, Destino)`, verdadeira SE der para ir de Origem até Destino sem entrar em nenhuma cidade sitiada (nem no caminho, nem no destino):
    - **Caso base:** existe uma rota de Origem para Destino E o Destino NÃO está sitiado.
    - **Passo recursivo:** existe uma rota de Origem para um intermediário Z que NÃO está sitiado E existe uma rota segura de Z até o Destino.
2. Query: a quais cidades `solaris` chega com segurança? E até `forte_cinza`, dá?

#### Resolução:

* [Ex4](EX4_relatorio15.pl)
* [Banco de Dados](banco-15.pl)

#### Exemplo de saída:

**Saída:**

```text
=== Rotas Seguras de Solaris ===
areia_dourada
brasa
porto_azul
rocha_negra
vila_rio

=== Chega ate forte_cinza com seguranca? ===
false
```

---

# Padrões de Modelagem

| **Projeto** | Supermercado Leve Mais |
|-------------|------------------------|
| **Versão** | 1.0 |
| **Data** | Dezembro/2026 |
| **Autor** | Lívia |
| **Status** | Em desenvolvimento |

---

# 1. Objetivo

Este documento define os padrões de modelagem adotados no projeto **Supermercado Leve Mais**.

Seu objetivo é garantir consistência na implementação do banco de dados, facilitar a manutenção e padronizar os artefatos produzidos ao longo do projeto.

---

# 2. Convenções de Nomenclatura

## 2.1 Tabelas

As tabelas deverão:

- Utilizar nomes no singular;
- Ser escritas em português;
- Utilizar `snake_case` quando necessário;
- Representar entidades do domínio de negócio.

### Exemplos

```text
cliente
produto
categoria
item_venda
movimentacao_estoque
```

---

## 2.2 Colunas

As colunas deverão possuir nomes claros e descritivos.

### Exemplos

```text
nome
cpf
cnpj
preco_venda
valor_total
quantidade
```

---

## 2.3 Chaves Primárias

Todas as tabelas utilizarão chave substituta (`INT IDENTITY`).

Padrão:

```text
id_entidade
```

Exemplos:

```text
id_cliente
id_produto
id_venda
id_compra
```

---

## 2.4 Chaves Estrangeiras

As chaves estrangeiras deverão utilizar exatamente o mesmo nome da chave primária referenciada.

Exemplo:

```text
Produto

id_categoria

↓

Categoria

id_categoria
```

---

# 3. Tipos de Dados

| Informação | Tipo |
|------------|------|
| Identificador | INT IDENTITY |
| Nome | VARCHAR(150) |
| Descrição | VARCHAR(255) |
| CPF | CHAR(11) |
| CNPJ | CHAR(14) |
| CEP | CHAR(8) |
| Código de Barras | VARCHAR(20) |
| Data | DATE |
| Data/Hora | DATETIME2 |
| Valor Monetário | DECIMAL(18,2) |
| Quantidade | DECIMAL(18,3) |
| Percentual | DECIMAL(5,2) |
| Situação | BIT |

---

# 4. Integridade

Todas as tabelas deverão possuir:

- Chave Primária;
- Chaves Estrangeiras quando aplicável;
- Constraints `NOT NULL` para campos obrigatórios;
- Constraints `CHECK` para validação de domínio;
- Constraints `UNIQUE` para informações exclusivas.

---

# 5. Índices

Serão criados índices para colunas frequentemente utilizadas em filtros, junções e ordenações.

## Índices obrigatórios

- CPF
- CNPJ
- Código de Barras
- Datas de Venda
- Datas de Compra
- Produto
- Cliente
- Loja

---

# 6. Auditoria

As principais tabelas deverão possuir os seguintes campos:

```text
data_cadastro
data_atualizacao
usuario_cadastro
usuario_atualizacao
```

Esses campos permitirão rastrear alterações ao longo do tempo.

---

# 7. Exclusão Lógica

Registros de entidades principais não serão removidos fisicamente.

Será utilizado o atributo:

```text
status
```

Valores:

- 1 → Ativo
- 0 → Inativo

Essa abordagem preserva o histórico e evita perda de dados.

---

# 8. Procedures

Convenção:

```text
sp_cliente_inserir
sp_cliente_atualizar
sp_cliente_consultar
sp_cliente_excluir
```

---

# 9. Views

Convenção:

```text
vw_vendas
vw_clientes
vw_estoque
vw_produtos
```

---

# 10. Functions

Convenção:

```text
fn_calcular_ticket_medio
fn_calcular_lucro
fn_total_vendas_cliente
```

---

# 11. Triggers

Convenção:

```text
trg_venda_insert
trg_compra_insert
trg_movimentacao_estoque
```

As triggers serão utilizadas apenas quando necessário para automatizar regras de negócio, mantendo a lógica de dados centralizada e evitando excesso de processamento.

---

# 12. Normalização

O banco seguirá a Terceira Forma Normal (3FN), observando:

- Eliminação de redundâncias;
- Integridade referencial;
- Independência entre entidades;
- Consistência dos dados.

---

# 13. Boas Práticas SQL

Durante o desenvolvimento deverão ser observadas as seguintes recomendações:

- Evitar `SELECT *`;
- Nomear explicitamente as colunas;
- Utilizar aliases descritivos;
- Escrever consultas legíveis;
- Documentar procedures, functions e views;
- Criar índices somente quando houver benefício comprovado.

---

# 14. Preparação para Business Intelligence

A modelagem foi concebida para facilitar a extração de dados para o Data Warehouse.

As entidades operacionais alimentarão dimensões e fatos por meio de processos ETL, preservando o histórico das operações.

---

# 15. Considerações Finais

Os padrões definidos neste documento deverão ser seguidos em todos os scripts SQL, garantindo consistência, legibilidade e facilidade de manutenção.

A adoção dessas convenções permitirá que o projeto evolua de forma organizada, aproximando sua estrutura das práticas utilizadas em ambientes corporativos.
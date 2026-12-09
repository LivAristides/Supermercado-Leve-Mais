
# Modelo Físico

| Projeto | Supermercado Leve Mais |
|----------|------------------------|
| Versão | 1.0 |
| Banco de Dados | Microsoft SQL Server |
| Linguagem | T-SQL |
| Status | Aprovado para Implementação |

---

# 1. Objetivo

Este documento especifica o modelo físico do banco de dados do projeto **Supermercado Leve Mais**, definindo as tabelas, colunas, tipos de dados, chaves, restrições e relacionamentos que serão implementados no Microsoft SQL Server.

A partir deste documento serão desenvolvidos os scripts de criação do banco de dados.

---

# 2. Padrões Utilizados

## Convenções

- Banco: SQL Server
- Chaves Primárias: `INT IDENTITY(1,1)`
- Datas: `DATE`
- Data e Hora: `DATETIME2`
- Valores Monetários: `DECIMAL(18,2)`
- Quantidades: `DECIMAL(18,3)`
- Status: `BIT`
- Texto Curto: `VARCHAR(100)`
- Texto Médio: `VARCHAR(255)`
- Texto Longo: `VARCHAR(500)`

---

# 3. Tabelas do Sistema

## Localização

### Estado

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_estado | INT | PK, IDENTITY |
| nome | VARCHAR(100) | NOT NULL |
| sigla | CHAR(2) | NOT NULL, UNIQUE |

---

### Cidade

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_cidade | INT | PK, IDENTITY |
| id_estado | INT | FK, NOT NULL |
| nome | VARCHAR(100) | NOT NULL |

---

### Endereco

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_endereco | INT | PK, IDENTITY |
| id_cidade | INT | FK |
| logradouro | VARCHAR(150) | NOT NULL |
| numero | VARCHAR(10) | NOT NULL |
| bairro | VARCHAR(100) | NOT NULL |
| cep | CHAR(8) | NOT NULL |
| complemento | VARCHAR(100) | NULL |

---

## Organização

### Loja

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_loja | INT | PK |
| id_endereco | INT | FK |
| nome | VARCHAR(100) | NOT NULL |
| data_abertura | DATE | NOT NULL |
| status | BIT | DEFAULT(1) |

---

### Cargo

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_cargo | INT | PK |
| nome | VARCHAR(100) | NOT NULL |
| descricao | VARCHAR(255) | NULL |

---

### Funcionario

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_funcionario | INT | PK |
| id_loja | INT | FK |
| id_cargo | INT | FK |
| nome | VARCHAR(150) | NOT NULL |
| cpf | CHAR(11) | UNIQUE |
| salario | DECIMAL(18,2) | NOT NULL |
| data_admissao | DATE | NOT NULL |
| status | BIT | DEFAULT(1) |

---

## Comercial

### Cliente

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_cliente | INT | PK |
| id_endereco | INT | FK |
| nome | VARCHAR(150) | NOT NULL |
| cpf | CHAR(11) | UNIQUE |
| data_nascimento | DATE | NULL |
| telefone | VARCHAR(20) | NULL |
| email | VARCHAR(150) | NULL |
| data_cadastro | DATE | DEFAULT(GETDATE()) |
| status | BIT | DEFAULT(1) |

---

### Departamento

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_departamento | INT | PK |
| nome | VARCHAR(100) | NOT NULL |
| descricao | VARCHAR(255) | NULL |

---

### Categoria

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_categoria | INT | PK |
| id_departamento | INT | FK |
| nome | VARCHAR(100) | NOT NULL |
| descricao | VARCHAR(255) | NULL |

---

### Fabricante

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_fabricante | INT | PK |
| nome | VARCHAR(150) | NOT NULL |
| cnpj | CHAR(14) | UNIQUE NULL |

---

### Marca

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_marca | INT | PK |
| id_fabricante | INT | FK |
| nome | VARCHAR(100) | NOT NULL |

---

### Unidade_Medida

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_unidade_medida | INT | PK |
| sigla | VARCHAR(10) | UNIQUE |
| descricao | VARCHAR(50) | NOT NULL |

---

### Fornecedor

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_fornecedor | INT | PK |
| id_endereco | INT | FK |
| razao_social | VARCHAR(150) | NOT NULL |
| nome_fantasia | VARCHAR(150) | NULL |
| cnpj | CHAR(14) | UNIQUE |
| telefone | VARCHAR(20) | NULL |
| email | VARCHAR(150) | NULL |
| status | BIT | DEFAULT(1) |

---

### Produto

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_produto | INT | PK |
| id_categoria | INT | FK |
| id_marca | INT | FK |
| id_unidade_medida | INT | FK |
| nome | VARCHAR(150) | NOT NULL |
| codigo_barras | VARCHAR(20) | UNIQUE |
| custo | DECIMAL(18,2) | NOT NULL |
| preco_venda | DECIMAL(18,2) | NOT NULL |
| estoque_minimo | DECIMAL(18,3) | DEFAULT(0) |
| status | BIT | DEFAULT(1) |

---

### Produto_Fornecedor

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_produto_fornecedor | INT | PK |
| id_produto | INT | FK |
| id_fornecedor | INT | FK |
| preco_compra | DECIMAL(18,2) | NOT NULL |
| fornecedor_principal | BIT | DEFAULT(0) |

---

### Promocao

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_promocao | INT | PK |
| nome | VARCHAR(100) | NOT NULL |
| data_inicio | DATE | NOT NULL |
| data_fim | DATE | NOT NULL |
| tipo_desconto | CHAR(1) | CHECK (tipo_desconto IN ('P','V')) |
| status | BIT | DEFAULT(1) |

---

### Produto_Promocao

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_produto_promocao | INT | PK |
| id_produto | INT | FK |
| id_promocao | INT | FK |
| desconto | DECIMAL(10,2) | NOT NULL |

---

### Forma_Pagamento

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_forma_pagamento | INT | PK |
| descricao | VARCHAR(50) | NOT NULL |

---

## Operações

### Compra

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_compra | INT | PK |
| id_fornecedor | INT | FK |
| data_compra | DATETIME2 | NOT NULL |
| valor_total | DECIMAL(18,2) | NOT NULL |

---

### Item_Compra

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_item_compra | INT | PK |
| id_compra | INT | FK |
| id_produto | INT | FK |
| quantidade | DECIMAL(18,3) | NOT NULL |
| valor_unitario | DECIMAL(18,2) | NOT NULL |

---

### Venda

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_venda | INT | PK |
| id_cliente | INT | FK |
| id_funcionario | INT | FK |
| id_loja | INT | FK |
| id_forma_pagamento | INT | FK |
| data_venda | DATETIME2 | NOT NULL |
| desconto | DECIMAL(18,2) | DEFAULT(0) |
| valor_total | DECIMAL(18,2) | NOT NULL |

---

### Item_Venda

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_item_venda | INT | PK |
| id_venda | INT | FK |
| id_produto | INT | FK |
| quantidade | DECIMAL(18,3) | NOT NULL |
| valor_unitario | DECIMAL(18,2) | NOT NULL |
| desconto | DECIMAL(18,2) | DEFAULT(0) |

---

### Estoque

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_estoque | INT | PK |
| id_loja | INT | FK |
| id_produto | INT | FK |
| quantidade_atual | DECIMAL(18,3) | NOT NULL |
| estoque_minimo | DECIMAL(18,3) | DEFAULT(0) |

---

### Movimentacao_Estoque

| Campo | Tipo | Restrições |
|--------|------|------------|
| id_movimentacao | INT | PK |
| id_produto | INT | FK |
| id_loja | INT | FK |
| tipo_movimentacao | CHAR(1) | CHECK (tipo_movimentacao IN ('E','S')) |
| quantidade | DECIMAL(18,3) | NOT NULL |
| data_movimentacao | DATETIME2 | NOT NULL |
| observacao | VARCHAR(255) | NULL |

---

# 4. Restrições de Integridade

O banco utilizará:

- Primary Keys
- Foreign Keys
- UNIQUE
- CHECK
- DEFAULT
- NOT NULL

Todas as relações deverão possuir integridade referencial.

---

# 5. Índices Planejados

Serão criados índices para:

- CPF
- CNPJ
- Código de Barras
- Datas de Venda
- Datas de Compra
- Produto
- Cliente
- Loja
- Categoria

---

# 6. Ordem de Implementação

1. Criação do banco de dados.
2. Criação das tabelas.
3. Criação das chaves estrangeiras.
4. Criação das constraints.
5. Criação dos índices.
6. Inserção dos dados iniciais.
7. Desenvolvimento das views.
8. Desenvolvimento das functions.
9. Desenvolvimento das procedures.
10. Desenvolvimento das triggers.

---

# 7. Aprovação

Este documento representa a especificação física oficial do banco de dados do projeto **Supermercado Leve Mais** e servirá como referência para todos os scripts SQL que compõem a implementação da solução.
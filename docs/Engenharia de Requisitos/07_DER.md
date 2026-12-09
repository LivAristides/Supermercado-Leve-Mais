
# Modelo Lógico (DER)

| Projeto | Supermercado Leve Mais |
|----------|------------------------|
| Versão | 2.0 |
| Status | Em desenvolvimento |

---

# 1. Objetivo

Este documento apresenta o Modelo Lógico do banco de dados do projeto **Supermercado Leve Mais**.

O Modelo Lógico traduz o Modelo Conceitual para uma estrutura relacional, identificando entidades, chaves primárias, chaves estrangeiras e relacionamentos que serão implementados no SQL Server.

---

# 2. Diagrama Entidade-Relacionamento (DER)

```mermaid
erDiagram

ESTADO ||--o{ CIDADE : possui
CIDADE ||--o{ ENDERECO : possui

ENDERECO ||--o{ CLIENTE : reside
ENDERECO ||--o{ FORNECEDOR : localizado
ENDERECO ||--|| LOJA : endereco

LOJA ||--o{ FUNCIONARIO : possui
CARGO ||--o{ FUNCIONARIO : ocupa

DEPARTAMENTO ||--o{ CATEGORIA : contem
CATEGORIA ||--o{ PRODUTO : classifica

FABRICANTE ||--o{ MARCA : possui
MARCA ||--o{ PRODUTO : identifica

PRODUTO ||--o{ PRODUTO_FORNECEDOR : possui
FORNECEDOR ||--o{ PRODUTO_FORNECEDOR : fornece

UNIDADE_MEDIDA ||--o{ PRODUTO : utiliza

FORNECEDOR ||--o{ COMPRA : realiza
COMPRA ||--|{ ITEM_COMPRA : possui
PRODUTO ||--o{ ITEM_COMPRA : comprado

CLIENTE ||--o{ VENDA : realiza
FUNCIONARIO ||--o{ VENDA : registra
LOJA ||--o{ VENDA : ocorre

FORMA_PAGAMENTO ||--o{ VENDA : utilizada

VENDA ||--|{ ITEM_VENDA : possui
PRODUTO ||--o{ ITEM_VENDA : vendido

LOJA ||--o{ ESTOQUE : controla
PRODUTO ||--o{ ESTOQUE : armazenado

LOJA ||--o{ MOVIMENTACAO_ESTOQUE : movimenta
PRODUTO ||--o{ MOVIMENTACAO_ESTOQUE : referencia

PROMOCAO ||--o{ PRODUTO_PROMOCAO : possui
PRODUTO ||--o{ PRODUTO_PROMOCAO : participa
```

---

# 3. Entidades

## Cadastros

- Estado
- Cidade
- Endereço
- Loja
- Cargo
- Funcionário
- Cliente
- Departamento
- Categoria
- Fabricante
- Marca
- Unidade de Medida
- Fornecedor
- Produto
- Forma de Pagamento
- Promoção

---

## Entidades Associativas

- ProdutoFornecedor
- ProdutoPromocao

---

## Operacionais

- Compra
- ItemCompra
- Venda
- ItemVenda
- Estoque
- MovimentacaoEstoque

---

# 4. Chaves Primárias

Todas as tabelas utilizarão chave primária substituta (`INT IDENTITY`) nomeada conforme o padrão:

```text
id_nome_da_entidade
```

Exemplos:

- id_cliente
- id_produto
- id_venda
- id_compra

---

# 5. Chaves Estrangeiras

Todas as relações entre entidades serão implementadas por meio de chaves estrangeiras, garantindo integridade referencial.

Exemplos:

| Tabela | FK |
|---------|----|
| Cidade | id_estado |
| Endereco | id_cidade |
| Produto | id_categoria |
| Produto | id_marca |
| Produto | id_unidade_medida |
| Funcionario | id_cargo |
| Funcionario | id_loja |
| Venda | id_cliente |
| Venda | id_funcionario |
| Venda | id_forma_pagamento |
| Estoque | id_loja |
| Estoque | id_produto |

---

# 6. Relacionamentos Especiais

## Produto × Fornecedor

Tipo:

**N:N**

Implementado por:

```
ProdutoFornecedor
```

Informações armazenadas:

- preço de compra;
- fornecedor preferencial;
- prazo médio de entrega.

---

## Produto × Promoção

Tipo:

**N:N**

Implementado por:

```
ProdutoPromocao
```

Permite que um produto participe de diferentes promoções ao longo do tempo.

---

# 7. Regras de Integridade

O banco deverá garantir:

- Integridade de entidade (PK).
- Integridade referencial (FK).
- Restrições de domínio (CHECK).
- Valores obrigatórios (NOT NULL).
- Unicidade (UNIQUE) para CPF, CNPJ e Código de Barras.

---

# 8. Normalização

O banco será desenvolvido seguindo a Terceira Forma Normal (3FN).

### Primeira Forma Normal

- Eliminação de grupos repetitivos.

### Segunda Forma Normal

- Dependência total da chave.

### Terceira Forma Normal

- Eliminação de dependências transitivas.

---

# 9. Índices Planejados

Serão criados índices para otimizar consultas nas colunas:

- CPF
- CNPJ
- Código de Barras
- Data da Venda
- Data da Compra
- Produto
- Cliente
- Loja

---

# 10. Preparação para o Data Warehouse

O modelo foi elaborado para permitir a construção das seguintes dimensões:

- DimCliente
- DimProduto
- DimLoja
- DimFuncionario
- DimFornecedor
- DimTempo
- DimCategoria
- DimDepartamento

E das tabelas fato:

- FatoVendas
- FatoCompras
- FatoEstoque

---

# 11. Considerações Finais

O Modelo Lógico representa a estrutura relacional completa do banco de dados do projeto **Supermercado Leve Mais**, servindo como base para a implementação física no SQL Server.

Todas as entidades e relacionamentos foram definidos considerando boas práticas de modelagem, normalização e futura integração com o ambiente analítico (Data Warehouse).
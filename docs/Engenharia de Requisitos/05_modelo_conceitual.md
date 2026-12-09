
# Modelo Conceitual

| **Projeto** | Supermercado Leve Mais |
|-------------|------------------------|
| **Versão** | 2.0 |
| **Data** | Dezembro/2026 |
| **Autor** | Lívia |
| **Status** | Em desenvolvimento |

---

# Histórico de Versões

| Versão | Descrição |
|---------|-----------|
| 1.0 | Modelo conceitual inicial. |
| 2.0 | Revisão completa do domínio de negócio, inclusão de novas entidades e reorganização dos relacionamentos. |

---

# 1. Objetivo

Este documento apresenta o Modelo Conceitual do projeto **Supermercado Leve Mais**.

O modelo conceitual descreve as principais entidades do domínio de negócio e os relacionamentos existentes entre elas, sem considerar detalhes técnicos de implementação, como tipos de dados, índices ou estruturas físicas do banco de dados.

Seu objetivo é fornecer uma visão de alto nível que servirá de base para a construção do Modelo Lógico (DER) e do Modelo Físico.

---

# 2. Visão Geral do Domínio

O sistema foi dividido em cinco grandes áreas de negócio:

- Estrutura Organizacional;
- Localização;
- Cadastros Comerciais;
- Operações;
- Business Intelligence.

---

# 3. Entidades do Domínio

## 3.1 Estrutura Organizacional

- Loja
- Funcionário
- Cargo

---

## 3.2 Localização

- Estado
- Cidade
- Endereço

---

## 3.3 Cadastros Comerciais

- Cliente
- Departamento
- Categoria
- Fabricante
- Marca
- Fornecedor
- Unidade de Medida
- Produto
- Forma de Pagamento
- Promoção

---

## 3.4 Operações

- Compra
- ItemCompra
- Venda
- ItemVenda
- Estoque
- Movimentação de Estoque

---

# 4. Relacionamentos

## Estrutura Organizacional

- Uma loja possui diversos funcionários.
- Um funcionário ocupa um único cargo.
- Um cargo pode ser ocupado por vários funcionários.

---

## Localização

- Um estado possui várias cidades.
- Uma cidade possui vários endereços.
- Um endereço pode estar associado a uma loja, cliente ou fornecedor.

---

## Comercial

- Um departamento possui diversas categorias.
- Uma categoria possui diversos produtos.
- Um fabricante possui diversas marcas.
- Uma marca possui diversos produtos.
- Um fornecedor fornece diversos produtos.
- Um produto possui uma unidade de medida.

---

## Compras

- Um fornecedor realiza diversas compras.
- Uma compra possui vários itens.
- Cada item de compra representa um produto.

---

## Vendas

- Um cliente realiza diversas vendas.
- Uma venda é registrada por um funcionário.
- Uma venda ocorre em uma loja.
- Uma venda possui vários itens.
- Cada item representa um produto.
- Uma venda utiliza uma forma de pagamento.

---

## Estoque

- Cada loja possui seu próprio estoque.
- Um produto pode existir em diversas lojas.
- Toda movimentação de estoque referencia um produto.
- Toda movimentação de estoque referencia uma loja.

---

## Promoções

- Uma promoção pode ser aplicada a vários produtos ao longo de sua vigência.
- Um produto pode participar de diferentes promoções em períodos distintos.

---

# 5. Cardinalidades

| Relacionamento | Cardinalidade |
|----------------|---------------|
| Estado → Cidade | 1:N |
| Cidade → Endereço | 1:N |
| Loja → Funcionário | 1:N |
| Cargo → Funcionário | 1:N |
| Departamento → Categoria | 1:N |
| Categoria → Produto | 1:N |
| Fabricante → Marca | 1:N |
| Marca → Produto | 1:N |
| Fornecedor → Produto | 1:N |
| Unidade de Medida → Produto | 1:N |
| Cliente → Venda | 1:N |
| Funcionário → Venda | 1:N |
| Loja → Venda | 1:N |
| Venda → ItemVenda | 1:N |
| Produto → ItemVenda | 1:N |
| Fornecedor → Compra | 1:N |
| Compra → ItemCompra | 1:N |
| Produto → ItemCompra | 1:N |
| Loja → Estoque | 1:N |
| Produto → Estoque | 1:N |
| Loja → Movimentação de Estoque | 1:N |
| Produto → Movimentação de Estoque | 1:N |

---

# 6. Diagrama Conceitual

```mermaid
erDiagram

ESTADO ||--o{ CIDADE : possui

CIDADE ||--o{ ENDERECO : possui

ENDERECO ||--o{ CLIENTE : endereco

ENDERECO ||--o{ FORNECEDOR : endereco

ENDERECO ||--o{ LOJA : endereco

CARGO ||--o{ FUNCIONARIO : ocupa

LOJA ||--o{ FUNCIONARIO : possui

DEPARTAMENTO ||--o{ CATEGORIA : contem

CATEGORIA ||--o{ PRODUTO : classifica

FABRICANTE ||--o{ MARCA : possui

MARCA ||--o{ PRODUTO : identifica

FORNECEDOR ||--o{ PRODUTO : fornece

UNIDADE_MEDIDA ||--o{ PRODUTO : utiliza

FORNECEDOR ||--o{ COMPRA : recebe

COMPRA ||--|{ ITEM_COMPRA : possui

PRODUTO ||--o{ ITEM_COMPRA : comprado

CLIENTE ||--o{ VENDA : realiza

FUNCIONARIO ||--o{ VENDA : registra

LOJA ||--o{ VENDA : realiza

FORMA_PAGAMENTO ||--o{ VENDA : utilizada

VENDA ||--|{ ITEM_VENDA : possui

PRODUTO ||--o{ ITEM_VENDA : vendido

LOJA ||--o{ ESTOQUE : controla

PRODUTO ||--o{ ESTOQUE : armazenado

LOJA ||--o{ MOVIMENTACAO_ESTOQUE : registra

PRODUTO ||--o{ MOVIMENTACAO_ESTOQUE : movimenta

PROMOCAO }o--o{ PRODUTO : aplica
```

---

# 7. Premissas de Modelagem

Durante a modelagem conceitual foram adotadas as seguintes premissas:

- Cada produto pertence a apenas uma categoria.
- Cada categoria pertence a apenas um departamento.
- Cada marca pertence a um único fabricante.
- Cada funcionário pertence a uma única loja.
- Cada funcionário ocupa apenas um cargo.
- O estoque é controlado individualmente por loja.
- Produtos podem participar de diferentes promoções ao longo do tempo.
- Toda venda deverá possuir pelo menos um item.
- Toda compra deverá possuir pelo menos um item.
- Toda movimentação de estoque deverá permanecer registrada para fins de auditoria.

---

# 8. Considerações para Business Intelligence

A modelagem foi elaborada considerando sua futura utilização em um Data Warehouse.

As entidades operacionais servirão de origem para a construção das dimensões e tabelas fato, permitindo análises por:

- Produto;
- Categoria;
- Departamento;
- Fabricante;
- Marca;
- Fornecedor;
- Loja;
- Cidade;
- Estado;
- Cliente;
- Funcionário;
- Tempo.

---

# 9. Próximas Etapas

A partir deste modelo serão elaborados:

- Dicionário de Dados;
- Modelo Lógico (DER);
- Modelo Físico;
- Banco de Dados OLTP;
- Modelo Dimensional (Star Schema).

---

# Considerações Finais

O Modelo Conceitual representa a visão de negócio do sistema e estabelece a estrutura fundamental sobre a qual serão desenvolvidos o banco de dados relacional e o ambiente analítico.

Sua principal função é garantir que todas as entidades e relacionamentos necessários ao funcionamento do Supermercado Leve Mais estejam devidamente identificados antes do início da implementação técnica.

# Modelo Conceitual

## 1. Objetivo

Este documento apresenta o Modelo Conceitual do projeto **Supermercado Leve Mais**.

O objetivo do modelo conceitual é representar as entidades do domínio de negócio, seus atributos principais e os relacionamentos existentes entre elas, sem considerar aspectos físicos de implementação, como tipos de dados, índices ou restrições do banco de dados.

Este modelo servirá como base para a elaboração do Modelo Lógico (DER) e, posteriormente, do Modelo Físico no SQL Server.

---

# 2. Entidades do Domínio

Após o levantamento de requisitos, foram identificadas as seguintes entidades principais.

| Entidade | Descrição |
|-----------|-----------|
| Cliente | Pessoa responsável pelas compras realizadas no supermercado. |
| Funcionário | Colaborador responsável pelas operações da loja. |
| Loja | Unidade física da rede Leve Mais. |
| Categoria | Classificação dos produtos comercializados. |
| Marca | Fabricante ou marca comercial do produto. |
| Fornecedor | Empresa responsável pelo fornecimento dos produtos. |
| Produto | Item comercializado pelo supermercado. |
| Compra | Registro das compras realizadas junto aos fornecedores. |
| ItemCompra | Produtos pertencentes a uma compra. |
| Venda | Registro das vendas realizadas aos clientes. |
| ItemVenda | Produtos vendidos em uma venda. |
| Estoque | Quantidade disponível de cada produto em cada loja. |
| Movimentação de Estoque | Histórico de entradas e saídas de produtos. |
| Forma de Pagamento | Meio utilizado pelo cliente para pagamento da compra. |

---

# 3. Relacionamentos

Os principais relacionamentos identificados são:

- Um cliente pode realizar várias vendas.
- Uma venda pertence a apenas um cliente.
- Uma venda é registrada por um funcionário.
- Um funcionário pode registrar diversas vendas.
- Uma venda ocorre em apenas uma loja.
- Uma loja realiza diversas vendas.
- Uma venda possui um ou mais itens.
- Um item de venda referencia exatamente um produto.
- Um produto pertence a uma categoria.
- Uma categoria possui diversos produtos.
- Um produto pertence a uma marca.
- Uma marca possui diversos produtos.
- Um fornecedor fornece diversos produtos.
- Um produto possui um fornecedor principal.
- Uma compra é realizada para um fornecedor.
- Uma compra possui vários itens.
- Cada item de compra referencia um produto.
- Cada loja possui controle próprio de estoque.
- Um produto pode existir no estoque de diversas lojas.
- Toda movimentação de estoque está vinculada a um produto e a uma loja.

---

# 4. Cardinalidades

| Relacionamento | Cardinalidade |
|----------------|---------------|
| Cliente → Venda | 1:N |
| Funcionário → Venda | 1:N |
| Loja → Venda | 1:N |
| Venda → ItemVenda | 1:N |
| Produto → ItemVenda | 1:N |
| Categoria → Produto | 1:N |
| Marca → Produto | 1:N |
| Fornecedor → Produto | 1:N |
| Fornecedor → Compra | 1:N |
| Compra → ItemCompra | 1:N |
| Produto → ItemCompra | 1:N |
| Loja → Estoque | 1:N |
| Produto → Estoque | 1:N |
| Produto → MovimentaçãoEstoque | 1:N |
| Loja → MovimentaçãoEstoque | 1:N |

---

# 5. Diagrama Conceitual

```mermaid
erDiagram

CLIENTE ||--o{ VENDA : realiza

FUNCIONARIO ||--o{ VENDA : registra

LOJA ||--o{ VENDA : realiza

VENDA ||--|{ ITEM_VENDA : possui

PRODUTO ||--o{ ITEM_VENDA : vendido

CATEGORIA ||--o{ PRODUTO : classifica

MARCA ||--o{ PRODUTO : identifica

FORNECEDOR ||--o{ PRODUTO : fornece

FORNECEDOR ||--o{ COMPRA : recebe

COMPRA ||--|{ ITEM_COMPRA : possui

PRODUTO ||--o{ ITEM_COMPRA : comprado

LOJA ||--o{ ESTOQUE : possui

PRODUTO ||--o{ ESTOQUE : controla

LOJA ||--o{ MOVIMENTACAO_ESTOQUE : registra

PRODUTO ||--o{ MOVIMENTACAO_ESTOQUE : movimenta

FORMA_PAGAMENTO ||--o{ VENDA : utilizada
```

---

# 6. Premissas de Modelagem

Durante a elaboração do modelo conceitual foram adotadas as seguintes premissas:

- Cada produto pertence a apenas uma categoria.
- Cada produto possui apenas uma marca.
- Cada produto possui um fornecedor principal.
- Uma venda pode conter vários produtos.
- Um produto pode aparecer em diversas vendas.
- O estoque será controlado por loja.
- Toda movimentação de estoque deverá possuir histórico.
- Uma venda deverá possuir obrigatoriamente uma forma de pagamento.

---

# 7. Considerações

O Modelo Conceitual representa a visão de negócio do sistema, sem detalhes técnicos de implementação.

Na próxima etapa, esse modelo será refinado para um **Modelo Lógico (DER)**, no qual serão definidos:

- Chaves Primárias (PK);
- Chaves Estrangeiras (FK);
- Atributos de cada entidade;
- Relacionamentos detalhados;
- Normalização;
- Estrutura que será implementada no SQL Server.
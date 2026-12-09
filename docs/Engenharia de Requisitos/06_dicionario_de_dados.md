
# Dicionário de Dados

## 1. Objetivo

O Dicionário de Dados tem como objetivo documentar todas as entidades e atributos do sistema **Supermercado Leve Mais**, estabelecendo uma linguagem única entre analistas, desenvolvedores e usuários de negócio.

Este documento servirá como referência para:

- Modelagem Lógica (DER);
- Modelagem Física;
- Desenvolvimento do banco de dados;
- Construção do Data Warehouse;
- Desenvolvimento das consultas SQL.

---

# 2. Convenções

Durante o projeto serão adotadas as seguintes convenções.

## Nomenclatura

- Tabelas no singular.
- Nomes em português.
- Chaves primárias iniciando por **id_**.
- Chaves estrangeiras utilizando o mesmo nome da PK correspondente.

Exemplo:

```text
Cliente
Produto
Venda
```

---

## Convenção de Colunas

```text
id_cliente

nome

data_cadastro

valor_total

status
```

---

## Status

Sempre que possível será utilizado o campo:

```text
status
```

Valores:

- Ativo
- Inativo

---

# 3. Entidade Cliente

## Descrição

Armazena os clientes cadastrados no supermercado.

| Atributo | Descrição |
|-----------|-----------|
| id_cliente | Identificador único do cliente. |
| nome | Nome completo. |
| cpf | Documento do cliente. |
| data_nascimento | Data de nascimento. |
| telefone | Telefone principal. |
| email | Endereço eletrônico. |
| data_cadastro | Data do cadastro. |
| status | Situação do cliente. |

---

# 4. Entidade Funcionário

## Descrição

Armazena os colaboradores do supermercado.

| Atributo | Descrição |
|-----------|-----------|
| id_funcionario | Identificador do funcionário. |
| id_loja | Loja em que trabalha. |
| nome | Nome completo. |
| cargo | Cargo exercido. |
| salario | Salário base. |
| data_admissao | Data de admissão. |
| status | Situação do funcionário. |

---

# 5. Entidade Loja

## Descrição

Representa cada unidade da rede.

| Atributo | Descrição |
|-----------|-----------|
| id_loja | Identificador da loja. |
| nome | Nome da loja. |
| cidade | Cidade. |
| estado | Estado. |
| data_abertura | Data de inauguração. |
| status | Situação da loja. |

---

# 6. Entidade Categoria

| Atributo | Descrição |
|-----------|-----------|
| id_categoria | Identificador da categoria. |
| nome | Nome da categoria. |
| descricao | Descrição da categoria. |

---

# 7. Entidade Marca

| Atributo | Descrição |
|-----------|-----------|
| id_marca | Identificador da marca. |
| nome | Nome da marca. |

---

# 8. Entidade Fornecedor

| Atributo | Descrição |
|-----------|-----------|
| id_fornecedor | Identificador do fornecedor. |
| razao_social | Razão social. |
| nome_fantasia | Nome fantasia. |
| cnpj | CNPJ. |
| telefone | Contato. |
| email | Email. |
| cidade | Cidade. |
| estado | Estado. |
| status | Situação. |

---

# 9. Entidade Produto

| Atributo | Descrição |
|-----------|-----------|
| id_produto | Identificador do produto. |
| id_categoria | Categoria. |
| id_marca | Marca. |
| id_fornecedor | Fornecedor principal. |
| nome | Nome do produto. |
| codigo_barras | Código EAN. |
| unidade_medida | Unidade de venda. |
| custo | Valor de compra. |
| preco_venda | Valor de venda. |
| estoque_minimo | Estoque mínimo. |
| status | Situação do produto. |

---

# 10. Entidade Compra

| Atributo | Descrição |
|-----------|-----------|
| id_compra | Identificador da compra. |
| id_fornecedor | Fornecedor. |
| data_compra | Data da compra. |
| valor_total | Valor total. |
| status | Situação da compra. |

---

# 11. Entidade ItemCompra

| Atributo | Descrição |
|-----------|-----------|
| id_item_compra | Identificador. |
| id_compra | Compra relacionada. |
| id_produto | Produto comprado. |
| quantidade | Quantidade. |
| valor_unitario | Valor unitário. |

---

# 12. Entidade Venda

| Atributo | Descrição |
|-----------|-----------|
| id_venda | Identificador. |
| id_cliente | Cliente. |
| id_funcionario | Funcionário responsável. |
| id_loja | Loja. |
| id_forma_pagamento | Forma de pagamento. |
| data_venda | Data e hora da venda. |
| desconto | Valor total de desconto. |
| valor_total | Valor final da venda. |

---

# 13. Entidade ItemVenda

| Atributo | Descrição |
|-----------|-----------|
| id_item_venda | Identificador. |
| id_venda | Venda. |
| id_produto | Produto. |
| quantidade | Quantidade vendida. |
| valor_unitario | Valor unitário. |
| desconto | Desconto aplicado ao item. |

---

# 14. Entidade Estoque

| Atributo | Descrição |
|-----------|-----------|
| id_estoque | Identificador. |
| id_loja | Loja. |
| id_produto | Produto. |
| quantidade_atual | Saldo disponível. |
| estoque_minimo | Estoque mínimo. |

---

# 15. Entidade Movimentação de Estoque

| Atributo | Descrição |
|-----------|-----------|
| id_movimentacao | Identificador. |
| id_produto | Produto. |
| id_loja | Loja. |
| tipo_movimentacao | Entrada ou Saída. |
| quantidade | Quantidade movimentada. |
| data_movimentacao | Data da movimentação. |
| observacao | Motivo da movimentação. |

---

# 16. Entidade Forma de Pagamento

| Atributo | Descrição |
|-----------|-----------|
| id_forma_pagamento | Identificador. |
| descricao | Nome da forma de pagamento. |

---

# 17. Considerações

Este documento define o significado de cada entidade e atributo do sistema.

Ele será utilizado como referência para a elaboração do **Diagrama Entidade-Relacionamento (DER)** e para a implementação física do banco de dados no SQL Server.
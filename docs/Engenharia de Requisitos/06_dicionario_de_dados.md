
# Dicionário de Dados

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
| 1.0 | Documento inicial. |
| 2.0 | Revisão completa das entidades, padronização da nomenclatura e inclusão das novas entidades do domínio. |

---

# 1. Objetivo

Este documento define todas as entidades que compõem o banco de dados do **Supermercado Leve Mais**, descrevendo seu propósito no domínio do negócio e os atributos que serão utilizados na implementação física.

O dicionário de dados é a principal referência para a construção do Modelo Lógico (DER) e do Modelo Físico no SQL Server.

---

# 2. Convenções

## Nomenclatura

Serão adotadas as seguintes convenções:

- Tabelas no singular.
- Nomes em português.
- Snake_case para nomes compostos.
- Chaves primárias iniciadas por `id_`.
- Chaves estrangeiras utilizando o mesmo nome da chave primária referenciada.

### Exemplo

```text
id_cliente

id_produto

data_cadastro

valor_total
```

---

# 3. Estrutura das Entidades

## 3.1 Estado

### Objetivo

Armazenar os estados brasileiros utilizados pelo sistema.

### Relacionamentos

- Um Estado possui várias Cidades.

| Atributo | Descrição |
|-----------|-----------|
| id_estado | Identificador do estado. |
| nome | Nome do estado. |
| sigla | Sigla da UF. |

---

## 3.2 Cidade

### Objetivo

Representar as cidades onde existem clientes, fornecedores e lojas.

### Relacionamentos

- Pertence a um Estado.
- Possui vários Endereços.

| Atributo | Descrição |
|-----------|-----------|
| id_cidade | Identificador da cidade. |
| id_estado | Estado ao qual pertence. |
| nome | Nome da cidade. |

---

## 3.3 Endereço

### Objetivo

Centralizar os endereços utilizados pelo sistema.

### Relacionamentos

- Pertence a uma Cidade.
- Pode ser utilizado por Clientes, Fornecedores e Lojas.

| Atributo | Descrição |
|-----------|-----------|
| id_endereco | Identificador. |
| id_cidade | Cidade. |
| logradouro | Rua ou avenida. |
| numero | Número. |
| bairro | Bairro. |
| cep | Código postal. |
| complemento | Informação complementar. |

---

## 3.4 Loja

### Objetivo

Representar cada unidade da rede.

| Atributo | Descrição |
|-----------|-----------|
| id_loja | Identificador. |
| id_endereco | Endereço da loja. |
| nome | Nome da unidade. |
| data_abertura | Data de inauguração. |
| status | Situação da loja. |

---

## 3.5 Cargo

### Objetivo

Padronizar os cargos existentes na empresa.

| Atributo | Descrição |
|-----------|-----------|
| id_cargo | Identificador. |
| nome | Nome do cargo. |
| descricao | Descrição do cargo. |

---

## 3.6 Funcionário

### Objetivo

Registrar os colaboradores da empresa.

| Atributo | Descrição |
|-----------|-----------|
| id_funcionario | Identificador. |
| id_loja | Loja. |
| id_cargo | Cargo. |
| nome | Nome completo. |
| cpf | CPF. |
| salario | Salário base. |
| data_admissao | Data de admissão. |
| status | Situação. |

---

## 3.7 Cliente

| Atributo | Descrição |
|-----------|-----------|
| id_cliente | Identificador. |
| id_endereco | Endereço. |
| nome | Nome completo. |
| cpf | Documento. |
| data_nascimento | Data de nascimento. |
| telefone | Contato. |
| email | E-mail. |
| data_cadastro | Data de cadastro. |
| status | Situação. |

---

## 3.8 Departamento

| Atributo | Descrição |
|-----------|-----------|
| id_departamento | Identificador. |
| nome | Nome do departamento. |
| descricao | Descrição. |

---

## 3.9 Categoria

| Atributo | Descrição |
|-----------|-----------|
| id_categoria | Identificador. |
| id_departamento | Departamento. |
| nome | Nome da categoria. |
| descricao | Descrição. |

---

## 3.10 Fabricante

| Atributo | Descrição |
|-----------|-----------|
| id_fabricante | Identificador. |
| nome | Nome do fabricante. |
| cnpj | CNPJ (quando aplicável). |

---

## 3.11 Marca

| Atributo | Descrição |
|-----------|-----------|
| id_marca | Identificador. |
| id_fabricante | Fabricante. |
| nome | Nome da marca. |

---

## 3.12 Unidade de Medida

| Atributo | Descrição |
|-----------|-----------|
| id_unidade_medida | Identificador. |
| sigla | Ex.: UN, KG, LT. |
| descricao | Nome por extenso. |

---

## 3.13 Fornecedor

| Atributo | Descrição |
|-----------|-----------|
| id_fornecedor | Identificador. |
| id_endereco | Endereço. |
| razao_social | Razão social. |
| nome_fantasia | Nome fantasia. |
| cnpj | CNPJ. |
| telefone | Contato. |
| email | E-mail. |
| status | Situação. |

---

## 3.14 Produto

| Atributo | Descrição |
|-----------|-----------|
| id_produto | Identificador. |
| id_categoria | Categoria. |
| id_marca | Marca. |
| id_fornecedor | Fornecedor principal. |
| id_unidade_medida | Unidade de medida. |
| nome | Nome do produto. |
| codigo_barras | Código EAN. |
| custo | Valor de custo. |
| preco_venda | Valor de venda. |
| estoque_minimo | Estoque mínimo. |
| status | Situação. |

---

## 3.15 Promoção

| Atributo | Descrição |
|-----------|-----------|
| id_promocao | Identificador. |
| nome | Nome da promoção. |
| data_inicio | Início da vigência. |
| data_fim | Fim da vigência. |
| tipo_desconto | Percentual ou valor fixo. |
| status | Situação. |

---

## 3.16 Produto_Promoção

### Entidade Associativa

Responsável por relacionar produtos e promoções.

| Atributo | Descrição |
|-----------|-----------|
| id_produto_promocao | Identificador. |
| id_produto | Produto participante. |
| id_promocao | Promoção vinculada. |
| desconto | Valor ou percentual aplicado. |

---

## 3.17 Compra

| Atributo | Descrição |
|-----------|-----------|
| id_compra | Identificador. |
| id_fornecedor | Fornecedor. |
| data_compra | Data. |
| valor_total | Valor total. |
| status | Situação. |

---

## 3.18 Item_Compra

| Atributo | Descrição |
|-----------|-----------|
| id_item_compra | Identificador. |
| id_compra | Compra. |
| id_produto | Produto. |
| quantidade | Quantidade. |
| valor_unitario | Valor unitário. |

---

## 3.19 Forma de Pagamento

| Atributo | Descrição |
|-----------|-----------|
| id_forma_pagamento | Identificador. |
| descricao | Nome da forma de pagamento. |

---

## 3.20 Venda

| Atributo | Descrição |
|-----------|-----------|
| id_venda | Identificador. |
| id_cliente | Cliente. |
| id_funcionario | Funcionário responsável. |
| id_loja | Loja. |
| id_forma_pagamento | Forma de pagamento. |
| data_venda | Data e hora. |
| desconto | Valor total de descontos. |
| valor_total | Valor final. |

---

## 3.21 Item_Venda

| Atributo | Descrição |
|-----------|-----------|
| id_item_venda | Identificador. |
| id_venda | Venda. |
| id_produto | Produto. |
| quantidade | Quantidade. |
| valor_unitario | Valor unitário. |
| desconto | Desconto aplicado ao item. |

---

## 3.22 Estoque

| Atributo | Descrição |
|-----------|-----------|
| id_estoque | Identificador. |
| id_loja | Loja. |
| id_produto | Produto. |
| quantidade_atual | Saldo disponível. |
| estoque_minimo | Quantidade mínima recomendada. |

---

## 3.23 Movimentação_Estoque

| Atributo | Descrição |
|-----------|-----------|
| id_movimentacao | Identificador. |
| id_produto | Produto. |
| id_loja | Loja. |
| tipo_movimentacao | Entrada ou saída. |
| quantidade | Quantidade movimentada. |
| data_movimentacao | Data da operação. |
| observacao | Motivo da movimentação. |

---

# 4. Considerações Gerais

Todas as entidades foram definidas visando:

- Normalização até a Terceira Forma Normal (3FN);
- Integridade referencial;
- Facilidade de manutenção;
- Suporte à construção do Data Warehouse;
- Flexibilidade para futuras evoluções do sistema.

---

# 5. Próximas Etapas

Este documento servirá de base para:

- Modelo Lógico (DER);
- Modelo Físico;
- Scripts SQL;
- Construção do Banco OLTP.
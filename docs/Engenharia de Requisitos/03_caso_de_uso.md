
# Casos de Uso

## 1. Objetivo

Este documento descreve os principais casos de uso do sistema **Supermercado Leve Mais**, identificando os atores envolvidos e as interações com o sistema.

Os casos de uso servem como base para:

- Modelagem do banco de dados;
- Desenvolvimento das funcionalidades;
- Identificação das regras de negócio;
- Construção dos processos ETL;
- Definição dos indicadores analíticos.

---

# 2. Atores

| Ator | Descrição |
|-------|-----------|
| Caixa | Responsável por registrar as vendas aos clientes. |
| Estoquista | Controla a entrada, saída e movimentação dos produtos. |
| Comprador | Realiza pedidos de compra aos fornecedores. |
| Gerente | Gerencia cadastros, acompanha indicadores e supervisiona as operações. |
| Analista de BI | Consulta o Data Warehouse para geração de indicadores e dashboards. |

---

# 3. Diagrama Geral dos Casos de Uso

```text
                   +----------------------+
                   |     Gerente         |
                   +----------+----------+
                              |
          +-------------------+-------------------+
          |                   |                   |
          v                   v                   v
   Cadastrar Produto   Cadastrar Cliente   Consultar Indicadores

+-------------+                          +----------------+
| Comprador   |                          | Analista BI    |
+------+------+
       |                                   |
       v                                   v
Registrar Compra                 Consultar Data Warehouse

+-------------+
| Estoquista  |
+------+------+
       |
       v
Movimentar Estoque

+-------------+
| Caixa       |
+------+------+
       |
       v
Registrar Venda
```

---

# 4. Casos de Uso

## UC001 – Cadastrar Cliente

### Objetivo

Permitir o cadastro de novos clientes.

### Atores

- Gerente

### Fluxo Principal

1. Informar os dados do cliente.
2. Validar CPF.
3. Verificar duplicidade.
4. Salvar cadastro.
5. Confirmar operação.

### Regras de Negócio

- CPF deve ser único.
- Cliente inicia como ativo.

---

## UC002 – Cadastrar Produto

### Objetivo

Cadastrar novos produtos.

### Atores

- Gerente

### Fluxo Principal

1. Informar nome.
2. Selecionar categoria.
3. Selecionar marca.
4. Selecionar fornecedor.
5. Informar preço.
6. Salvar.

### Regras

- Produto deve possuir categoria.
- Produto deve possuir fornecedor.

---

## UC003 – Registrar Compra

### Objetivo

Registrar a compra de mercadorias.

### Atores

- Comprador

### Fluxo Principal

1. Selecionar fornecedor.
2. Informar produtos.
3. Informar quantidades.
4. Informar valores.
5. Confirmar compra.
6. Atualizar estoque.

### Pós-condições

- Estoque atualizado.
- Compra registrada.

---

## UC004 – Registrar Venda

### Objetivo

Registrar uma venda para um cliente.

### Atores

- Caixa

### Fluxo Principal

1. Identificar cliente (opcional).
2. Informar produtos.
3. Calcular total.
4. Aplicar desconto (quando permitido).
5. Selecionar forma de pagamento.
6. Finalizar venda.
7. Atualizar estoque.

### Fluxo Alternativo

- Produto sem estoque.

### Resultado Esperado

Venda registrada.

---

## UC005 – Movimentar Estoque

### Objetivo

Registrar entradas e saídas de produtos.

### Atores

- Estoquista

### Fluxo Principal

1. Selecionar produto.
2. Informar tipo da movimentação.
3. Informar quantidade.
4. Confirmar.

### Resultado

Histórico registrado.

---

## UC006 – Consultar Estoque

### Objetivo

Consultar saldo disponível.

### Atores

- Estoquista
- Gerente

### Fluxo Principal

1. Pesquisar produto.
2. Visualizar saldo.
3. Visualizar estoque mínimo.

---

## UC007 – Consultar Indicadores

### Objetivo

Visualizar indicadores estratégicos.

### Atores

- Gerente
- Analista de BI

### Indicadores

- Receita
- Lucro
- Ticket Médio
- Produtos mais vendidos
- Clientes mais rentáveis
- Ranking de lojas
- Ranking de funcionários

---

# 5. Matriz de Casos de Uso

| Caso de Uso | Ator Principal | Módulo |
|--------------|----------------|--------|
| UC001 | Gerente | Clientes |
| UC002 | Gerente | Produtos |
| UC003 | Comprador | Compras |
| UC004 | Caixa | Vendas |
| UC005 | Estoquista | Estoque |
| UC006 | Estoquista | Estoque |
| UC007 | Gerente / Analista BI | Business Intelligence |

---

# 6. Considerações

Os casos de uso apresentados representam as principais operações do sistema.

Nas próximas etapas, eles servirão de base para:

- Identificação das entidades;
- Definição dos relacionamentos;
- Modelagem Conceitual;
- Modelagem Lógica (DER);
- Desenvolvimento do banco de dados relacional;
- Construção do Data Warehouse.

# Casos de Uso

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
| 2.0 | Revisão completa dos casos de uso, inclusão de novos atores e rastreabilidade com os requisitos funcionais. |

---

# 1. Objetivo

Este documento descreve os principais casos de uso do sistema **Supermercado Leve Mais**, apresentando as interações entre os usuários e o sistema.

Seu objetivo é detalhar os processos de negócio que serão suportados pelo banco de dados e servir como base para a modelagem conceitual, lógica e física do projeto.

---

# 2. Atores

| Ator | Responsabilidade |
|------|------------------|
| Gerente | Gerenciar cadastros e acompanhar indicadores. |
| Comprador | Registrar compras junto aos fornecedores. |
| Caixa | Registrar vendas aos clientes. |
| Estoquista | Controlar entradas e saídas do estoque. |
| Analista de BI | Consultar indicadores e dashboards. |

---

# 3. Diagrama Geral de Casos de Uso

```mermaid
flowchart LR

Gerente --> UC01
Gerente --> UC02
Gerente --> UC03
Gerente --> UC04

Comprador --> UC05

Caixa --> UC06
Caixa --> UC07

Estoquista --> UC08
Estoquista --> UC09

AnalistaBI --> UC10

UC01[Cadastrar Cadastros]
UC02[Gerenciar Produtos]
UC03[Gerenciar Funcionários]
UC04[Consultar Indicadores]

UC05[Registrar Compras]

UC06[Registrar Venda]
UC07[Aplicar Promoções]

UC08[Consultar Estoque]
UC09[Registrar Movimentação]

UC10[Consultar Dashboards]
```

---

# 4. Casos de Uso

---

# UC001 — Gerenciar Cadastros

**Atores:** Gerente

**Requisitos Relacionados:**

- RF001 ao RF018

## Objetivo

Permitir o gerenciamento dos cadastros básicos do sistema.

## Fluxo Principal

1. Selecionar o módulo desejado.
2. Informar os dados.
3. Validar as informações.
4. Salvar registro.
5. Confirmar operação.

## Pós-condição

Cadastro disponível para utilização em todo o sistema.

---

# UC002 — Gerenciar Produtos

**Atores:** Gerente

**Requisitos**

- RF008 até RF014

## Objetivo

Cadastrar e atualizar produtos comercializados pelo supermercado.

## Fluxo Principal

1. Selecionar categoria.
2. Selecionar fabricante.
3. Selecionar marca.
4. Selecionar fornecedor.
5. Selecionar unidade de medida.
6. Informar preço.
7. Salvar produto.

## Regras

- Produto deve possuir categoria.
- Produto deve possuir fornecedor principal.
- Produto deve possuir unidade de medida.

---

# UC003 — Gerenciar Funcionários

**Atores**

Gerente

**Requisitos**

RF005

RF006

RF007

## Fluxo

1. Cadastrar cargo.
2. Cadastrar funcionário.
3. Associar funcionário à loja.

---

# UC004 — Consultar Indicadores

**Atores**

Gerente

Analista de BI

**Objetivo**

Consultar indicadores estratégicos do supermercado.

## Indicadores

- Receita
- Lucro
- Ticket Médio
- Margem
- Produtos mais vendidos
- Estoque
- Ranking de lojas

---

# UC005 — Registrar Compra

**Atores**

Comprador

**Requisitos**

RF019

RF020

RF021

## Fluxo Principal

1. Selecionar fornecedor.
2. Informar produtos.
3. Informar quantidades.
4. Informar valores.
5. Confirmar compra.
6. Atualizar estoque.

## Pós-condição

Compra registrada.

Estoque atualizado.

---

# UC006 — Registrar Venda

**Atores**

Caixa

**Requisitos**

RF022

RF023

RF024

RF026

## Fluxo Principal

1. Identificar cliente.
2. Informar produtos.
3. Validar estoque.
4. Calcular total.
5. Selecionar forma de pagamento.
6. Finalizar venda.

## Fluxo Alternativo

Caso o estoque seja insuficiente:

- informar indisponibilidade;
- impedir conclusão da venda.

---

# UC007 — Aplicar Promoções

**Atores**

Caixa

**Requisitos**

RF025

RF030

RF031

RF032

## Fluxo Principal

1. Identificar promoção vigente.
2. Validar período.
3. Aplicar desconto.
4. Atualizar valor da venda.

---

# UC008 — Consultar Estoque

**Atores**

Estoquista

Gerente

## Requisitos

RF027

## Fluxo

1. Selecionar produto.
2. Consultar saldo.
3. Exibir estoque mínimo.
4. Exibir situação do estoque.

---

# UC009 — Registrar Movimentação

**Atores**

Estoquista

## Requisitos

RF028

RF029

## Fluxo

1. Informar produto.
2. Selecionar loja.
3. Informar tipo da movimentação.
4. Informar quantidade.
5. Registrar histórico.

---

# UC010 — Consultar Dashboards

**Atores**

Analista de BI

Gerente

## Requisitos

RF033

RF034

RF035

RF036

## Objetivo

Analisar o desempenho operacional e estratégico do supermercado.

## Dashboards

- Executivo
- Comercial
- Financeiro
- Clientes
- Estoque

---

# 5. Matriz de Casos de Uso

| Caso de Uso | Ator | Requisitos |
|--------------|-------|------------|
| UC001 | Gerente | RF001–RF018 |
| UC002 | Gerente | RF008–RF014 |
| UC003 | Gerente | RF005–RF007 |
| UC004 | Gerente / Analista BI | RF033–RF036 |
| UC005 | Comprador | RF019–RF021 |
| UC006 | Caixa | RF022–RF026 |
| UC007 | Caixa | RF025, RF030–RF032 |
| UC008 | Estoquista | RF027 |
| UC009 | Estoquista | RF028–RF029 |
| UC010 | Analista BI / Gerente | RF033–RF036 |

---

# 6. Pré-condições Gerais

Antes da execução dos casos de uso, o sistema deverá possuir:

- Lojas cadastradas;
- Funcionários cadastrados;
- Produtos cadastrados;
- Fornecedores cadastrados;
- Clientes cadastrados;
- Estoque inicial disponível.

---

# 7. Pós-condições Gerais

Após a execução dos casos de uso:

- Os dados deverão ser persistidos no banco de dados.
- As regras de negócio deverão ser respeitadas.
- As movimentações deverão permanecer disponíveis para consultas analíticas.
- As informações deverão estar aptas para os processos ETL.

---

# 8. Considerações Finais

Os casos de uso apresentados representam os principais processos de negócio do **Supermercado Leve Mais** e estabelecem a ligação entre os requisitos funcionais e a modelagem do banco de dados.

Esses processos servirão como referência para a elaboração das Histórias de Usuário, do Modelo Conceitual, do DER e das futuras implementações no SQL Server.
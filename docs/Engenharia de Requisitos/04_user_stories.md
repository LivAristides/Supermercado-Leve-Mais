
# Histórias de Usuário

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
| 2.0 | Revisão completa das histórias de usuário, organização por épicos, inclusão de Story Points, critérios de aceitação e priorização. |

---

# 1. Objetivo

Este documento descreve as funcionalidades do sistema sob a perspectiva dos usuários de negócio.

As histórias de usuário complementam os requisitos funcionais e servirão como base para o planejamento das entregas e para a validação das funcionalidades desenvolvidas.

---

# 2. Escala de Story Points

Será utilizada a sequência de Fibonacci para estimativa de esforço.

| Pontos | Complexidade |
|---------|--------------|
| 1 | Muito baixa |
| 2 | Baixa |
| 3 | Média |
| 5 | Média/Alta |
| 8 | Alta |
| 13 | Muito Alta |

---

# 3. Priorização (MoSCoW)

| Sigla | Significado |
|--------|-------------|
| Must | Obrigatório |
| Should | Importante |
| Could | Desejável |
| Won't | Fora da versão atual |

---

# Épico 1 — Cadastros

## US001 – Cadastrar Cliente

**Como** gerente

**Quero** cadastrar clientes

**Para** que eles possam realizar compras e participar das análises comerciais.

**Critérios de Aceitação**

- CPF deve ser único.
- Nome é obrigatório.
- Cliente inicia como ativo.

**Prioridade:** Must

**Story Points:** 3

---

## US002 – Cadastrar Funcionário

**Como** gerente

**Quero** cadastrar funcionários

**Para** controlar os responsáveis pelas vendas.

**Critérios de Aceitação**

- Funcionário deve possuir cargo.
- Funcionário deve estar vinculado a uma loja.

**Prioridade:** Must

**Story Points:** 3

---

## US003 – Cadastrar Produto

**Como** gerente

**Quero** cadastrar produtos

**Para** disponibilizá-los para venda.

**Critérios de Aceitação**

- Produto deve possuir categoria.
- Produto deve possuir fornecedor.
- Produto deve possuir marca.
- Produto deve possuir fabricante.
- Produto deve possuir unidade de medida.

**Prioridade:** Must

**Story Points:** 5

---

## US004 – Cadastrar Promoção

**Como** gerente

**Quero** cadastrar promoções

**Para** incentivar as vendas.

**Critérios de Aceitação**

- Deve possuir data de início.
- Deve possuir data de fim.
- Deve possuir percentual ou valor de desconto.

**Prioridade:** Should

**Story Points:** 5

---

# Épico 2 — Compras

## US005 – Registrar Compra

**Como** comprador

**Quero** registrar compras

**Para** abastecer o estoque da loja.

**Critérios de Aceitação**

- Compra deve possuir fornecedor.
- Compra deve possuir pelo menos um item.
- Estoque deve ser atualizado automaticamente.

**Prioridade:** Must

**Story Points:** 5

---

# Épico 3 — Vendas

## US006 – Registrar Venda

**Como** caixa

**Quero** registrar vendas

**Para** concluir o atendimento ao cliente.

**Critérios de Aceitação**

- Venda deve possuir ao menos um item.
- Estoque deve ser atualizado.
- Valor total deve ser calculado automaticamente.
- Deve ser registrada a forma de pagamento.

**Prioridade:** Must

**Story Points:** 8

---

## US007 – Aplicar Promoção

**Como** caixa

**Quero** aplicar promoções válidas

**Para** conceder descontos aos clientes.

**Critérios de Aceitação**

- Promoção deve estar vigente.
- O desconto deve ser aplicado automaticamente.

**Prioridade:** Should

**Story Points:** 5

---

# Épico 4 — Estoque

## US008 – Consultar Estoque

**Como** estoquista

**Quero** consultar o estoque

**Para** controlar a disponibilidade dos produtos.

**Critérios de Aceitação**

- Exibir saldo atual.
- Informar estoque mínimo.
- Destacar produtos críticos.

**Prioridade:** Must

**Story Points:** 3

---

## US009 – Registrar Movimentação de Estoque

**Como** estoquista

**Quero** registrar entradas e saídas

**Para** manter o histórico de movimentações.

**Critérios de Aceitação**

- Toda movimentação deve possuir data.
- Deve ser informado o tipo da movimentação.
- O saldo deve ser atualizado.

**Prioridade:** Must

**Story Points:** 5

---

# Épico 5 — Business Intelligence

## US010 – Consultar Dashboard Executivo

**Como** gerente

**Quero** visualizar indicadores estratégicos

**Para** apoiar a tomada de decisão.

**Critérios de Aceitação**

O dashboard deverá apresentar:

- Receita Total;
- Lucro;
- Ticket Médio;
- Margem;
- Evolução das Vendas;
- Ranking de Lojas.

**Prioridade:** Must

**Story Points:** 8

---

## US011 – Consultar Dashboard Comercial

**Como** analista de BI

**Quero** analisar o desempenho comercial

**Para** identificar oportunidades de melhoria.

**Critérios de Aceitação**

O dashboard deverá permitir análises por:

- Produto;
- Categoria;
- Departamento;
- Marca;
- Fabricante;
- Fornecedor.

**Prioridade:** Should

**Story Points:** 8

---

## US012 – Consultar Dashboard de Estoque

**Como** gerente

**Quero** acompanhar o estoque

**Para** reduzir perdas e rupturas.

**Critérios de Aceitação**

- Produtos críticos.
- Giro de estoque.
- Estoque por loja.
- Estoque por departamento.

**Prioridade:** Should

**Story Points:** 5

---

# 4. Backlog Inicial do Produto

| ID | História | Épico | Prioridade | Story Points |
|----|----------|--------|------------|---------------|
| US001 | Cadastrar Cliente | Cadastros | Must | 3 |
| US002 | Cadastrar Funcionário | Cadastros | Must | 3 |
| US003 | Cadastrar Produto | Cadastros | Must | 5 |
| US004 | Cadastrar Promoção | Cadastros | Should | 5 |
| US005 | Registrar Compra | Compras | Must | 5 |
| US006 | Registrar Venda | Vendas | Must | 8 |
| US007 | Aplicar Promoção | Vendas | Should | 5 |
| US008 | Consultar Estoque | Estoque | Must | 3 |
| US009 | Registrar Movimentação | Estoque | Must | 5 |
| US010 | Dashboard Executivo | BI | Must | 8 |
| US011 | Dashboard Comercial | BI | Should | 8 |
| US012 | Dashboard Estoque | BI | Should | 5 |

---

# 5. Definição de Pronto (Definition of Done)

Uma história será considerada concluída quando:

- Atender aos requisitos funcionais;
- Respeitar as regras de negócio;
- Estiver implementada no banco de dados;
- Estiver documentada;
- Possuir consultas SQL para validação;
- Estiver disponível para consumo pelo processo ETL;
- Puder ser utilizada nos dashboards do Power BI.

---

# 6. Critérios Gerais de Aceitação

Todas as funcionalidades deverão:

- Garantir integridade dos dados.
- Respeitar as chaves estrangeiras.
- Manter histórico das operações quando aplicável.
- Permitir análises históricas.
- Ser compatíveis com o modelo dimensional do Data Warehouse.

---

# 7. Considerações Finais

As histórias de usuário representam a visão funcional do sistema sob a perspectiva dos usuários de negócio e estabelecem a ligação entre os requisitos, os casos de uso e a futura implementação técnica.

Este documento também servirá como referência para o planejamento das entregas, construção do banco de dados e desenvolvimento dos dashboards analíticos.
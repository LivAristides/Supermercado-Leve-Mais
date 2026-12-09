
# Histórias de Usuário

## 1. Objetivo

Este documento apresenta as Histórias de Usuário do projeto **Supermercado Leve Mais**, descrevendo as necessidades dos usuários do sistema sob a perspectiva de negócio.

As histórias seguem o padrão:

> **Como** *[tipo de usuário]*, **quero** *[funcionalidade]*, **para** *[benefício]*.

Cada história possui critérios de aceitação que servirão como referência para validação das funcionalidades durante o desenvolvimento.

---

# 2. Histórias de Usuário

## Épico 1 — Gestão de Clientes

### US001 — Cadastrar Cliente

**Como** gerente,

**Quero** cadastrar novos clientes,

**Para** que eles possam realizar compras e participar de programas de fidelidade.

### Critérios de Aceitação

- O CPF deve ser único.
- O nome é obrigatório.
- O cliente inicia como ativo.
- O sistema deve informar quando o cadastro for concluído.

---

### US002 — Atualizar Cliente

**Como** gerente,

**Quero** atualizar os dados dos clientes,

**Para** manter as informações sempre corretas.

### Critérios de Aceitação

- Apenas clientes existentes podem ser alterados.
- O CPF não poderá ser duplicado.
- Todas as alterações deverão ser persistidas no banco.

---

# Épico 2 — Gestão de Produtos

### US003 — Cadastrar Produto

**Como** gerente,

**Quero** cadastrar novos produtos,

**Para** disponibilizá-los para venda.

### Critérios de Aceitação

- Todo produto deve possuir categoria.
- Todo produto deve possuir fornecedor principal.
- O preço de venda deve ser maior que zero.
- O produto inicia como ativo.

---

### US004 — Atualizar Produto

**Como** gerente,

**Quero** alterar informações do produto,

**Para** manter o cadastro atualizado.

### Critérios de Aceitação

- Apenas produtos cadastrados poderão ser alterados.
- Alterações deverão ser registradas no banco.

---

# Épico 3 — Compras

### US005 — Registrar Compra

**Como** comprador,

**Quero** registrar compras junto aos fornecedores,

**Para** abastecer o estoque da loja.

### Critérios de Aceitação

- A compra deve possuir ao menos um item.
- O fornecedor deve existir.
- O estoque deve ser atualizado após a confirmação da compra.

---

# Épico 4 — Vendas

### US006 — Registrar Venda

**Como** caixa,

**Quero** registrar uma venda,

**Para** concluir a compra do cliente.

### Critérios de Aceitação

- A venda deve possuir pelo menos um item.
- O estoque deve ser reduzido automaticamente.
- O sistema deve calcular o valor total da venda.
- O pagamento deve ser informado.

---

### US007 — Aplicar Desconto

**Como** caixa,

**Quero** aplicar descontos autorizados,

**Para** conceder benefícios aos clientes.

### Critérios de Aceitação

- O desconto não pode exceder o limite definido pela empresa.
- O valor final deve ser recalculado automaticamente.

---

# Épico 5 — Estoque

### US008 — Consultar Estoque

**Como** estoquista,

**Quero** consultar o estoque disponível,

**Para** controlar a disponibilidade dos produtos.

### Critérios de Aceitação

- O saldo deve ser exibido em tempo real.
- O sistema deve indicar quando o estoque estiver abaixo do mínimo.

---

### US009 — Registrar Movimentação

**Como** estoquista,

**Quero** registrar movimentações de estoque,

**Para** manter o controle das entradas e saídas.

### Critérios de Aceitação

- Toda movimentação deve possuir data.
- Deve ser registrado o tipo da movimentação.
- O responsável deve ser identificado.

---

# Épico 6 — Business Intelligence

### US010 — Consultar Indicadores

**Como** gerente,

**Quero** visualizar indicadores estratégicos,

**Para** apoiar a tomada de decisões.

### Critérios de Aceitação

O dashboard deverá apresentar:

- Receita Total;
- Lucro Total;
- Ticket Médio;
- Margem de Lucro;
- Evolução das Vendas;
- Produtos Mais Vendidos;
- Clientes com Maior Faturamento;
- Ranking de Funcionários;
- Ranking de Lojas.

---

### US011 — Analisar Desempenho Comercial

**Como** analista de BI,

**Quero** analisar o desempenho das vendas,

**Para** identificar oportunidades de melhoria.

### Critérios de Aceitação

- Os dados deverão ser provenientes do Data Warehouse.
- Os indicadores deverão permitir filtros por período, loja e categoria.
- Os resultados deverão ser atualizados após a execução do processo ETL.

---

# 3. Backlog Inicial do Produto

| ID | História | Prioridade |
|----|----------|------------|
| US001 | Cadastrar Cliente | Alta |
| US003 | Cadastrar Produto | Alta |
| US005 | Registrar Compra | Alta |
| US006 | Registrar Venda | Alta |
| US008 | Consultar Estoque | Alta |
| US010 | Consultar Indicadores | Média |
| US011 | Analisar Desempenho Comercial | Média |

---

# 4. Definição de Pronto (Definition of Done)

Uma funcionalidade será considerada concluída quando:

- Atender aos requisitos funcionais;
- Respeitar as regras de negócio;
- Possuir validações adequadas;
- Estiver documentada;
- For implementada no banco de dados quando aplicável;
- Passar pelos testes definidos;
- Estiver integrada ao restante do sistema.

---

# 5. Considerações Finais

As Histórias de Usuário representam a visão do negócio sob a perspectiva dos usuários finais.

Elas complementam os Casos de Uso e servirão como base para a modelagem do banco de dados, implementação das funcionalidades e validação das entregas ao longo do projeto.
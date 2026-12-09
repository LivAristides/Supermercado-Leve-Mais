
# Arquitetura da Solução

| **Projeto** | Supermercado Leve Mais |
|-------------|------------------------|
| **Versão** | 1.0 |
| **Data** | Dezembro/2026 |
| **Autor** | Lívia |
| **Status** | Em desenvolvimento |

---

# 1. Objetivo

Este documento apresenta a arquitetura geral da solução do projeto **Supermercado Leve Mais**, descrevendo as camadas da aplicação, o fluxo de dados, as tecnologias utilizadas e a organização dos artefatos.

A arquitetura foi planejada para permitir o desenvolvimento de um ambiente completo de Business Intelligence, contemplando desde o banco de dados transacional até os dashboards analíticos.

---

# 2. Visão Geral

O projeto será dividido em quatro camadas principais:

1. Banco de Dados Operacional (OLTP)
2. Processo ETL
3. Data Warehouse (OLAP)
4. Visualização Analítica (Power BI)

---

# 3. Arquitetura Geral

```mermaid
flowchart LR

A[Usuários]

A --> B[Banco OLTP]

B --> C[Consultas SQL]

C --> D[Views]

D --> E[ETL]

E --> F[Data Warehouse]

F --> G[Power BI]

G --> H[Dashboards]
```

---

# 4. Fluxo dos Dados

```text
Cadastro

↓

Compra

↓

Venda

↓

Movimentação de Estoque

↓

Banco OLTP

↓

Consultas SQL

↓

ETL

↓

Data Warehouse

↓

Power BI

↓

Dashboards Executivos
```

---

# 5. Arquitetura do Banco

## Banco Operacional (OLTP)

Responsável pelas operações do supermercado.

Principais módulos:

- Clientes
- Funcionários
- Produtos
- Compras
- Vendas
- Estoque
- Promoções

---

## Banco Analítico (OLAP)

Responsável pelas análises históricas.

Principais componentes:

- Dimensões
- Tabelas Fato
- Indicadores
- Métricas

---

# 6. Tecnologias

| Camada | Tecnologia |
|---------|------------|
| Banco de Dados | SQL Server |
| Linguagem SQL | T-SQL |
| Modelagem | Mermaid |
| Versionamento | Git |
| Repositório | GitHub |
| BI | Power BI |
| Documentação | Markdown |
| IDE | Visual Studio Code |

---

# 7. Estrutura do Repositório

```text
Supermercado-LeveMais/
│
├── docs/
│   ├── 00_Arquitetura_da_Solucao.md
│   ├── 01_Documento_de_Visao.md
│   ├── 02_Levantamento_de_Requisitos.md
│   ├── ...
│
├── sql/
│   ├── 01_database.sql
│   ├── 02_tables.sql
│   ├── 03_constraints.sql
│   ├── 04_indexes.sql
│   ├── 05_views.sql
│   ├── 06_functions.sql
│   ├── 07_procedures.sql
│   ├── 08_triggers.sql
│   └── 09_seed.sql
│
├── dw/
│   ├── dimensoes.sql
│   ├── fatos.sql
│   ├── etl.sql
│   └── consultas.sql
│
├── powerbi/
│   ├── Dashboard.pbix
│   └── imagens/
│
├── imagens/
│
└── README.md
```

---

# 8. Fluxo de Desenvolvimento

```mermaid
flowchart TD

A[Requisitos]

A --> B[Modelo Conceitual]

B --> C[DER]

C --> D[Modelo Físico]

D --> E[Scripts SQL]

E --> F[Carga de Dados]

F --> G[Consultas]

G --> H[Data Warehouse]

H --> I[Power BI]
```

---

# 9. Estratégia de ETL

O processo ETL seguirá as etapas:

1. Extração dos dados do banco operacional.
2. Limpeza e padronização.
3. Transformação dos dados.
4. Carga das dimensões.
5. Carga das tabelas fato.
6. Atualização dos dashboards.

---

# 10. Arquitetura do Data Warehouse

O ambiente analítico utilizará o modelo estrela (Star Schema).

### Tabelas Fato

- FatoVendas
- FatoCompras
- FatoEstoque

### Dimensões

- DimTempo
- DimProduto
- DimCliente
- DimLoja
- DimFuncionário
- DimFornecedor
- DimCategoria
- DimDepartamento

---

# 11. Organização dos Scripts SQL

A implementação seguirá uma ordem lógica:

1. Criação do banco
2. Tabelas
3. Constraints
4. Índices
5. Views
6. Functions
7. Procedures
8. Triggers
9. Dados fictícios
10. Consultas analíticas

---

# 12. Boas Práticas

Durante o desenvolvimento serão adotadas as seguintes práticas:

- Controle de versão com Git.
- Commits pequenos e frequentes.
- Scripts idempotentes sempre que possível.
- Comentários em consultas complexas.
- Documentação atualizada a cada etapa.
- Padronização de nomenclatura em todo o projeto.

---

# 13. Evolução do Projeto

```text
Engenharia de Requisitos
        │
        ▼
Modelagem de Dados
        │
        ▼
Banco OLTP
        │
        ▼
Consultas SQL
        │
        ▼
Data Warehouse
        │
        ▼
Power BI
        │
        ▼
Dashboard Executivo
```

---

# 14. Considerações Finais

A arquitetura proposta busca reproduzir o fluxo de desenvolvimento encontrado em projetos corporativos de Engenharia de Dados e Business Intelligence.

A separação entre ambiente operacional (OLTP) e ambiente analítico (OLAP) permite aplicar conceitos de modelagem relacional, processos ETL, modelagem dimensional e visualização de dados de forma organizada e escalável.

Este documento servirá como referência para todas as fases do projeto, garantindo consistência técnica e alinhamento entre os artefatos produzidos.
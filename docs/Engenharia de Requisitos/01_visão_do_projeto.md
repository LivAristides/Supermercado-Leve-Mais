
# Documento de Visão

| **Projeto** | Supermercado Leve Mais |
|-------------|------------------------|
| **Versão** | 2.0 |
| **Data** | Dezembro/2026 |
| **Autor** | Lívia |
| **Status** | Em desenvolvimento |

---

# Histórico de Versões

| Versão | Data | Autor | Descrição |
|---------|------|--------|-----------|
| 1.0 | Dez/2026 | Lívia | Criação do Documento de Visão |
| 2.0 | Dez/2026 | Lívia | Revisão do escopo, expansão do domínio de negócio e adequação para Business Intelligence |

---

# 1. Introdução

## 1.1 Objetivo

Este documento apresenta a visão geral do projeto **Supermercado Leve Mais**, descrevendo o contexto de negócio, os objetivos, o escopo, os stakeholders e as principais necessidades que motivam o desenvolvimento da solução.

O documento servirá como referência para todas as etapas do projeto, incluindo levantamento de requisitos, modelagem do banco de dados, desenvolvimento do sistema transacional (OLTP), construção do Data Warehouse (OLAP) e criação dos dashboards analíticos no Power BI.

---

## 1.2 Finalidade do Projeto

O projeto possui caráter educacional e tem como objetivo simular o desenvolvimento de uma solução corporativa de Business Intelligence para uma rede de supermercados.

Ao longo do projeto serão aplicados conceitos de:

- Engenharia de Requisitos;
- Modelagem de Banco de Dados;
- SQL Server;
- T-SQL;
- Consultas SQL;
- Procedures;
- Functions;
- Views;
- Triggers;
- Modelagem Dimensional;
- ETL;
- Data Warehouse;
- Power BI;
- Git e GitHub.

---

# 2. Contexto de Negócio

O **Supermercado Leve Mais** é uma rede fictícia composta por diversas lojas distribuídas em diferentes cidades.

Atualmente, todas as operações do supermercado são registradas em um sistema operacional, permitindo o controle das vendas, compras, estoque, produtos, clientes e fornecedores.

Entretanto, a empresa possui dificuldades para transformar seus dados operacionais em informações estratégicas para apoio à tomada de decisão.

Entre os principais desafios identificados estão:

- dificuldade para acompanhar indicadores de desempenho;
- ausência de análises históricas das vendas;
- dificuldade para identificar produtos de maior rentabilidade;
- pouca visibilidade sobre o desempenho das lojas;
- ausência de indicadores de estoque e giro de produtos.

Para solucionar esses problemas, será desenvolvida uma solução completa de Business Intelligence baseada em SQL Server e Power BI.

---

# 3. Objetivos do Projeto

## Objetivo Geral

Construir uma solução de Business Intelligence capaz de transformar dados operacionais em informações estratégicas para apoiar a tomada de decisão da diretoria do Supermercado Leve Mais.

## Objetivos Específicos

- Desenvolver um banco de dados relacional (OLTP);
- Aplicar boas práticas de modelagem de dados;
- Construir um Data Warehouse em modelo estrela;
- Desenvolver processos ETL;
- Criar consultas SQL em diferentes níveis de complexidade;
- Desenvolver objetos do SQL Server (Views, Procedures, Functions e Triggers);
- Construir dashboards executivos no Power BI;
- Documentar todas as etapas do projeto.

---

# 4. Escopo do Projeto

O projeto contempla o desenvolvimento dos seguintes módulos:

## 4.1 Cadastros

- Clientes
- Funcionários
- Cargos
- Lojas
- Departamentos
- Categorias
- Fabricantes
- Marcas
- Fornecedores
- Produtos
- Unidades de Medida
- Formas de Pagamento
- Promoções
- Estados
- Cidades
- Endereços

---

## 4.2 Operações

- Registro de Compras
- Registro de Itens da Compra
- Controle de Estoque
- Movimentações de Estoque
- Registro de Vendas
- Registro de Itens da Venda
- Aplicação de Promoções
- Controle de Formas de Pagamento

---

## 4.3 Business Intelligence

- Construção do Data Warehouse;
- Desenvolvimento dos processos ETL;
- Modelagem Dimensional;
- Criação de indicadores estratégicos;
- Desenvolvimento de dashboards no Power BI.

---

# 5. Fora do Escopo

Este projeto **não contempla**:

- Desenvolvimento Web;
- Desenvolvimento Mobile;
- APIs;
- Integração com sistemas externos;
- Autenticação de usuários;
- Controle financeiro completo;
- Emissão de documentos fiscais;
- Integração com equipamentos de frente de caixa.

O foco do projeto será exclusivamente em **Banco de Dados, Engenharia de Dados e Business Intelligence**.

---

# 6. Stakeholders

| Stakeholder | Interesse |
|--------------|-----------|
| Diretoria | Acompanhar indicadores estratégicos |
| Gerente da Loja | Monitorar vendas, estoque e desempenho da unidade |
| Comprador | Controlar compras e fornecedores |
| Estoquista | Gerenciar o estoque |
| Caixa | Registrar vendas |
| Analista de BI | Desenvolver análises e dashboards |

---

# 7. Premissas

Para o desenvolvimento do projeto serão consideradas as seguintes premissas:

- Utilização do Microsoft SQL Server como banco de dados principal;
- Utilização do Power BI para construção dos dashboards;
- Utilização do Git e GitHub para versionamento;
- Modelagem do Data Warehouse utilizando Star Schema;
- Dados fictícios serão utilizados durante todo o projeto.

---

# 8. Restrições

- O projeto terá finalidade exclusivamente educacional;
- Não haverá integração com sistemas externos;
- Todos os dados utilizados serão simulados;
- O desenvolvimento será realizado utilizando ferramentas gratuitas ou versões de avaliação.

---

# 9. Benefícios Esperados

Ao final do projeto espera-se obter:

- Base de dados relacional normalizada;
- Processo ETL documentado;
- Data Warehouse estruturado;
- Dashboards executivos interativos;
- Documentação técnica completa;
- Repositório profissional no GitHub para composição de portfólio.

---

# 10. Arquitetura da Solução

```text
Usuários
     │
     ▼
Banco OLTP (SQL Server)
     │
     ▼
Processo ETL
     │
     ▼
Data Warehouse
     │
     ▼
Power BI
     │
     ▼
Dashboards Executivos
```

---

# 11. Critérios de Sucesso

O projeto será considerado concluído quando:

- Todos os requisitos funcionais forem implementados;
- O banco de dados OLTP estiver operacional;
- O Data Warehouse estiver alimentado por processos ETL;
- Os dashboards responderem aos requisitos analíticos definidos;
- Toda a documentação estiver disponível no GitHub.

---

# 12. Próximos Documentos

Este documento serve como ponto de partida para os seguintes artefatos:

1. Levantamento de Requisitos;
2. Casos de Uso;
3. Histórias de Usuário;
4. Modelo Conceitual;
5. Dicionário de Dados;
6. Modelo Lógico (DER);
7. Modelo Físico;
8. Implementação do Banco de Dados.

---

# Considerações Finais

O **Supermercado Leve Mais** foi concebido como um projeto de portfólio com foco em Engenharia de Dados e Business Intelligence, simulando o ciclo completo de desenvolvimento de uma solução corporativa.

Além da implementação técnica, o projeto busca demonstrar competências em análise de requisitos, modelagem de dados, documentação, SQL Server, Data Warehouse e visualização de dados, seguindo práticas adotadas em ambientes profissionais.
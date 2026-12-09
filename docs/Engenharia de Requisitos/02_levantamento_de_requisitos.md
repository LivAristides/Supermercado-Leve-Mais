
# Levantamento de Requisitos

## 1. Objetivo

Este documento tem como objetivo identificar, organizar e documentar os requisitos funcionais, não funcionais, regras de negócio e requisitos analíticos do sistema de gestão do **Supermercado Leve Mais**.

As informações aqui descritas servirão como base para todas as etapas do projeto, incluindo:

- Modelagem Conceitual;
- Modelagem Lógica (DER);
- Modelagem Física (SQL Server);
- Desenvolvimento do banco de dados transacional (OLTP);
- Construção do Data Warehouse (OLAP);
- Processos ETL;
- Desenvolvimento dos dashboards no Power BI.

---

# 2. Escopo Funcional

O sistema deverá permitir o gerenciamento das principais operações do supermercado.

Os módulos contemplados são:

- Cadastro de Clientes;
- Cadastro de Funcionários;
- Cadastro de Produtos;
- Cadastro de Categorias;
- Cadastro de Marcas;
- Cadastro de Fornecedores;
- Cadastro de Lojas;
- Compras de Mercadorias;
- Controle de Estoque;
- Registro de Vendas;
- Formas de Pagamento;
- Business Intelligence.

---

# 3. Requisitos Funcionais

## 3.1 Módulo de Clientes

| Código | Requisito |
|----------|-----------|
| RF001 | Cadastrar clientes. |
| RF002 | Consultar clientes. |
| RF003 | Atualizar dados dos clientes. |
| RF004 | Inativar clientes. |

---

## 3.2 Módulo de Produtos

| Código | Requisito |
|----------|-----------|
| RF005 | Cadastrar produtos. |
| RF006 | Consultar produtos. |
| RF007 | Atualizar informações dos produtos. |
| RF008 | Inativar produtos. |

---

## 3.3 Módulo de Categorias

| Código | Requisito |
|----------|-----------|
| RF009 | Cadastrar categorias de produtos. |
| RF010 | Consultar categorias. |
| RF011 | Atualizar categorias. |

---

## 3.4 Módulo de Marcas

| Código | Requisito |
|----------|-----------|
| RF012 | Cadastrar marcas. |
| RF013 | Consultar marcas. |
| RF014 | Atualizar marcas. |

---

## 3.5 Módulo de Fornecedores

| Código | Requisito |
|----------|-----------|
| RF015 | Cadastrar fornecedores. |
| RF016 | Consultar fornecedores. |
| RF017 | Atualizar fornecedores. |

---

## 3.6 Módulo de Lojas

| Código | Requisito |
|----------|-----------|
| RF018 | Cadastrar lojas. |
| RF019 | Consultar lojas. |
| RF020 | Atualizar dados das lojas. |

---

## 3.7 Módulo de Compras

| Código | Requisito |
|----------|-----------|
| RF021 | Registrar compras de mercadorias. |
| RF022 | Registrar os itens da compra. |
| RF023 | Atualizar automaticamente o estoque após o recebimento da mercadoria. |

---

## 3.8 Módulo de Vendas

| Código | Requisito |
|----------|-----------|
| RF024 | Registrar vendas. |
| RF025 | Registrar os itens vendidos. |
| RF026 | Aplicar descontos quando permitido. |
| RF027 | Registrar a forma de pagamento utilizada. |
| RF028 | Atualizar automaticamente o estoque após a venda. |

---

## 3.9 Módulo de Estoque

| Código | Requisito |
|----------|-----------|
| RF029 | Consultar estoque atual. |
| RF030 | Registrar movimentações de estoque. |
| RF031 | Identificar produtos com estoque abaixo do mínimo. |

---

## 3.10 Módulo de Business Intelligence

| Código | Requisito |
|----------|-----------|
| RF032 | Disponibilizar os dados operacionais para o Data Warehouse. |
| RF033 | Consolidar indicadores de vendas. |
| RF034 | Permitir análises históricas das vendas. |
| RF035 | Disponibilizar dados para dashboards desenvolvidos no Power BI. |

---

# 4. Requisitos Não Funcionais

| Código | Requisito |
|----------|-----------|
| RNF001 | O banco de dados deverá ser desenvolvido utilizando Microsoft SQL Server. |
| RNF002 | O sistema deverá garantir integridade referencial entre todas as tabelas. |
| RNF003 | O banco deverá seguir os princípios da modelagem relacional. |
| RNF004 | O Data Warehouse deverá utilizar modelagem dimensional (Star Schema). |
| RNF005 | Os dashboards serão desenvolvidos utilizando Microsoft Power BI. |
| RNF006 | O código SQL deverá seguir boas práticas de organização e padronização. |
| RNF007 | Os processos ETL deverão garantir consistência entre o banco operacional e o Data Warehouse. |

---

# 5. Regras de Negócio

| Código | Regra |
|----------|--------|
| RN001 | Cada venda deverá possuir pelo menos um item. |
| RN002 | Um produto pertence a apenas uma categoria. |
| RN003 | Um produto possui um fornecedor principal. |
| RN004 | O estoque deverá ser atualizado automaticamente após cada venda. |
| RN005 | O estoque deverá ser atualizado automaticamente após cada compra. |
| RN006 | Produtos inativos não poderão ser vendidos. |
| RN007 | Um cliente poderá realizar diversas compras ao longo do tempo. |
| RN008 | Cada venda será registrada em apenas uma loja. |
| RN009 | Cada venda será realizada por apenas um funcionário. |
| RN010 | Produtos com estoque insuficiente não poderão ser vendidos. |

---

# 6. Requisitos Analíticos (Business Intelligence)

Os dashboards deverão permitir responder às principais perguntas estratégicas da empresa.

| Código | Indicador |
|----------|-----------|
| RA001 | Receita por período. |
| RA002 | Lucro por período. |
| RA003 | Ticket médio das vendas. |
| RA004 | Produtos mais vendidos. |
| RA005 | Categorias mais rentáveis. |
| RA006 | Clientes com maior faturamento. |
| RA007 | Ranking de lojas por faturamento. |
| RA008 | Ranking de funcionários por vendas realizadas. |
| RA009 | Giro de estoque. |
| RA010 | Evolução mensal das vendas. |
| RA011 | Comparativo entre faturamento e lucro. |
| RA012 | Produtos com baixo desempenho comercial. |

---

# 7. Matriz de Rastreabilidade

A matriz de rastreabilidade demonstra como cada requisito será atendido ao longo do projeto.

| Requisito | Entidades Relacionadas | Data Warehouse | Dashboard |
|------------|------------------------|----------------|-----------|
| RF024 | Venda, ItemVenda | FatoVendas | Executivo |
| RF029 | Estoque, Produto | DimProduto | Estoque |
| RA004 | Produto | DimProduto | Comercial |
| RA006 | Cliente | DimCliente | Clientes |
| RA007 | Loja | DimLoja | Executivo |
| RA008 | Funcionário | DimFuncionario | Funcionários |

---

# 8. Considerações Finais

Este documento representa a base para o desenvolvimento do projeto **Supermercado Leve Mais**.

Todos os requisitos definidos servirão como referência para as próximas etapas do projeto, incluindo:

- Casos de Uso;
- Histórias de Usuário;
- Modelo Conceitual;
- Diagrama Entidade-Relacionamento (DER);
- Modelagem Física no SQL Server;
- Construção do Data Warehouse;
- Desenvolvimento dos processos ETL;
- Criação dos dashboards analíticos no Power BI.

A documentação será evoluída de forma incremental durante o desenvolvimento do projeto, garantindo rastreabilidade entre os requisitos de negócio e as soluções implementadas.

# Levantamento de Requisitos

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
| 2.0 | Revisão completa do escopo e inclusão dos novos módulos de negócio. |

---

# 1. Objetivo

Este documento apresenta os requisitos funcionais, não funcionais, regras de negócio e requisitos analíticos do projeto **Supermercado Leve Mais**.

Seu objetivo é definir claramente todas as funcionalidades que deverão ser implementadas durante o desenvolvimento do sistema e servir de referência para:

- Modelagem Conceitual;
- Modelo Lógico (DER);
- Modelo Físico;
- Desenvolvimento do banco OLTP;
- Construção do Data Warehouse;
- Desenvolvimento dos Dashboards.

---

# 2. Escopo Funcional

O sistema será dividido em módulos para facilitar o desenvolvimento e a manutenção.

## Módulos

- Cadastros
- Compras
- Vendas
- Estoque
- Promoções
- Business Intelligence

---

# 3. Requisitos Funcionais

## 3.1 Módulo de Localização

| Código | Requisito |
|----------|-----------|
| RF001 | Cadastrar Estados. |
| RF002 | Cadastrar Cidades. |
| RF003 | Cadastrar Endereços. |
| RF004 | Consultar informações geográficas. |

---

## 3.2 Módulo Organizacional

| Código | Requisito |
|----------|-----------|
| RF005 | Cadastrar Lojas. |
| RF006 | Cadastrar Cargos. |
| RF007 | Cadastrar Funcionários. |

---

## 3.3 Módulo Comercial

| Código | Requisito |
|----------|-----------|
| RF008 | Cadastrar Departamentos. |
| RF009 | Cadastrar Categorias. |
| RF010 | Cadastrar Fabricantes. |
| RF011 | Cadastrar Marcas. |
| RF012 | Cadastrar Fornecedores. |
| RF013 | Cadastrar Unidades de Medida. |
| RF014 | Cadastrar Produtos. |

---

## 3.4 Módulo Clientes

| Código | Requisito |
|----------|-----------|
| RF015 | Cadastrar Clientes. |
| RF016 | Atualizar Clientes. |
| RF017 | Consultar Clientes. |
| RF018 | Inativar Clientes. |

---

## 3.5 Módulo Compras

| Código | Requisito |
|----------|-----------|
| RF019 | Registrar Compras. |
| RF020 | Registrar Itens da Compra. |
| RF021 | Atualizar Estoque após Compra. |

---

## 3.6 Módulo Vendas

| Código | Requisito |
|----------|-----------|
| RF022 | Registrar Venda. |
| RF023 | Registrar Itens da Venda. |
| RF024 | Registrar Forma de Pagamento. |
| RF025 | Aplicar Promoções. |
| RF026 | Atualizar Estoque após Venda. |

---

## 3.7 Módulo Estoque

| Código | Requisito |
|----------|-----------|
| RF027 | Consultar Estoque. |
| RF028 | Registrar Movimentações. |
| RF029 | Identificar Produtos com Estoque Baixo. |

---

## 3.8 Módulo Promoções

| Código | Requisito |
|----------|-----------|
| RF030 | Cadastrar Promoções. |
| RF031 | Associar Produtos às Promoções. |
| RF032 | Controlar Vigência das Promoções. |

---

## 3.9 Módulo Business Intelligence

| Código | Requisito |
|----------|-----------|
| RF033 | Disponibilizar dados para ETL. |
| RF034 | Alimentar o Data Warehouse. |
| RF035 | Gerar indicadores gerenciais. |
| RF036 | Disponibilizar dados para dashboards no Power BI. |

---

# 4. Requisitos Não Funcionais

## Plataforma

| Código | Requisito |
|----------|-----------|
| RNF001 | O banco deverá utilizar Microsoft SQL Server. |
| RNF002 | O desenvolvimento SQL deverá utilizar T-SQL. |

---

## Qualidade

| Código | Requisito |
|----------|-----------|
| RNF003 | O banco deverá seguir a Terceira Forma Normal (3FN). |
| RNF004 | Todas as tabelas deverão possuir chave primária. |
| RNF005 | A integridade referencial deverá ser garantida por chaves estrangeiras. |
| RNF006 | Todas as consultas deverão seguir boas práticas de desempenho. |

---

## Business Intelligence

| Código | Requisito |
|----------|-----------|
| RNF007 | O Data Warehouse deverá utilizar modelo estrela (Star Schema). |
| RNF008 | Os processos ETL deverão garantir consistência entre OLTP e DW. |
| RNF009 | Os dashboards deverão ser desenvolvidos em Power BI. |

---

# 5. Regras de Negócio

| Código | Regra |
|----------|--------|
| RN001 | Cada cidade pertence a um único estado. |
| RN002 | Cada endereço pertence a uma cidade. |
| RN003 | Cada funcionário ocupa um cargo. |
| RN004 | Cada loja possui um endereço. |
| RN005 | Cada categoria pertence a um departamento. |
| RN006 | Cada marca pertence a um fabricante. |
| RN007 | Cada produto possui uma categoria. |
| RN008 | Cada produto possui uma unidade de medida. |
| RN009 | Cada produto possui um fornecedor principal. |
| RN010 | Uma venda deve possuir pelo menos um item. |
| RN011 | Uma compra deve possuir pelo menos um item. |
| RN012 | Produtos sem estoque não podem ser vendidos. |
| RN013 | O estoque deverá ser atualizado automaticamente após compras e vendas. |
| RN014 | Promoções possuem data de início e fim. |
| RN015 | Apenas promoções vigentes poderão ser aplicadas. |

---

# 6. Requisitos Analíticos

A solução deverá permitir responder às seguintes perguntas de negócio.

## Comercial

- Qual produto vende mais?
- Qual categoria possui maior faturamento?
- Qual fabricante gera maior lucro?
- Qual marca possui maior participação nas vendas?

---

## Clientes

- Quem são os melhores clientes?
- Qual o ticket médio por cliente?
- Qual cidade possui maior número de clientes?

---

## Financeiro

- Receita mensal.
- Lucro mensal.
- Margem de lucro.
- Evolução anual das vendas.

---

## Estoque

- Giro de estoque.
- Produtos parados.
- Produtos abaixo do estoque mínimo.
- Estoque por loja.

---

## Gestão

- Ranking de lojas.
- Ranking de funcionários.
- Ranking de departamentos.
- Ranking de categorias.

---

# 7. Matriz de Rastreabilidade

| Requisito | Entidade | Dashboard |
|------------|-----------|-----------|
| RF014 | Produto | Comercial |
| RF022 | Venda | Executivo |
| RF027 | Estoque | Estoque |
| RF030 | Promoção | Comercial |
| RF035 | FatoVendas | Executivo |

---

# 8. Critérios de Aceitação

Todos os requisitos serão considerados implementados quando:

- A funcionalidade estiver disponível no banco de dados.
- As regras de negócio forem respeitadas.
- Os dados estiverem disponíveis para o Data Warehouse.
- Os indicadores puderem ser visualizados no Power BI.
- A documentação correspondente estiver concluída.

---

# 9. Próximos Artefatos

Este documento servirá como base para:

- Casos de Uso;
- Histórias de Usuário;
- Modelo Conceitual;
- Modelo Lógico (DER);
- Modelo Físico;
- Desenvolvimento do Banco de Dados.

---

# Considerações Finais

O levantamento de requisitos estabelece a base funcional do projeto **Supermercado Leve Mais**, garantindo que todas as etapas posteriores sejam desenvolvidas de forma consistente e alinhadas às necessidades do negócio.

A organização por módulos facilita a rastreabilidade dos requisitos, a evolução do sistema e a construção das soluções analíticas previstas para o projeto.
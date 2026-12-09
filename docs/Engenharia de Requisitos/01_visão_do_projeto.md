# Documento de Visão: Supermercado Leve Mais

Versão 1.0 · Dec 9, 2026 · @Livia

## Contexto e problema

A diretoria do Leve Mais não tem números confiáveis nem rápidos para decidir sobre suas lojas.

A rede opera várias lojas no estado, e cada gerente controla a sua de um jeito, em grande parte com planilhas. Essa falta de padronização causa:

- Fechamento mensal de vendas demorado, com números que não batem.
- Falta de produtos em uma loja enquanto sobram em outra.
- Desconhecimento de quais produtos dão lucro e de quem são os clientes mais fiéis.

## Objetivos

O projeto deve dar à diretoria e aos gerentes uma única fonte de dados para decidir. Os valores de partida são premissas, a validar com a diretora.

| Objetivo | Hoje (premissa) | Meta |
| --- | --- | --- |
| Reduzir o tempo de fechamento mensal de vendas | 5 dias | 1 dia |
| Eliminar divergências entre o relatório e o sistema de origem | Frequentes | 0 divergências na validação de cada carga |
| Reduzir a falta de produtos nas lojas | Não medido | Medir no 1º mês e reduzir 30% em 6 meses |
| Conhecer o lucro e a margem por produto | Não disponível | 100% dos produtos vendidos com custo e lucro calculados |
| Identificar os clientes mais fiéis | Não disponível | Ranking mensal por frequência e valor de compra |

## Stakeholders

Cada perfil acessa apenas o necessário para o seu trabalho, principalmente nos dados pessoais de clientes (LGPD).

| Stakeholder | Interesse | Acesso |
| --- | --- | --- |
| Diretoria | Decidir sobre investimentos e comparar lojas | Indicadores de todas as lojas |
| Gerente de loja | Controlar o resultado e o estoque da unidade | Cadastros, vendas e indicadores da própria loja |
| Operador de caixa | Registrar vendas com agilidade | Produtos e identificação do cliente |
| Estoquista | Evitar falta e excesso de mercadoria | Estoque e movimentações da loja |
| Comprador | Negociar e repor no momento certo | Compras, fornecedores e estoque |
| Financeiro | Acompanhar receita, lucro e descontos | Indicadores financeiros |
| Fornecedor | Receber pedidos mais previsíveis | Sem acesso ao sistema |
| Cliente | Encontrar produtos e ter seus dados protegidos | Sem acesso ao sistema |
| Equipe de TI e BI | Manter o banco, as cargas e os dashboards | Administração técnica |

## Solução proposta

A solução reúne os dados das lojas em um banco único e os transforma em indicadores:

1. Banco OLTP em SQL Server para os cadastros e as operações.
2. Data Warehouse em modelo estrela, alimentado por processos de ETL com validação.
3. Dashboards em Power BI: Executivo, Comercial, Financeiro, Clientes e Estoque.

## Escopo

O projeto cobre os dados desde o registro da operação até o dashboard.

| Dentro do escopo | Fora do escopo |
| --- | --- |
| Clientes, funcionários e lojas | Aplicativo móvel e sistema web |
| Produtos, categorias, marcas e fornecedores | Loja virtual e delivery |
| Compras e vendas, com seus itens | Emissão de nota fiscal |
| Estoque e movimentações | Integração com equipamentos de caixa |
| Formas de pagamento | Folha de pagamento e RH |
| Data Warehouse, ETL e dashboards | Previsão de demanda com aprendizado de máquina |

## Premissas e restrições

O projeto parte destas condições:

- Premissa: a rede tem 12 lojas no estado.
- Premissa: os dados serão fictícios, gerados para o portfólio.
- Premissa: atualização diária dos dashboards é suficiente.
- Restrição: usar somente SQL Server e Power BI.
- Restrição: tratar dados pessoais conforme a LGPD.

## Riscos

O maior risco é a qualidade dos dados vindos de lojas sem padrão.

| Se | Então | Mitigação |
| --- | --- | --- |
| Cada loja cadastrar o mesmo produto de um jeito | Os totais por produto ficam errados | Cadastro único, com código de barras exclusivo |
| Houver vendas não registradas ou registradas com erro | Estoque e receita não refletem a realidade | Constraints no banco e conferência periódica de estoque |
| As cargas do ETL falharem ou duplicarem dados | A diretoria decide com números errados | Reconciliar totais do OLTP e do DW a cada carga |
| Os gerentes mantiverem as planilhas paralelas | Os dados do sistema ficam incompletos | Treinamento e definição do sistema como fonte oficial |
| Houver acesso indevido a dados de clientes | Descumprimento da LGPD | Perfis de acesso e coleta mínima de dados |

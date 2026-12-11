/*Consultas básicas para verificar os dados das tabelas do banco de dados Supermercado Leve Mais*/

/*Consulta para verificar os clientes cadastrados*/
SELECT *
FROM Cliente;
GO

/*Consulta para verificar os produtos cadastrados*/
SELECT *
FROM Produto;
GO

/*Consulta para verificar as vendas realizadas*/
SELECT *
FROM Venda;
GO

/*Consulta para verificar os fornecedores cadastrados*/
SELECT *
FROM Fornecedor;
GO

/*Consulta para verificar os funcionários cadastrados*/
SELECT *
FROM Funcionario;
GO

/*Consulta para verificar os produtos ativos cadastrados*/
SELECT
    id_produto,
    nome,
    preco_venda
FROM Produto
WHERE status = 1;
GO

/*Consulta para verificar os clientes ativos cadastrados*/
SELECT
    id_cliente,
    nome,
    cpf
FROM Cliente
WHERE status = 1;
GO

/*Consulta para verificar os produtos com preço de venda maior que 20*/
SELECT
    nome,
    preco_venda
FROM Produto
WHERE preco_venda > 20;
GO

/*Consulta para verificar os produtos em ordem de preço*/
SELECT
    nome,
    preco_venda
FROM Produto
ORDER BY preco_venda DESC;
GO

/*Consulta para verificar os funcionários em ordem alfabética*/
SELECT
    nome
FROM Funcionario
ORDER BY nome;
GO

/*Consulta para verificar as vendas realizadas em um período específico*/
SELECT TOP (5)
    *
FROM Venda
ORDER BY data_venda DESC;
GO

/*Consulta para contar o número total de clientes*/
SELECT
    COUNT(*) AS Total_Clientes
FROM Cliente;
GO

/*Consulta para contar o número total de produtos*/
SELECT
    COUNT(*) AS Total_Produtos
FROM Produto;
GO

/*Consulta para contar o número total de vendas*/
SELECT
    AVG(preco_venda) AS Media_Preco
FROM Produto;
GO

/*Consulta para verificar o maior preço dos produtos*/
SELECT
    MAX(preco_venda) AS Maior_Preco
FROM Produto;
GO

/*Consulta para verificar o menor preço dos produtos*/
SELECT
    MIN(preco_venda) AS Menor_Preco
FROM Produto;
GO

/*Consulta para verificar o total vendido dos produtos*/
SELECT
    SUM(valor_total) AS Total_Vendido
FROM Venda;
GO

/*Consulta para verificar os clientes cadastrados em uma data específica*/
SELECT
    nome,
    data_cadastro
FROM Cliente
WHERE data_cadastro >= '2024-01-01';
GO

/*Consulta para verificar os produtos cadastrados com estoque mínimo maior que 10*/
SELECT
    nome,
    estoque_minimo
FROM Produto
WHERE estoque_minimo > 10;
GO

/*Consulta para verificar forma de pagamento cadastradas*/
SELECT *
FROM Forma_Pagamento;
GO

/*Consulta para verificar as lojas cadastradas*/
SELECT *
FROM Loja;
GO
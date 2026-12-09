/*===========================================================
 VIEW: vw_Produtos_Cadastrados
===========================================================*/

CREATE VIEW vw_Produtos_Cadastrados AS
SELECT 
    p.id_produto,
    p.nome AS Produto,
    p.codigo_barras,
    p.custo,
    p.preco_venda,
    p.estoque_minimo,
    c.nome AS Categoria,
    d.nome AS Departamento,
    m.nome AS Marca,
    f.nome AS Fabricante,
    u.sigla AS Unidade_Medida,
    p.status

FROM Produto p

INNER JOIN Categoria c 
    ON p.id_categoria = c.id_categoria

INNER JOIN Departamento d
    ON c.id_departamento = d.id_departamento

INNER JOIN Marca m
    ON p.id_marca = m.id_marca

INNER JOIN Fabricante f
    ON m.id_fabricante = f.id_fabricante

INNER JOIN Unidade_Medida u
    ON p.id_unidade_medida = u.id_unidade_medida;
GO


/*Consulta para verificar os produtos cadastrados*/
SELECT * FROM vw_Produtos_Cadastrados;

/*===========================================================
 VIEW: vw_Estoque_Atual
===========================================================*/
CREATE VIEW vw_Estoque_Atual AS
SELECT 
    e.id_estoque,
    l.nome AS Loja,
    p.nome AS Produto,
    c.nome AS Categoria,
    e.quantidade_atual,
    e.estoque_minimo,
    CASE
        WHEN e.quantidade_atual <= e.estoque_minimo
            THEN 'ESTOQUE BAIXO'
        ELSE 'ESTOQUE NORMAL'
    END AS Situacao_Estoque

FROM Estoque e

INNER JOIN Loja l 
    ON e.id_loja = l.id_loja

INNER JOIN Produto p 
    ON e.id_produto = p.id_produto

INNER JOIN Categoria c 
    ON p.id_categoria = c.id_categoria;
GO

/*Consulta para verificar o estoque atual*/
SELECT *
FROM vw_Estoque_Atual;


/*===========================================================
 VIEW: vw_Historico_Vendas
===========================================================*/
CREATE VIEW vw_Historico_Vendas AS
SELECT 
    v.id_venda,
	v.data_venda,
	c.nome AS Cliente,
	f.nome AS Funcionario,
	l.nome AS Loja,
	fp.descricao AS Forma_Pagamento,
	v.desconto,
	v.valor_total

FROM Venda v

INNER JOIN Loja l 
    ON v.id_loja = l.id_loja

INNER JOIN Funcionario f
    ON v.id_funcionario = f.id_funcionario

INNER JOIN Cliente c 
    ON v.id_cliente = c.id_cliente
	
INNER JOIN Forma_Pagamento fp
    ON v.id_forma_pagamento = fp.id_forma_pagamento;
GO

/*Consulta para verificar o histórico de vendas*/
SELECT *
FROM vw_Historico_Vendas;

    /*===========================================================
    VIEW: vw_Itens_Vendidos
    ===========================================================*/
CREATE VIEW vw_Itens_Vendidos AS
SELECT
    iv.id_item_venda,
    v.id_venda,
    v.data_venda,
    p.nome AS Produto,
    c.nome AS Categoria,
    iv.quantidade,
    iv.valor_unitario,
    iv.desconto,
    (iv.quantidade * iv.valor_unitario) - iv.desconto AS Valor_Item

FROM Item_Venda iv

INNER JOIN Venda v
    ON iv.id_venda = v.id_venda

INNER JOIN Produto p
    ON iv.id_produto = p.id_produto

INNER JOIN Categoria c
    ON p.id_categoria = c.id_categoria;
GO

/*Consulta para verificar os itens vendidos*/
SELECT *
FROM vw_Itens_Vendidos;

/*===========================================================
 VIEW: vw_Fornecedores
===========================================================*/
CREATE VIEW vw_Fornecedores AS
SELECT
    f.id_fornEcedor,
    f.razao_social,
    f.nome_fantasia,
    f.cnpj,
    f.telefone,
    f.email,
    e.logradouro,
    e.numero,
    e.bairro,
    e.cep,
    c.nome AS Cidade,
    es.nome AS Estado,
    es.sigla AS UF,
    f.status

FROM Fornecedor f

INNER JOIN Endereco e
    ON f.id_endereco = e.id_endereco

INNER JOIN Cidade c
    ON e.id_cidade = c.id_cidade

INNER JOIN Estado es
    ON c.id_estado = es.id_estado;
GO

/*Consulta para verificar os fornecedores cadastrados*/
SELECT *
FROM vw_Fornecedores;
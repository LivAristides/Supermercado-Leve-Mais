/*===========================================================
 TRIGGER: TRG_Atualizar_Estoque_Venda
===========================================================*/
CREATE OR ALTER TRIGGER TRG_Atualizar_Estoque_Venda
ON Item_Venda
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE e
    SET e.quantidade_atual = e.quantidade_atual - i.quantidade
    FROM Estoque e
    INNER JOIN inserted i
        ON e.id_produto = i.id_produto;
END;
GO

/*Consulta para verificar o estoque atual de um produto específico após a venda*/
INSERT INTO Item_Venda
(id_venda, id_produto, quantidade, valor_unitario, desconto)
VALUES
(1,1,2,25.90,0);
GO

SELECT *
FROM Estoque
WHERE id_produto = 1;
GO

/*===========================================================
 TRIGGER: TRG_Movimentacao_Estoque
===========================================================*/
CREATE OR ALTER TRIGGER TRG_Movimentacao_Estoque
ON Item_Venda
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Movimentacao_Estoque
    (
        id_produto,
        id_loja,
        tipo_movimentacao,
        quantidade,
        data_movimentacao,
        observacao
    )
    SELECT
        i.id_produto,
        v.id_loja,
        'S',
        i.quantidade,
        GETDATE(),
        'Saída por venda'
    FROM inserted i
    INNER JOIN Venda v
        ON i.id_venda = v.id_venda;
END;
GO

/*---------------------------------------------------------
 TRIGGER: TRG_Bloquear_Exclusao_Cliente
---------------------------------------------------------*/
CREATE OR ALTER TRIGGER TRG_Bloquear_Exclusao_Cliente
ON Cliente
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS
    (
        SELECT 1
        FROM Venda v
        INNER JOIN deleted d
            ON v.id_cliente = d.id_cliente
    )
    BEGIN
        RAISERROR(
            'Não é permitido excluir clientes que possuem vendas.',
            16,
            1
        );
        RETURN;
    END;

    DELETE
    FROM Cliente
    WHERE id_cliente IN
    (
        SELECT id_cliente
        FROM deleted
    );
END;
GO

/*---------------------------------------------------------
 TRIGGER: Impedir preço de venda menor que o custo
---------------------------------------------------------*/
CREATE OR ALTER TRIGGER TRG_Validar_Preco_Produto
ON Produto
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS
    (
        SELECT 1
        FROM inserted
        WHERE preco_venda < custo
    )
    BEGIN
        RAISERROR(
            'O preço de venda não pode ser menor que o custo.',
            16,
            1
        );

        ROLLBACK TRANSACTION;
    END;
END;
GO

/*Consulta para verificar o preço de venda de um produto específico*/
UPDATE Produto
SET preco_venda = 1.00
WHERE id_produto = 1;
GO

/*===========================================================
 TRIGGER: TRG_Log_Preco_Produto
===========================================================*/

/* Criação da tabela de log para armazenar as alterações de preço */
CREATE TABLE Log_Preco_Produto
(
    id_log INT IDENTITY(1,1) PRIMARY KEY,
    id_produto INT,
    preco_antigo DECIMAL(10,2),
    preco_novo DECIMAL(10,2),
    data_alteracao DATETIME DEFAULT GETDATE()
);
GO

/* Criação da trigger para registrar as alterações de preço na tabela de log */
CREATE OR ALTER TRIGGER TRG_Log_Preco_Produto
ON Produto
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Log_Preco_Produto
    (
        id_produto,
        preco_antigo,
        preco_novo
    )
    SELECT
        d.id_produto,
        d.preco_venda,
        i.preco_venda
    FROM deleted d
    INNER JOIN inserted i
        ON d.id_produto = i.id_produto
    WHERE d.preco_venda <> i.preco_venda;
END;
GO

/*Consulta para verificar o log de alterações de preço de um produto específico*/
UPDATE Produto
SET preco_venda = 27.90
WHERE id_produto = 1;
GO

SELECT *
FROM Log_Preco_Produto;
GO
/*===========================================================
+ PROCEDURE: SP_Consultar_Estoque_Produto
+===========================================================*/
CREATE PROCEDURE SP_Consultar_Estoque_Produto
(
    @id_produto INT
)
AS
BEGIN
    SELECT *
    FROM vw_Estoque_Atual
    WHERE id_produto = @id_produto;
END;
GO

/*Consulta para verificar o estoque atual de um produto específico*/
EXEC SP_Consultar_Estoque_Produto 1;
GO

/*===========================================================
 PROCEDURE: SP_Consultar_Vendas_Periodo
===========================================================*/
CREATE PROCEDURE SP_Consultar_Vendas_Periodo
(
    @data_inicio DATE,
	@data_fim DATE
)
AS
BEGIN

    SET NOCOUNT ON;

    SELECT *
    FROM vw_Historico_Vendas
    WHERE data_venda BETWEEN @data_inicio AND @data_fim
	ORDER BY data_venda;
END;
GO

/*Consulta para verificar as vendas realizadas em um período específico*/
EXEC SP_Consultar_Vendas_Periodo
    @data_inicio = '2024-06-01',
    @data_fim = '2024-06-30';
GO

/*===========================================================
 PROCEDURE: SP_Consultar_Itens_Vendidos     
===========================================================*/
CREATE OR ALTER PROCEDURE SP_Inserir_Cliente
(
    @id_endereco INT,
    @nome VARCHAR(100),
    @cpf CHAR(11),
    @data_nascimento DATE,
    @telefone VARCHAR(15),
    @email VARCHAR(100)
)
AS
BEGIN

    SET NOCOUNT ON;

    BEGIN TRY

        INSERT INTO Cliente
        (
            id_endereco,
            nome,
            cpf,
            data_nascimento,
            telefone,
            email,
            data_cadastro,
            status
        )
        VALUES
        (
            @id_endereco,
            @nome,
            @cpf,
            @data_nascimento,
            @telefone,
            @email,
            GETDATE(),
            1
        );

        PRINT 'Cliente cadastrado com sucesso.';

    END TRY

    BEGIN CATCH

        PRINT 'Erro ao cadastrar cliente.';
        PRINT ERROR_MESSAGE();

    END CATCH

END;
GO

/*Insere um novo cliente na tabela Cliente*/
EXEC SP_Inserir_Cliente
    @id_endereco = 1,
    @nome = 'Maria Fernanda Souza',
    @cpf = '99999999999',
    @data_nascimento = '1995-04-18',
    @telefone = '11988887777',
    @email = 'maria@email.com';
GO

/*Consulta para verificar o cliente inserido na tabela Cliente*/
SELECT *
FROM Cliente
WHERE cpf = '99999999999';
GO

/*===========================================================
 PROCEDURE: SP_Registrar_Venda
===========================================================*/
CREATE OR ALTER PROCEDURE SP_Registrar_Venda
(
    @id_cliente INT,
    @id_funcionario INT,
    @id_loja INT,
    @id_forma_pagamento INT,
    @desconto DECIMAL(10,2),
    @valor_total DECIMAL(10,2)
)
AS
BEGIN

    SET NOCOUNT ON;

    BEGIN TRY

        BEGIN TRANSACTION;

        INSERT INTO Venda
        (
            id_cliente,
            id_funcionario,
            id_loja,
            id_forma_pagamento,
            data_venda,
            desconto,
            valor_total
        )
        VALUES
        (
            @id_cliente,
            @id_funcionario,
            @id_loja,
            @id_forma_pagamento,
            GETDATE(),
            @desconto,
            @valor_total
        );

        COMMIT TRANSACTION;

        PRINT 'Venda registrada com sucesso.';

    END TRY

    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        PRINT 'Erro ao registrar a venda.';
        PRINT ERROR_MESSAGE();

    END CATCH

END;
GO

/*Registra uma nova venda na tabela Venda*/
EXEC SP_Registrar_Venda
    @id_cliente = 1,
    @id_funcionario = 2,
    @id_loja = 1,
    @id_forma_pagamento = 2,
    @desconto = 10.00,
    @valor_total = 180.00;
GO

/*Consulta para verificar a venda registrada na tabela Venda*/
SELECT TOP (5) *
FROM Venda
ORDER BY id_venda DESC;
GO

/*===========================================================
 PROCEDURE: SP_Atualizar_Estoque
===========================================================*/
CREATE OR ALTER PROCEDURE SP_Atualizar_Estoque
(
    @id_produto INT,
    @id_loja INT,
    @quantidade INT
)
AS
BEGIN

    SET NOCOUNT ON;

    BEGIN TRY

        UPDATE Estoque
        SET quantidade_atual = quantidade_atual - @quantidade
        WHERE id_produto = @id_produto
          AND id_loja = @id_loja;

        PRINT 'Estoque atualizado com sucesso.';

    END TRY

    BEGIN CATCH

        PRINT 'Erro ao atualizar o estoque.';
        PRINT ERROR_MESSAGE();

    END CATCH

END;
GO

/*Atualiza o estoque de um produto específico em uma loja específica*/
EXEC SP_Atualizar_Estoque
    @id_produto = 1,
    @id_loja = 1,
    @quantidade = 2;
GO

/*Consulta para verificar o estoque atual de um produto específico*/
SELECT *
FROM vw_Estoque_Atual
WHERE id_produto = 1;
GO
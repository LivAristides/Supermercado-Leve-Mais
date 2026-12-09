/*===========================================================
 FUNCTION: FN_Calcular_Idade_Cliente
===========================================================*/
CREATE FUNCTION FN_Calcular_Idade_Cliente
(
    @data_nascimento DATE
)
RETURNS INT
AS
BEGIN

    DECLARE @idade INT;

    SET @idade = DATEDIFF(YEAR, @data_nascimento, GETDATE());

    IF (MONTH(@data_nascimento) > MONTH(GETDATE())
        OR
        (
            MONTH(@data_nascimento) = MONTH(GETDATE())
            AND DAY(@data_nascimento) > DAY(GETDATE())
        ))
    BEGIN
        SET @idade = @idade - 1;
    END

    RETURN @idade;

END;
GO

/*Consulta para verificar a idade de um cliente com base na data de nascimento*/

SELECT dbo.FN_Calcular_Idade_Cliente('1990-05-10') AS Idade;
GO

/*===========================================================
 FUNCTION: FN_Calcular_Valor_Item_Venda
===========================================================*/
CREATE FUNCTION FN_Calcular_Valor_Item_Venda
(
    @quantidade INT,
    @valor_unitario DECIMAL(10,2),
    @desconto DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
AS
BEGIN

    DECLARE @valor_final DECIMAL(10,2);

    SET @valor_final =
        (@quantidade * @valor_unitario) - @desconto;

    RETURN @valor_final;

END;
GO

/*Consulta para verificar o valor final de um item de venda com base na quantidade, valor unitário e desconto*/
SELECT dbo.FN_Calcular_Valor_Item_Venda
(
    5,
    10.00,
    3.00
) AS Valor_Final;
GO

/*===========================================================
 FUNCTION: FN_Verificar_Estoque
===========================================================*/
CREATE FUNCTION FN_Verificar_Estoque
(
    @quantidade_atual INT,
    @estoque_minimo INT
)
RETURNS VARCHAR(20)
AS
BEGIN

    DECLARE @situacao VARCHAR(20);

    IF @quantidade_atual <= @estoque_minimo
    BEGIN
        SET @situacao = 'ESTOQUE BAIXO';
    END
    ELSE
    BEGIN
        SET @situacao = 'ESTOQUE NORMAL';
    END

    RETURN @situacao;

END;
GO

/*Consulta para verificar a situação do estoque com base na quantidade atual e no estoque mínimo*/
SELECT dbo.FN_Verificar_Estoque(5,10) AS Situacao;
GO

/*===========================================================
 FUNCTION: FN_Tempo_Cadastro_Cliente
===========================================================*/
CREATE FUNCTION FN_Tempo_Cadastro_Cliente
(
    @data_cadastro DATE
)
RETURNS INT
AS
BEGIN

    DECLARE @tempo_cadastro INT;

    SET @tempo_cadastro =
        DATEDIFF(YEAR, @data_cadastro, GETDATE());

    IF (
        MONTH(@data_cadastro) > MONTH(GETDATE())
        OR
        (
            MONTH(@data_cadastro) = MONTH(GETDATE())
            AND DAY(@data_cadastro) > DAY(GETDATE())
        )
    )
    BEGIN
        SET @tempo_cadastro = @tempo_cadastro - 1;
    END

    RETURN @tempo_cadastro;

END;
GO

/*Consulta para verificar o tempo de cadastro de um cliente com base na data de cadastro*/
SELECT dbo.FN_Tempo_Cadastro_Cliente('2024-01-10') 
AS Anos_Cliente;
GO
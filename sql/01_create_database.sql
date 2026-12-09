/*===========================================================
 Projeto : Supermercado Leve Mais
 Autor   : Lívia
 Script  : 01_create_database.sql
 Objetivo: Criação do banco de dados
===========================================================*/

-- Caso o banco já exista, remove-o
IF EXISTS (
    SELECT *
    FROM sys.databases
    WHERE name = 'SupermercadoLeveMais'
)
BEGIN
    ALTER DATABASE SupermercadoLeveMais SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE SupermercadoLeveMais;
END
GO

-- Criação do banco
CREATE DATABASE SupermercadoLeveMais;
GO

-- Seleciona o banco criado
USE SupermercadoLeveMais;
GO

Print 'Banco SupermercadoLeveMais criado com sucesso.'
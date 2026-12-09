/*===========================================================
 TABELA: ESTADO
===========================================================*/
CREATE TABLE Estado (
    id_estado INT           IDENTITY (1, 1),
    nome      VARCHAR (100) NOT NULL,
    sigla     CHAR (2)      NOT NULL
);


GO
/*===========================================================
 TABELA: CIDADE
===========================================================*/
CREATE TABLE Cidade (
    id_cidade INT           IDENTITY (1, 1),
    id_estado INT          ,
    nome      VARCHAR (100) NOT NULL
);


GO
/*===========================================================
 TABELA: ENDEREÇO
===========================================================*/
CREATE TABLE Endereco (
    id_endereco INT           IDENTITY (1, 1),
    id_cidade   INT          ,
    logradouro  VARCHAR (150) NOT NULL,
    numero      VARCHAR (10)  NOT NULL,
    bairro      VARCHAR (100) NOT NULL,
    cep         CHAR (8)      NOT NULL,
    complemento VARCHAR (100)
);


GO
/*===========================================================
 TABELA: LOJA
===========================================================*/
CREATE TABLE Loja (
    id_loja       INT           IDENTITY (1, 1),
    id_endereco   INT          ,
    nome          VARCHAR (100) NOT NULL,
    data_abertura DATE          NOT NULL,
    status        BIT           NOT NULL
);


GO
/*===========================================================
 TABELA: CARGO
===========================================================*/
CREATE TABLE Cargo (
    id_cargo  INT           IDENTITY (1, 1),
    nome      VARCHAR (100) NOT NULL,
    descricao VARCHAR (255)
);


GO
/*===========================================================
 TABELA: FUNCIONÁRIO
===========================================================*/
CREATE TABLE Funcionario (
    id_funcionario INT             IDENTITY (1, 1),
    id_loja        INT            ,
    id_cargo       INT            ,
    nome           VARCHAR (150)   NOT NULL,
    cpf            CHAR (11)       NOT NULL,
    salario        DECIMAL (18, 2) NOT NULL,
    data_admissao  DATE            NOT NULL,
    status         BIT             NOT NULL
);


GO
/*===========================================================
 TABELA: CLIENTE
===========================================================*/
CREATE TABLE Cliente (
    id_cliente      INT           IDENTITY (1, 1),
    id_endereco     INT          ,
    nome            VARCHAR (150) NOT NULL,
    cpf             CHAR (11)     NOT NULL,
    data_nascimento DATE         ,
    telefone        VARCHAR (20) ,
    email           VARCHAR (150),
    data_cadastro   DATE          NOT NULL,
    status          BIT           NOT NULL
);


GO
/*===========================================================
 TABELA: DEPARTAMENTO
===========================================================*/
CREATE TABLE Departamento (
    id_departamento INT           IDENTITY (1, 1),
    nome            VARCHAR (100) NOT NULL,
    descricao       VARCHAR (255)
);


GO
/*===========================================================
 TABELA: CATEGORIA
===========================================================*/
CREATE TABLE Categoria (
    id_categoria    INT           IDENTITY (1, 1),
    id_departamento INT          ,
    nome            VARCHAR (100) NOT NULL,
    descricao       VARCHAR (255)
);


GO
/*===========================================================
 TABELA: FABRICANTE
===========================================================*/
CREATE TABLE Fabricante (
    id_fabricante INT           IDENTITY (1, 1),
    nome          VARCHAR (150) NOT NULL,
    cnpj          CHAR (14)    
);


GO
/*===========================================================
 TABELA: MARCA
===========================================================*/
CREATE TABLE Marca (
    id_marca      INT           IDENTITY (1, 1),
    id_fabricante INT          ,
    nome          VARCHAR (100) NOT NULL
);


GO
/*===========================================================
 TABELA: UNIDADE_MEDIDA
===========================================================*/
CREATE TABLE Unidade_Medida (
    id_unidade_medida INT          IDENTITY (1, 1),
    sigla             VARCHAR (10) NOT NULL,
    descricao         VARCHAR (50) NOT NULL
);


GO
/*===========================================================
 TABELA: FORNECEDOR
===========================================================*/
CREATE TABLE Fornecedor (
    id_fornEcedor INT           IDENTITY (1, 1),
    id_endereco   INT          ,
    razao_social  VARCHAR (150) NOT NULL,
    nome_fantasia VARCHAR (150),
    cnpj          CHAR (14)     NOT NULL,
    telefone      VARCHAR (20) ,
    email         VARCHAR (150),
    status        BIT           NOT NULL
);


GO
/*===========================================================
 TABELA: PRODUTO
===========================================================*/
CREATE TABLE Produto (
    id_produto        INT             IDENTITY (1, 1),
    id_categoria      INT            ,
    id_marca          INT            ,
    id_unidade_medida INT            ,
    nome              VARCHAR (150)   NOT NULL,
    codigo_barras     VARCHAR (20)    NOT NULL,
    custo             DECIMAL (18, 2) NOT NULL,
    preco_venda       DECIMAL (18, 2) NOT NULL,
    estoque_minimo    DECIMAL (18, 3) NOT NULL,
    status            BIT             NOT NULL
);


GO
/*===========================================================
 TABELA: PRODUTO_FORNECEDOR
===========================================================*/
CREATE TABLE Produto_Fornecedor (
    id_produto_fornecedor INT             IDENTITY (1, 1),
    id_produto            INT            ,
    id_fornecedor         INT            ,
    preco_compra          DECIMAL (18, 2) NOT NULL,
    fornecedor_principal  BIT             NOT NULL
);


GO
/*===========================================================
 TABELA: PROMOÇÃO
===========================================================*/
CREATE TABLE Promocao (
    id_promocao   INT           IDENTITY (1, 1),
    nome          VARCHAR (100) NOT NULL,
    data_inicio   DATE          NOT NULL,
    data_fim      DATE          NOT NULL,
    tipo_desconto CHAR (1)      NOT NULL,
    status        BIT           NOT NULL
);


GO
/*===========================================================
 TABELA: PRODUTO_PROMOÇÃO
===========================================================*/
CREATE TABLE Produto_Promocao (
    id_produto_promocao INT             IDENTITY (1, 1),
    id_produto          INT            ,
    id_promocao         INT            ,
    desconto            DECIMAL (10, 2) NOT NULL
);


GO
/*===========================================================
 TABELA: FORMA_PAGAMENTO
===========================================================*/
CREATE TABLE Forma_Pagamento (
    id_forma_pagamento INT          IDENTITY (1, 1),
    descricao          VARCHAR (50) NOT NULL
);


GO
/*===========================================================
 TABELA: COMPRA
===========================================================*/
CREATE TABLE Compra (
    id_compra     INT             IDENTITY (1, 1),
    id_fornecedor INT            ,
    data_compra   DATETIME2       NOT NULL,
    valor_total   DECIMAL (18, 2) NOT NULL
);


GO
/*===========================================================
 TABELA: ITEM_COMPRA
===========================================================*/
CREATE TABLE Item_Compra (
    id_item_compra INT             IDENTITY (1, 1),
    id_compra      INT            ,
    id_produto     INT            ,
    quantidade     DECIMAL (18, 3) NOT NULL,
    valor_unitario DECIMAL (18, 2) NOT NULL
);


GO
/*===========================================================
 TABELA: VENDA
===========================================================*/
CREATE TABLE Venda (
    id_venda           INT             IDENTITY (1, 1),
    id_cliente         INT            ,
    id_funcionario     INT            ,
    id_loja            INT            ,
    id_forma_pagamento INT            ,
    data_venda         DATETIME2       NOT NULL,
    desconto           DECIMAL (18, 2) NOT NULL,
    valor_total        DECIMAL (18, 2) NOT NULL
);


GO
/*===========================================================
 TABELA: ITEM_VENDA
===========================================================*/
CREATE TABLE Item_Venda (
    id_item_venda  INT             IDENTITY (1, 1),
    id_venda       INT            ,
    id_produto     INT            ,
    quantidade     DECIMAL (18, 3) NOT NULL,
    valor_unitario DECIMAL (18, 2) NOT NULL,
    desconto       DECIMAL (18, 2) NOT NULL
);


GO
/*===========================================================
 TABELA: ESTOQUE
===========================================================*/
CREATE TABLE Estoque (
    id_estoque       INT             IDENTITY (1, 1),
    id_loja          INT            ,
    id_produto       INT            ,
    quantidade_atual DECIMAL (18, 3) NOT NULL,
    estoque_minimo   DECIMAL (18, 3) NOT NULL
);


GO
/*===========================================================
 TABELA: MOVIMENTACAO_ESTOQUE
===========================================================*/
CREATE TABLE Movimentacao_Estoque (
    id_movimentacao   INT             IDENTITY (1, 1),
    id_produto        INT            ,
    id_loja           INT            ,
    tipo_movimentacao CHAR (1)        NOT NULL,
    quantidade        DECIMAL (18, 3) NOT NULL,
    data_movimentacao DATETIME2       NOT NULL,
    observacao        VARCHAR (255)  
);


GO
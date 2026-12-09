/******************************************************************************
 * Projeto : Supermercado Leve Mais
 * Arquivo : 03_constraints.sql
 * Descrição:
 * Criação das constraints do banco de dados.
 ******************************************************************************/

USE SupermercadoLeveMais;
GO


-- ============================================================================
-- PRIMARY KEYS
-- ============================================================================

ALTER TABLE Estado
ADD CONSTRAINT PK_Estado
PRIMARY KEY (id_estado);
GO

ALTER TABLE Cidade
ADD CONSTRAINT PK_Cidade
PRIMARY KEY (id_cidade);
GO

ALTER TABLE Endereco
ADD CONSTRAINT PK_Endereco
PRIMARY KEY (id_endereco);
GO

ALTER TABLE Loja
ADD CONSTRAINT PK_Loja
PRIMARY KEY (id_loja);
GO

ALTER TABLE Cargo
ADD CONSTRAINT PK_Cargo
PRIMARY KEY (id_cargo);
GO

ALTER TABLE Funcionario
ADD CONSTRAINT PK_Funcionario
PRIMARY KEY (id_funcionario);
GO

ALTER TABLE Cliente
ADD CONSTRAINT PK_Cliente
PRIMARY KEY (id_cliente);
GO

ALTER TABLE Departamento
ADD CONSTRAINT PK_Departamento
PRIMARY KEY (id_departamento);
GO

ALTER TABLE Categoria
ADD CONSTRAINT PK_Categoria
PRIMARY KEY (id_categoria);
GO

ALTER TABLE Fabricante
ADD CONSTRAINT PK_Fabricante
PRIMARY KEY (id_fabricante);
GO

ALTER TABLE Marca
ADD CONSTRAINT PK_Marca
PRIMARY KEY (id_marca);
GO

ALTER TABLE Unidade_Medida
ADD CONSTRAINT PK_Unidade_Medida
PRIMARY KEY (id_unidade_medida);
GO

ALTER TABLE Fornecedor
ADD CONSTRAINT PK_Fornecedor
PRIMARY KEY (id_fornecedor);
GO

ALTER TABLE Produto
ADD CONSTRAINT PK_Produto
PRIMARY KEY (id_produto);
GO

ALTER TABLE Produto_Fornecedor
ADD CONSTRAINT PK_Produto_Fornecedor
PRIMARY KEY (id_produto_fornecedor);
GO

ALTER TABLE Promocao
ADD CONSTRAINT PK_Promocao
PRIMARY KEY (id_promocao);
GO

ALTER TABLE Produto_Promocao
ADD CONSTRAINT PK_Produto_Promocao
PRIMARY KEY (id_produto_promocao);
GO

ALTER TABLE Forma_Pagamento
ADD CONSTRAINT PK_Forma_Pagamento
PRIMARY KEY (id_forma_pagamento);
GO

ALTER TABLE Compra
ADD CONSTRAINT PK_Compra
PRIMARY KEY (id_compra);
GO

ALTER TABLE Item_Compra
ADD CONSTRAINT PK_Item_Compra
PRIMARY KEY (id_item_compra);
GO

ALTER TABLE Venda
ADD CONSTRAINT PK_Venda
PRIMARY KEY (id_venda);
GO

ALTER TABLE Item_Venda
ADD CONSTRAINT PK_Item_Venda
PRIMARY KEY (id_item_venda);
GO

ALTER TABLE Estoque
ADD CONSTRAINT PK_Estoque
PRIMARY KEY (id_estoque);
GO

ALTER TABLE Movimentacao_Estoque
ADD CONSTRAINT PK_Movimentacao_Estoque
PRIMARY KEY (id_movimentacao);
GO


-- ============================================================================
-- FOREIGN KEYS
-- ============================================================================

ALTER TABLE Cidade
ADD CONSTRAINT FK_Cidade_Estado
FOREIGN KEY (id_estado)
REFERENCES Estado(id_estado);
GO

ALTER TABLE Endereco
ADD CONSTRAINT FK_Endereco_Cidade
FOREIGN KEY (id_cidade)
REFERENCES Cidade(id_cidade);
GO

ALTER TABLE Loja
ADD CONSTRAINT FK_Loja_Endereco
FOREIGN KEY (id_endereco)
REFERENCES Endereco(id_endereco);
GO

ALTER TABLE Funcionario
ADD CONSTRAINT FK_Funcionario_Loja
FOREIGN KEY (id_loja)
REFERENCES Loja(id_loja);
GO

ALTER TABLE Funcionario
ADD CONSTRAINT FK_Funcionario_Cargo
FOREIGN KEY (id_cargo)
REFERENCES Cargo(id_cargo);
GO

ALTER TABLE Cliente
ADD CONSTRAINT FK_Cliente_Endereco
FOREIGN KEY (id_endereco)
REFERENCES Endereco(id_endereco);
GO

ALTER TABLE Categoria
ADD CONSTRAINT FK_Categoria_Departamento
FOREIGN KEY (id_departamento)
REFERENCES Departamento(id_departamento);
GO

ALTER TABLE Marca
ADD CONSTRAINT FK_Marca_Fabricante
FOREIGN KEY (id_fabricante)
REFERENCES Fabricante(id_fabricante);
GO

ALTER TABLE Fornecedor
ADD CONSTRAINT FK_Fornecedor_Endereco
FOREIGN KEY (id_endereco)
REFERENCES Endereco(id_endereco);
GO

ALTER TABLE Produto
ADD CONSTRAINT FK_Produto_Categoria
FOREIGN KEY (id_categoria)
REFERENCES Categoria(id_categoria);
GO

ALTER TABLE Produto
ADD CONSTRAINT FK_Produto_Marca
FOREIGN KEY (id_marca)
REFERENCES Marca(id_marca);
GO

ALTER TABLE Produto
ADD CONSTRAINT FK_Produto_Unidade_Medida
FOREIGN KEY (id_unidade_medida)
REFERENCES Unidade_Medida(id_unidade_medida);
GO

ALTER TABLE Produto_Fornecedor
ADD CONSTRAINT FK_ProdutoFornecedor_Produto
FOREIGN KEY (id_produto)
REFERENCES Produto(id_produto);
GO

ALTER TABLE Produto_Fornecedor
ADD CONSTRAINT FK_ProdutoFornecedor_Fornecedor
FOREIGN KEY (id_fornecedor)
REFERENCES Fornecedor(id_fornecedor);
GO

ALTER TABLE Produto_Promocao
ADD CONSTRAINT FK_ProdutoPromocao_Produto
FOREIGN KEY (id_produto)
REFERENCES Produto(id_produto);
GO

ALTER TABLE Produto_Promocao
ADD CONSTRAINT FK_ProdutoPromocao_Promocao
FOREIGN KEY (id_promocao)
REFERENCES Promocao(id_promocao);
GO

ALTER TABLE Compra
ADD CONSTRAINT FK_Compra_Fornecedor
FOREIGN KEY (id_fornecedor)
REFERENCES Fornecedor(id_fornecedor);
GO

ALTER TABLE Item_Compra
ADD CONSTRAINT FK_ItemCompra_Compra
FOREIGN KEY (id_compra)
REFERENCES Compra(id_compra);
GO

ALTER TABLE Item_Compra
ADD CONSTRAINT FK_ItemCompra_Produto
FOREIGN KEY (id_produto)
REFERENCES Produto(id_produto);
GO

ALTER TABLE Venda
ADD CONSTRAINT FK_Venda_Cliente
FOREIGN KEY (id_cliente)
REFERENCES Cliente(id_cliente);
GO

ALTER TABLE Venda
ADD CONSTRAINT FK_Venda_Funcionario
FOREIGN KEY (id_funcionario)
REFERENCES Funcionario(id_funcionario);
GO

ALTER TABLE Venda
ADD CONSTRAINT FK_Venda_Loja
FOREIGN KEY (id_loja)
REFERENCES Loja(id_loja);
GO

ALTER TABLE Venda
ADD CONSTRAINT FK_Venda_FormaPagamento
FOREIGN KEY (id_forma_pagamento)
REFERENCES Forma_Pagamento(id_forma_pagamento);
GO

ALTER TABLE Item_Venda
ADD CONSTRAINT FK_ItemVenda_Venda
FOREIGN KEY (id_venda)
REFERENCES Venda(id_venda);
GO

ALTER TABLE Item_Venda
ADD CONSTRAINT FK_ItemVenda_Produto
FOREIGN KEY (id_produto)
REFERENCES Produto(id_produto);
GO

ALTER TABLE Estoque
ADD CONSTRAINT FK_Estoque_Loja
FOREIGN KEY (id_loja)
REFERENCES Loja(id_loja);
GO

ALTER TABLE Estoque
ADD CONSTRAINT FK_Estoque_Produto
FOREIGN KEY (id_produto)
REFERENCES Produto(id_produto);
GO

ALTER TABLE Movimentacao_Estoque
ADD CONSTRAINT FK_MovimentacaoEstoque_Produto
FOREIGN KEY (id_produto)
REFERENCES Produto(id_produto);
GO

ALTER TABLE Movimentacao_Estoque
ADD CONSTRAINT FK_MovimentacaoEstoque_Loja
FOREIGN KEY (id_loja)
REFERENCES Loja(id_loja);
GO


-- ============================================================================
-- UNIQUE
-- ============================================================================

ALTER TABLE Estado
ADD CONSTRAINT UQ_Estado_Sigla
UNIQUE(sigla);
GO

ALTER TABLE Cliente
ADD CONSTRAINT UQ_Cliente_CPF
UNIQUE(cpf);
GO

ALTER TABLE Funcionario
ADD CONSTRAINT UQ_Funcionario_CPF
UNIQUE(cpf);
GO

ALTER TABLE Fornecedor
ADD CONSTRAINT UQ_Fornecedor_CNPJ
UNIQUE(cnpj);
GO

ALTER TABLE Fabricante
ADD CONSTRAINT UQ_Fabricante_CNPJ
UNIQUE(cnpj);
GO

ALTER TABLE Produto
ADD CONSTRAINT UQ_Produto_Codigo_Barras
UNIQUE(codigo_barras);
GO


-- ============================================================================
-- CHECK
-- ============================================================================

ALTER TABLE Promocao
ADD CONSTRAINT CK_Promocao_Tipo_Desconto
CHECK(tipo_desconto IN ('P','V'));
GO

ALTER TABLE Movimentacao_Estoque
ADD CONSTRAINT CK_Movimentacao_Tipo
CHECK(tipo_movimentacao IN ('E','S'));
GO


-- ============================================================================
-- DEFAULT
-- ============================================================================

ALTER TABLE Loja
ADD CONSTRAINT DF_Loja_Status
DEFAULT 1 FOR status;
GO

ALTER TABLE Cliente
ADD CONSTRAINT DF_Cliente_Status
DEFAULT 1 FOR status;
GO

ALTER TABLE Funcionario
ADD CONSTRAINT DF_Funcionario_Status
DEFAULT 1 FOR status;
GO

ALTER TABLE Produto
ADD CONSTRAINT DF_Produto_Status
DEFAULT 1 FOR status;
GO

ALTER TABLE Fornecedor
ADD CONSTRAINT DF_Fornecedor_Status
DEFAULT 1 FOR status;
GO

ALTER TABLE Estoque
ADD CONSTRAINT DF_Estoque_Quantidade
DEFAULT 0 FOR quantidade_atual;
GO
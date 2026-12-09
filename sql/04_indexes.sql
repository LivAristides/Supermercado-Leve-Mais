CREATE INDEX IX_Cliente_Nome
    ON Cliente(nome);


GO
CREATE INDEX IX_Produto_Nome
    ON Produto(nome);


GO
CREATE INDEX IX_Produto_Id_Categoria
    ON Produto(id_categoria);


GO
CREATE INDEX IX_Venda_Data_Venda
    ON Venda(data_venda);


GO
CREATE INDEX IX_Venda_Id_Cliente
    ON Venda(id_cliente);


GO
CREATE INDEX IX_Venda_Id_Funcionario
    ON Venda(id_funcionario);


GO
CREATE INDEX IX_Venda_Id_Loja_Data
    ON Venda(id_loja, data_venda);


GO
CREATE INDEX IX_Compra_Data_Compra
    ON Compra(data_compra);


GO
CREATE INDEX IX_Compra_Id_Fornecedor
    ON Compra(id_fornecedor);


GO
CREATE INDEX IX_Estoque_Id_Produto
    ON Estoque(id_produto);


GO
CREATE INDEX IX_Estoque_Id_Loja
    ON Estoque(id_loja);


GO
CREATE INDEX IX_Movimentacao_Estoque_Data_Movimentacao
    ON Movimentacao_Estoque(data_movimentacao);


GO
CREATE INDEX IX_Movimentacao_Estoque_Id_Produto
    ON Movimentacao_Estoque(id_produto);


GO
CREATE INDEX IX_Movimentacao_Estoque_Id_Loja
    ON Movimentacao_Estoque(id_loja);
/*===========================================================
 INSERT: ESTADO
===========================================================*/
INSERT INTO Estado(nome, sigla)
VALUES
('São Paulo', 'SP'),
('Rio de Janeiro', 'RJ'),
('Minas Gerais', 'MG'),
('Paraná', 'PR'),
('Bahia', 'BA');
GO

/*===========================================================
 INSERT: CIDADE
===========================================================*/
INSERT INTO Cidade(id_estado, nome)
VALUES
(1, 'Salto'),
(1, 'Campinas'),
(2, 'Rio de Janeiro'),
(2, 'Niterói'),
(3, 'Belo Horizonte'),
(3, 'Uberlândia'),
(4, 'Curitiba'),
(4, 'Londrina'),
(5, 'Salvador'),
(5, 'Feira de Santana');
GO

/*===========================================================
 INSERT: ENDEREÇO
===========================================================*/
INSERT INTO Endereco
(id_cidade, logradouro, numero, bairro, cep, complemento)
VALUES
(1, 'Rua das Flores', '100', 'Centro', '13320000', NULL),
(1, 'Avenida Getúlio Vargas', '250', 'Jardim Europa', '13321000', 'Casa'),
(2, 'Rua das Palmeiras', '500', 'Centro', '13010000', NULL),
(2, 'Avenida Brasil', '800', 'Jardim América', '13050000', 'Sala 02'),
(3, 'Rua Visconde de Pirajá', '120', 'Ipanema', '22410000', NULL),
(4, 'Rua da Praia', '300', 'Centro', '24020000', NULL),
(5, 'Avenida Afonso Pena', '900', 'Centro', '30130000', 'Apartamento 101'),
(6, 'Rua Goiás', '450', 'Santa Mônica', '38400000', NULL),
(7, 'Rua XV de Novembro', '700', 'Centro', '80020000', NULL),
(9, 'Avenida Sete de Setembro', '1500', 'Barra', '40130000', 'Loja');
GO

/*===========================================================
 INSERT: LOJA
===========================================================*/
INSERT INTO Loja
(id_endereco, nome, data_abertura, status)
VALUES
(1, 'Supermercado Leve Mais - Centro', '2020-05-10', 1),
(3, 'Supermercado Leve Mais - Campinas', '2021-08-15', 1),
(7, 'Supermercado Leve Mais - Belo Horizonte', '2022-03-20', 1),
(2, 'Supermercado Leve Mais - Jardim Europa', '2021-02-15', 1),
(4, 'Supermercado Leve Mais - Jardim América', '2021-11-20', 1),
(5, 'Supermercado Leve Mais - Ipanema', '2022-06-10', 1),
(6, 'Supermercado Leve Mais - Niterói Centro', '2022-09-05', 1),
(8, 'Supermercado Leve Mais - Uberlândia', '2023-01-25', 1),
(9, 'Supermercado Leve Mais - Curitiba Centro', '2023-07-15', 1),
(10, 'Supermercado Leve Mais - Salvador Barra', '2024-03-10', 1);
GO

/*===========================================================
 INSERT: CARGO
===========================================================*/
INSERT INTO Cargo
(nome, descricao)
VALUES
('Gerente', 'Responsável pela gestão da unidade'),
('Caixa', 'Atendimento ao cliente e registro de vendas'),
('Estoquista', 'Controle de estoque e reposição'),
('Comprador', 'Responsável pelas compras e fornecedores'),
('Auxiliar Administrativo', 'Atividades administrativas'),
('Supervisor', 'Supervisão das operações da loja');
GO

/*===========================================================
 INSERT: FUNCIONÁRIO
===========================================================*/
INSERT INTO Funcionario
(id_loja, id_cargo, nome, cpf, salario, data_admissao, status)
VALUES
(1, 1, 'Carlos Eduardo Silva', '11111111101', 6500.00, '2020-06-01', 1),
(1, 2, 'Mariana Oliveira Santos', '11111111102', 2200.00, '2021-01-15', 1),
(1, 2, 'João Pedro Alves', '11111111103', 2200.00, '2021-03-10', 1),
(1, 3, 'Fernanda Costa Lima', '11111111104', 2800.00, '2020-09-20', 1),
(1, 4, 'Ricardo Martins Souza', '11111111105', 4500.00, '2022-02-01', 1),

(2, 1, 'Patrícia Gomes Rocha', '11111111106', 6500.00, '2021-09-01', 1),
(2, 2, 'Lucas Ferreira Melo', '11111111107', 2200.00, '2022-01-10', 1),
(2, 3, 'Ana Beatriz Santos', '11111111108', 2800.00, '2022-04-05', 1),
(2, 5, 'Marcos Vinicius Pereira', '11111111109', 2500.00, '2023-02-15', 1),
(2, 6, 'Juliana Ribeiro Alves', '11111111110', 3800.00, '2023-05-20', 1),

(3, 1, 'Roberto Almeida Souza', '11111111111', 6500.00, '2022-04-01', 1),
(3, 2, 'Camila Mendes Rocha', '11111111112', 2200.00, '2023-01-05', 1),
(3, 3, 'Felipe Martins Lima', '11111111113', 2800.00, '2023-03-12', 1),
(3, 4, 'Bruno Carvalho Silva', '11111111114', 4500.00, '2023-06-10', 1),
(3, 5, 'Larissa Souza Costa', '11111111115', 2500.00, '2024-01-20', 1),
(4, 1, 'Marcelo Ribeiro Santos', '11111111116', 6500.00, '2024-02-01', 1),
(4, 2, 'Renata Alves Costa', '11111111117', 2200.00, '2024-02-15', 1),
(4, 3, 'Diego Martins Souza', '11111111118', 2800.00, '2024-03-01', 1),

(5, 1, 'Paulo Henrique Lima', '11111111119', 6500.00, '2024-03-10', 1),
(5, 2, 'Amanda Ferreira Silva', '11111111120', 2200.00, '2024-03-20', 1),
(5, 3, 'Thiago Oliveira Santos', '11111111121', 2800.00, '2024-04-01', 1),

(6, 1, 'Renato Carvalho Alves', '11111111122', 6500.00, '2024-04-10', 1),
(6, 2, 'Beatriz Mendes Rocha', '11111111123', 2200.00, '2024-04-20', 1),
(6, 3, 'Gustavo Pereira Lima', '11111111124', 2800.00, '2024-05-01', 1),

(7, 1, 'Sergio Almeida Costa', '11111111125', 6500.00, '2024-05-10', 1),
(7, 2, 'Mariana Souza Alves', '11111111126', 2200.00, '2024-05-20', 1),
(7, 3, 'Rafael Gomes Silva', '11111111127', 2800.00, '2024-06-01', 1),

(8, 2, 'Leticia Martins Rocha', '11111111128', 2200.00, '2024-06-10', 1),
(9, 3, 'Victor Hugo Santos', '11111111129', 2800.00, '2024-07-01', 1),
(10, 2, 'Isabela Fernandes Lima', '11111111130', 2200.00, '2024-07-15', 1);
GO

/*===========================================================
 INSERT: CLIENTE
===========================================================*/
INSERT INTO Cliente
(id_endereco, nome, cpf, data_nascimento, telefone, email, data_cadastro, status)
VALUES
(2, 'Ana Paula Martins', '22222222201', '1990-05-10', '11999990001', 'ana@email.com', '2024-01-10', 1),
(4, 'Bruno Henrique Costa', '22222222202', '1985-08-20', '11999990002', 'bruno@email.com', '2024-01-12', 1),
(5, 'Carla Mendes Silva', '22222222203', '1995-03-15', '21999990003', 'carla@email.com', '2024-02-01', 1),
(6, 'Daniel Oliveira', '22222222204', '1988-07-25', '21999990004', 'daniel@email.com', '2024-02-10', 1),
(7, 'Eduardo Santos', '22222222205', '1992-11-30', '31999990005', 'eduardo@email.com', '2024-03-05', 1),
(8, 'Fernanda Alves', '22222222206', '1998-02-12', '31999990006', 'fernanda@email.com', '2024-03-15', 1),
(9, 'Gabriel Souza', '22222222207', '1991-09-18', '41999990007', 'gabriel@email.com', '2024-04-01', 1),
(10, 'Helena Ribeiro', '22222222208', '1987-12-05', '71999990008', 'helena@email.com', '2024-04-10', 1),
(1, 'Igor Almeida', '22222222209', '1993-06-22', '11999990009', 'igor@email.com', '2024-05-01', 1),
(3, 'Juliana Castro', '22222222210', '1996-04-17', '11999990010', 'juliana@email.com', '2024-05-15', 1);
GO


/*===========================================================
 INSERT: DEPARTAMENTO
===========================================================*/
INSERT INTO Departamento
(nome, descricao)
VALUES
('Mercearia', 'Produtos alimentícios não perecíveis'),
('Bebidas', 'Refrigerantes, sucos e bebidas em geral'),
('Hortifruti', 'Frutas, legumes e verduras'),
('Carnes', 'Carnes bovinas, suínas e aves'),
('Laticínios', 'Leites, queijos e derivados'),
('Limpeza', 'Produtos para limpeza doméstica'),
('Higiene', 'Produtos de higiene pessoal'),
('Padaria', 'Pães e produtos de panificação');
GO


/*===========================================================
 INSERT: CATEGORIA
===========================================================*/
INSERT INTO Categoria
(id_departamento, nome, descricao)
VALUES
(1, 'Arroz e Grãos', 'Arroz, feijão e cereais'),
(1, 'Massas', 'Macarrão e massas alimentícias'),
(1, 'Enlatados', 'Produtos em conserva'),

(2, 'Refrigerantes', 'Bebidas gaseificadas'),
(2, 'Sucos', 'Sucos naturais e industrializados'),
(2, 'Águas', 'Água mineral'),

(3, 'Frutas', 'Frutas frescas'),
(3, 'Verduras', 'Verduras e folhas'),

(4, 'Carne Bovina', 'Cortes bovinos'),
(4, 'Frango', 'Carnes de frango'),

(5, 'Leites', 'Leites e bebidas lácteas'),
(5, 'Queijos', 'Queijos diversos'),

(6, 'Detergentes', 'Produtos para lavar louças'),
(6, 'Limpeza Geral', 'Produtos de limpeza'),

(7, 'Higiene Bucal', 'Escovas e cremes dentais'),
(7, 'Higiene Corporal', 'Sabonetes e shampoos'),

(8, 'Pães', 'Pães diversos'),
(8, 'Bolos', 'Bolos e doces'),

(1, 'Café', 'Cafés e derivados'),
(2, 'Energéticos', 'Bebidas energéticas');
GO

/*===========================================================
 INSERT: FABRICANTE
===========================================================*/
INSERT INTO Fabricante
(nome, cnpj)
VALUES
('Alimentos Brasil LTDA', '12345678000101'),
('Bebidas Leve LTDA', '12345678000102'),
('Frutas do Campo LTDA', '12345678000103'),
('Carnes Premium LTDA', '12345678000104'),
('Laticínios Minas LTDA', '12345678000105'),
('Limpeza Total LTDA', '12345678000106'),
('Higiene Brasil LTDA', '12345678000107'),
('Padaria Nacional LTDA', '12345678000108'),
('Café Especial LTDA', '12345678000109'),
('Energia Brasil LTDA', '12345678000110');
GO


/*===========================================================
 INSERT: MARCA
===========================================================*/
INSERT INTO Marca
(id_fabricante, nome)
VALUES
(1, 'Bom Campo'),
(2, 'Refresca'),
(3, 'Campo Verde'),
(4, 'Boi Forte'),
(5, 'Minas Leite'),
(6, 'Limpa Fácil'),
(7, 'Vida Mais'),
(8, 'Pão Dourado'),
(9, 'Café Real'),
(10, 'Power Energy');
GO


/*===========================================================
 INSERT: UNIDADE_MEDIDA
===========================================================*/
INSERT INTO Unidade_Medida
(sigla, descricao)
VALUES
('UN', 'Unidade'),
('KG', 'Quilograma'),
('LT', 'Litro'),
('CX', 'Caixa'),
('PC', 'Pacote');
GO

/*===========================================================
 INSERT: FORNECEDOR
===========================================================*/
INSERT INTO Fornecedor
(id_endereco, razao_social, nome_fantasia, cnpj, telefone, email, status)
VALUES
(1, 'Alimentos Brasil LTDA', 'Alimentos Brasil', '33333333000101', '11333330001', 'contato@alimentosbrasil.com', 1),
(2, 'Bebidas Leve LTDA', 'Bebidas Leve', '33333333000102', '11333330002', 'contato@bebidasleve.com', 1),
(3, 'Frutas do Campo LTDA', 'Frutas do Campo', '33333333000103', '19333330003', 'contato@frutasdocampo.com', 1),
(4, 'Carnes Premium LTDA', 'Carnes Premium', '33333333000104', '21333330004', 'contato@carnespremium.com', 1),
(5, 'Laticínios Minas LTDA', 'Minas Leite', '33333333000105', '31333330005', 'contato@minasleite.com', 1),
(6, 'Limpeza Total LTDA', 'Limpeza Total', '33333333000106', '41333330006', 'contato@limpezatotal.com', 1),
(7, 'Higiene Brasil LTDA', 'Higiene Brasil', '33333333000107', '71333330007', 'contato@higienebrasil.com', 1),
(8, 'Padaria Nacional LTDA', 'Pão Dourado', '33333333000108', '11333330008', 'contato@paodourado.com', 1),
(9, 'Café Especial LTDA', 'Café Real', '33333333000109', '19333330009', 'contato@caereal.com', 1),
(10, 'Energia Brasil LTDA', 'Power Energy', '33333333000110', '21333330010', 'contato@powerenergy.com', 1);
GO

/*===========================================================
 INSERT: PRODUTO
===========================================================*/
INSERT INTO Produto
(id_categoria, id_marca, id_unidade_medida, nome, codigo_barras, custo, preco_venda, estoque_minimo, status)
VALUES
(1,1,5,'Arroz Tipo 1 5kg','7891000000001',18.00,25.90,10,1),
(1,1,5,'Feijão Carioca 1kg','7891000000002',5.50,8.90,15,1),
(2,1,5,'Macarrão Espaguete 500g','7891000000003',2.50,4.99,20,1),

(4,2,2,'Refrigerante Cola 2L','7891000000004',5.00,8.50,20,1),
(5,2,3,'Suco de Laranja 1L','7891000000005',4.00,7.50,15,1),
(6,2,3,'Água Mineral 500ml','7891000000006',1.00,2.50,30,1),

(7,3,2,'Banana Prata KG','7891000000007',3.00,5.99,20,1),
(7,3,2,'Maçã Gala KG','7891000000008',4.00,7.99,20,1),

(9,4,2,'Carne Bovina Alcatra KG','7891000000009',25.00,39.90,10,1),
(10,4,2,'Frango Inteiro KG','7891000000010',7.00,11.90,15,1),

(11,5,3,'Leite Integral 1L','7891000000011',3.00,5.49,30,1),
(12,5,2,'Queijo Mussarela KG','7891000000012',22.00,35.90,10,1),

(13,6,3,'Detergente 500ml','7891000000013',1.50,3.49,20,1),
(14,6,3,'Desinfetante 1L','7891000000014',3.00,6.99,15,1),

(15,7,1,'Creme Dental 90g','7891000000015',2.00,5.99,20,1),
(16,7,1,'Sabonete 90g','7891000000016',1.00,2.99,25,1),

(17,8,1,'Pão Francês Unidade','7891000000017',0.30,0.80,50,1),
(18,8,1,'Bolo Chocolate Unidade','7891000000018',8.00,15.90,10,1),

(19,9,5,'Café Torrado 500g','7891000000019',8.00,14.90,20,1),
(20,10,3,'Energético 473ml','7891000000020',5.00,9.90,15,1),

(1,1,5,'Açúcar Refinado 1kg','7891000000021',3.00,5.50,20,1),
(1,1,5,'Farinha de Trigo 1kg','7891000000022',3.50,6.50,15,1),
(2,1,5,'Macarrão Penne 500g','7891000000023',2.80,5.20,20,1),

(4,4,2,'Carne Moída KG','7891000000024',20.00,32.90,10,1),
(5,2,3,'Suco Uva 1L','7891000000025',4.50,8.00,15,1),

(6,6,3,'Água Sanitária 1L','7891000000026',2.00,4.50,20,1),
(13,6,3,'Sabão Líquido 1L','7891000000027',5.00,9.90,15,1),

(15,7,1,'Escova Dental','7891000000028',3.00,7.99,20,1),
(16,7,1,'Shampoo 400ml','7891000000029',6.00,12.90,15,1),

(19,9,5,'Café Premium 500g','7891000000030',12.00,19.90,10,1);
GO

/*===========================================================
 INSERT: PRODUTO_FORNECEDOR
===========================================================*/
INSERT INTO Produto_Fornecedor
(id_produto, id_fornecedor, preco_compra, fornecedor_principal)
VALUES
(1,1,18.00,1),
(2,1,5.50,1),
(3,1,2.50,1),
(4,2,5.00,1),
(5,2,4.00,1),
(6,2,1.00,1),
(7,3,3.00,1),
(8,3,4.00,1),
(9,4,25.00,1),
(10,4,7.00,1),
(11,5,3.00,1),
(12,5,22.00,1),
(13,6,1.50,1),
(14,6,3.00,1),
(15,7,2.00,1),
(16,7,1.00,1),
(17,8,0.30,1),
(18,8,8.00,1),
(19,9,8.00,1),
(20,10,5.00,1);
GO

/*===========================================================
 INSERT: FORMA_PAGAMENTO
===========================================================*/
INSERT INTO Forma_Pagamento
(descricao)
VALUES
('Dinheiro'),
('Pix'),
('Cartão Crédito'),
('Cartão Débito'),
('Vale Alimentação');
GO

/*===========================================================
 INSERT: PROMOCAO
===========================================================*/
INSERT INTO Promocao
(nome, data_inicio, data_fim, tipo_desconto, status)
VALUES
('Semana do Consumidor', '2024-03-01', '2024-03-10', 'P', 1),
('Oferta de Inverno', '2024-06-01', '2024-06-30', 'P', 1),
('Queima de Estoque', '2024-12-01', '2024-12-31', 'V', 1);
GO

/*===========================================================
 INSERT: PRODUTO_PROMOCAO
===========================================================*/
INSERT INTO Produto_Promocao
(id_produto, id_promocao, desconto)
VALUES
(1,1,10),
(4,1,15),
(11,2,20),
(19,2,10),
(30,3,2.00);
GO

/*===========================================================
 INSERT: COMPRA
===========================================================*/
INSERT INTO Compra
(id_fornecedor, data_compra, valor_total)
VALUES
(1,'2024-01-10',5000.00),
(2,'2024-02-05',3500.00),
(5,'2024-03-15',4200.00),
(6,'2024-04-10',2500.00),
(9,'2024-05-20',3000.00);
GO

/*===========================================================
 INSERT: ITEM_COMPRA
===========================================================*/
INSERT INTO Item_Compra
(id_compra, id_produto, quantidade, valor_unitario)
VALUES
(1,1,100,18.00),
(1,2,100,5.50),
(1,3,150,2.50),

(2,4,80,5.00),
(2,5,70,4.00),
(2,6,200,1.00),

(3,11,100,3.00),
(3,12,50,22.00),

(4,13,100,1.50),
(4,14,80,3.00),

(5,19,100,8.00),
(5,30,50,12.00);
GO

/*===========================================================
 INSERT: VENDA
===========================================================*/
INSERT INTO Venda
(id_cliente, id_funcionario, id_loja, id_forma_pagamento, data_venda, desconto, valor_total)
VALUES
(1,2,1,2,'2024-06-01 10:30:00',0,150.00),
(2,3,1,3,'2024-06-02 15:20:00',5.00,220.00),
(3,7,2,1,'2024-06-03 09:15:00',0,90.00),
(4,12,3,4,'2024-06-05 18:40:00',10.00,300.00),
(5,17,4,2,'2024-06-08 11:10:00',0,180.00),
(6,22,6,5,'2024-06-10 14:30:00',5.00,250.00),
(7,27,8,3,'2024-06-12 16:00:00',0,120.00),
(8,30,10,2,'2024-06-15 19:20:00',15.00,400.00);
GO

/*===========================================================
 INSERT: ITEM_VENDA
===========================================================*/
INSERT INTO Item_Venda
(id_venda, id_produto, quantidade, valor_unitario, desconto)
VALUES
(1,1,2,25.90,0),
(1,11,5,5.49,0),
(2,4,3,8.50,5),
(2,19,2,14.90,0),

(3,7,5,5.99,0),
(3,6,10,2.50,0),

(4,9,3,39.90,10),
(4,12,2,35.90,0),

(5,17,20,0.80,0),
(5,18,2,15.90,0),

(6,13,5,3.49,0),
(6,14,5,6.99,5),

(7,20,6,9.90,0),
(7,30,2,19.90,0),

(8,2,10,8.90,10),
(8,3,5,4.99,0);
GO

/*===========================================================
 INSERT: ESTOQUE
===========================================================*/
INSERT INTO Estoque
(id_loja, id_produto, quantidade_atual, estoque_minimo)
VALUES
(1,1,100,10),
(1,2,80,15),
(1,3,120,20),
(2,4,60,20),
(2,5,70,15),
(3,11,100,30),
(3,12,40,10),
(4,13,90,20),
(5,19,50,10),
(10,30,30,10);
GO

/*===========================================================
 INSERT: MOVIMENTACAO_ESTOQUE
===========================================================*/
INSERT INTO Movimentacao_Estoque
(id_produto, id_loja, tipo_movimentacao, quantidade, data_movimentacao, observacao)
VALUES
(1,1,'E',100,'2024-01-10','Entrada compra fornecedor'),
(2,1,'E',100,'2024-01-10','Entrada compra fornecedor'),
(4,2,'E',80,'2024-02-05','Entrada compra fornecedor'),
(11,3,'E',100,'2024-03-15','Entrada compra fornecedor'),

(1,1,'S',2,'2024-06-01','Venda realizada'),
(11,1,'S',5,'2024-06-01','Venda realizada'),
(4,1,'S',3,'2024-06-02','Venda realizada');
GO
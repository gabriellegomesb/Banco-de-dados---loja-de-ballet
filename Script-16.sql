create database loja_ballet;


create table cliente(
	id serial primary key,
	nome varchar (100) not null,
	email varchar (100),
	telefone varchar (100),
	endereco varchar (200),
	data_cadastro date
);

create table produtos(
	id serial primary key,
	nome varchar (100),
	descricao text,
	preco decimal (10,2),
	estoque int,
	categoria varchar (50)
);


create table vendedores(
	id serial primary key,
	nome varchar(100) not null,
	email varchar (100),
	telefone varchar (20),
	data_contratacao date
);


CREATE TABLE pedidos (
    id serial PRIMARY KEY,
    data_pedido DATE,
    cliente_id int,
    vendedor_id INT,
    foreign KEY (cliente_id) REFERENCES cliente(id),
    FOREIGN KEY (vendedor_id) REFERENCES vendedores(id)
);


CREATE TABLE itens_pedido (
    pedido_id INT NOT NULL,
    produto_id INT,
    quantidade INT,
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
);


CREATE TABLE pagamentos (
    pagamento_id INT  PRIMARY KEY,
    pedido_id INT,
    data_pagamento DATE,
    valor_pago DECIMAL(10,2),
    metodo_pagamento VARCHAR(50),
    status_pagamento VARCHAR(20),
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id)
);


INSERT INTO cliente (nome, email, telefone, endereco) VALUES
('Larissa Silva', 'larissa@email.com', '11990001111', 'Rua das Flores, 100'),
('Marina Costa', 'marina@email.com', '11990002222', 'Rua das Acácias, 200'),
('Juliana Alves', 'juliana@email.com', '11990003333', 'Rua dos Lírios, 300'),
('Paula Fernandes', 'paula@email.com', '11990004444', 'Rua dos Jasmins, 400'),
('Fernanda Lima', 'fernanda@email.com', '11990005555', 'Rua das Orquídeas, 500'),
('Beatriz Santos', 'beatriz@email.com', '11990006666', 'Rua das Rosas, 600'),
('Carolina Pereira', 'carolina@email.com', '11990007777', 'Rua das Hortênsias, 700'),
('Gabriela Rocha', 'gabriela@email.com', '11990008888', 'Rua das Violetas, 800'),
('Isabela Martins', 'isabela@email.com', '11990009999', 'Rua das Margaridas, 900'),
('Camila Dias', 'camila@email.com', '11990010000', 'Rua dos Girassóis, 1000');

INSERT INTO produtos (nome, descricao, preco, estoque, categoria) VALUES
('Sapatilha de Ponta', 'Sapatilha profissional para ballet clássico', 250.00, 20, 'Sapatilha'),
('Collant Preto', 'Collant adulto em tecido elastano', 120.00, 30, 'Collant'),
('Meia Calça Rosa', 'Meia calça para ballet infantil', 40.00, 50, 'Meia'),
('Saia de Tule', 'Saia leve para apresentações', 80.00, 15, 'Saia'),
('Short Ballet', 'Short confortável para treino', 60.00, 40, 'Short'),
('Faixa de Cabelo', 'Faixa para prender o cabelo', 25.00, 100, 'Acessório'),
('Camiseta Ballet', 'Camiseta básica com estampa de ballet', 70.00, 25, 'Camiseta'),
('Sapatilha de Rítmica', 'Sapatilha para dança rítmica', 180.00, 10, 'Sapatilha'),
('Bolsa Ballet', 'Bolsa para transporte de artigos de ballet', 150.00, 12, 'Acessório'),
('Meia Calça Preta', 'Meia calça para apresentações', 50.00, 35, 'Meia');

INSERT INTO vendedores (nome, email, telefone, data_contratacao) VALUES
('Renata Souza', 'renata@email.com', '11980001111', '2023-01-01'),
('Felipe Gomes', 'felipe@email.com', '11980002222', '2022-05-15'),
('Julio Andrade', 'julio@email.com', '11980003333', '2021-11-20'),
('Marta Lima', 'marta@email.com', '11980004444', '2023-03-10'),
('Rafael Costa', 'rafael@email.com', '11980005555', '2020-07-22'),
('Patricia Dias', 'patricia@email.com', '11980006666', '2022-09-30'),
('Carlos Nunes', 'carlos@email.com', '11980007777', '2021-12-05'),
('Adriana Martins', 'adriana@email.com', '11980008888', '2023-06-12'),
('Lucas Ferreira', 'lucas@email.com', '11980009999', '2023-04-18'),
('Simone Alves', 'simone@email.com', '11980010000', '2023-08-01');

INSERT INTO pedidos (cliente_id, vendedor_id, data_pedido) VALUES
(1, 1, '2025-08-01' ),
(2, 2, '2025-08-02'),
(3, 3, '2025-08-03'),
(4, 4, '2025-08-04'),
(5, 5, '2025-08-05'),
(6, 6, '2025-08-06'),
(7, 7, '2025-08-07'),
(8, 8, '2025-08-08'),
(9, 9, '2025-08-09'),
(10, 10, '2025-08-10');

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade) VALUES
(1, 1, 1),
(1, 6, 2),
(2, 2, 1),
(3, 1, 1),
(4, 4, 1),
(5, 3, 1),
(6, 5, 1),
(7, 9, 1),
(8, 8, 1),
(9, 6, 1),
(10, 7, 1);

INSERT INTO pagamentos (pagamento_id, pedido_id, data_pagamento, valor_pago, metodo_pagamento, status_pagamento) VALUES
(1, 1, '2025-08-02', 300.00, 'Cartão de Crédito', 'Pago'),
(2, 2, '2025-08-03', 120.00, 'Dinheiro', 'Pago'),
(3, 3, NULL, 0, 'Cartão de Débito', 'Pendente'),
(4, 4, '2025-08-05', 80.00, 'Pix', 'Pago'),
(5, 5, NULL, 0, 'Dinheiro', 'Pendente'),
(6, 6, NULL, 0, 'Cartão de Crédito', 'Pendente'),
(7, 7, NULL, 0, 'Pix', 'Pendente'),
(8, 8, '2025-08-09', 100.00, 'Cartão de Crédito', 'Pago');




select * from cliente;

select * from produtos;

select * from vendedores v;


select * from pedidos p;

select *from itens_pedido ip;

select * from pagamentos p;


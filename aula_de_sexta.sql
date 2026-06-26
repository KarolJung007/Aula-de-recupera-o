CREATE TABLE categorias (
    id_categoria  SERIAL        PRIMARY KEY,
    nome_categoria VARCHAR(50)  NOT NULL,
    descricao      TEXT
);

CREATE TABLE produtos (
    id_produto   SERIAL          PRIMARY KEY,
    id_categoria INT             NOT NULL,
    nome_produto VARCHAR(100)    NOT NULL,
    tamanho      VARCHAR(10),    
    cor          VARCHAR(30),
    preco        DECIMAL(10, 2)  NOT NULL,
    estoque      INT             DEFAULT 0,

    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
	);
	
CREATE TABLE clientes (
    id_cliente    SERIAL       PRIMARY KEY,
    nome_cliente  VARCHAR(150) NOT NULL,
    email         VARCHAR(100) UNIQUE,
    telefone      VARCHAR(20),
    data_cadastro DATE         DEFAULT CURRENT_DATE
	CPF VARCHAR(14), UNIQUE,
);

CREATE TABLE vendas (
    id_venda    SERIAL         PRIMARY KEY,
    id_cliente  INT            NOT NULL,
    id_produto  INT            NOT NULL,
    quantidade  INT            NOT NULL DEFAULT 1,
    valor_total VARCHAR(20) NOT NULL,
    data_venda  DATE           DEFAULT
	forma_pagamento VARCHAR(50) NOT NULL

	
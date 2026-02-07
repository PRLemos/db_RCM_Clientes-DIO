-- Tabela Cliente
CREATE TABLE cliente (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    tipo_cliente VARCHAR(2) CHECK (tipo_cliente IN ('PF','PJ')),
    cpf_cnpj VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Tabela Fornecedor
CREATE TABLE fornecedor (
    id_fornecedor SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    contato VARCHAR(100)
);

-- Tabela Produto
CREATE TABLE produto (
    id_produto SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco NUMERIC(10,2) NOT NULL,
    id_fornecedor INT REFERENCES fornecedor(id_fornecedor)
);

-- Tabela Estoque
CREATE TABLE estoque (
    id_estoque SERIAL PRIMARY KEY,
    id_produto INT REFERENCES produto(id_produto),
    quantidade INT NOT NULL
);

-- Tabela Pedido
CREATE TABLE pedido (
    id_pedido SERIAL PRIMARY KEY,
    id_cliente INT REFERENCES cliente(id_cliente),
    data_pedido DATE NOT NULL
);

-- Tabela ItemPedido
CREATE TABLE item_pedido (
    id_item SERIAL PRIMARY KEY,
    id_pedido INT REFERENCES pedido(id_pedido),
    id_produto INT REFERENCES produto(id_produto),
    quantidade INT NOT NULL
);

-- Tabela Pagamento
CREATE TABLE pagamento (
    id_pagamento SERIAL PRIMARY KEY,
    id_pedido INT REFERENCES pedido(id_pedido),
    forma_pagamento VARCHAR(20) CHECK (forma_pagamento IN ('Cartão','Boleto','Pix'))
);

-- Tabela Entrega
CREATE TABLE entrega (
    id_entrega SERIAL PRIMARY KEY,
    id_pedido INT REFERENCES pedido(id_pedido),
    status VARCHAR(20) CHECK (status IN ('Pendente','Enviado','Entregue')),
    codigo_rastreio VARCHAR(50)
);




-- Assinaturas
CREATE TABLE assinatura (
    id_assinatura SERIAL PRIMARY KEY,
    id_cliente INT REFERENCES cliente(id_cliente),
    plano VARCHAR(50) NOT NULL,
    data_inicio DATE NOT NULL,
    data_fim DATE,
    status VARCHAR(20) CHECK (status IN ('Ativa','Cancelada','Expirada'))
);

-- Mensagens
CREATE TABLE mensagem (
    id_mensagem SERIAL PRIMARY KEY,
    id_cliente INT REFERENCES cliente(id_cliente),
    conteudo TEXT NOT NULL,
    data_envio TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    canal VARCHAR(20) CHECK (canal IN ('Email','SMS','WhatsApp'))
);

-- Campanhas
CREATE TABLE campanha (
    id_campanha SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    data_inicio DATE,
    data_fim DATE
);

-- Histórico de interações
CREATE TABLE historico_interacao (
    id_interacao SERIAL PRIMARY KEY,
    id_cliente INT REFERENCES cliente(id_cliente),
    id_mensagem INT REFERENCES mensagem(id_mensagem),
    acao VARCHAR(50) CHECK (acao IN ('Aberto','Clicado','Respondido','Ignorado')),
    data_interacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Segmento de clientes
CREATE TABLE segmento_cliente (
    id_segmento SERIAL PRIMARY KEY,
    id_cliente INT REFERENCES cliente(id_cliente),
    tipo_segmento VARCHAR(50) NOT NULL
);

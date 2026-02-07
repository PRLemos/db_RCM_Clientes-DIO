-- Clientes
INSERT INTO cliente (nome, tipo_cliente, cpf_cnpj, email)
VALUES
('João Silva','PF','11111111111','joao@email.com'),
('Maria Souza','PF','22222222222','maria@email.com'),
('Carlos Pereira','PF','33333333333','carlos@email.com'),
('Ana Costa','PF','44444444444','ana@email.com'),
('Empresa XPTO','PJ','55555555000155','contato@xpto.com'),
('Empresa ABC','PJ','66666666000166','contato@abc.com'),
('Pedro Lima','PF','77777777777','pedro@email.com'),
('Fernanda Alves','PF','88888888888','fernanda@email.com'),
('Empresa Tech','PJ','99999999000199','contato@tech.com'),
('Empresa Beta','PJ','10101010000110','contato@beta.com');

-- Fornecedores
INSERT INTO fornecedor (nome, contato)
VALUES
('Fornecedor A','a@email.com'),
('Fornecedor B','b@email.com'),
('Fornecedor C','c@email.com'),
('Fornecedor D','d@email.com'),
('Fornecedor E','e@email.com'),
('Fornecedor F','f@email.com'),
('Fornecedor G','g@email.com'),
('Fornecedor H','h@email.com'),
('Fornecedor I','i@email.com'),
('Fornecedor J','j@email.com');

-- Produtos
INSERT INTO produto (nome, preco, id_fornecedor)
VALUES
('Notebook',3500.00,1),
('Mouse',80.00,2),
('Teclado',120.00,3),
('Monitor',900.00,4),
('Impressora',600.00,5),
('Celular',2500.00,6),
('Tablet',1800.00,7),
('HD Externo',400.00,8),
('SSD',700.00,9),
('Cadeira Gamer',1200.00,10);

-- Estoque
INSERT INTO estoque (id_produto, quantidade)
VALUES
(1,10),(2,50),(3,30),(4,20),(5,15),
(6,25),(7,12),(8,40),(9,35),(10,8);

-- Pedidos
INSERT INTO pedido (id_cliente, data_pedido)
VALUES
(1,'2026-02-01'),(2,'2026-02-02'),(3,'2026-02-03'),(4,'2026-02-04'),(5,'2026-02-05'),
(6,'2026-02-06'),(7,'2026-02-07'),(8,'2026-02-08'),(9,'2026-02-09'),(10,'2026-02-10');

-- Itens do pedido
INSERT INTO item_pedido (id_pedido, id_produto, quantidade)
VALUES
(1,1,1),(2,2,2),(3,3,1),(4,4,2),(5,5,1),
(6,6,1),(7,7,2),(8,8,1),(9,9,3),(10,10,1);

-- Pagamentos
INSERT INTO pagamento (id_pedido, forma_pagamento)
VALUES
(1,'Cartão'),(2,'Pix'),(3,'Boleto'),(4,'Cartão'),(5,'Pix'),
(6,'Boleto'),(7,'Cartão'),(8,'Pix'),(9,'Boleto'),(10,'Cartão');

-- Entregas
INSERT INTO entrega (id_pedido, status, codigo_rastreio)
VALUES
(1,'Enviado','BR123456'),
(2,'Pendente','BR234567'),
(3,'Entregue','BR345678'),
(4,'Enviado','BR456789'),
(5,'Pendente','BR567890'),
(6,'Entregue','BR678901'),
(7,'Enviado','BR789012'),
(8,'Pendente','BR890123'),
(9,'Entregue','BR901234'),
(10,'Enviado','BR012345');

-- Assinaturas
INSERT INTO assinatura (id_cliente, plano, data_inicio, status)
VALUES
(1,'Premium','2026-01-01','Ativa'),
(2,'Básico','2026-01-05','Ativa'),
(3,'Trial','2026-01-10','Expirada'),
(4,'Premium','2026-01-15','Ativa'),
(5,'Básico','2026-01-20','Cancelada'),
(6,'Premium','2026-01-25','Ativa'),
(7,'Trial','2026-01-30','Expirada'),
(8,'Básico','2026-02-01','Ativa'),
(9,'Premium','2026-02-05','Ativa'),
(10,'Trial','2026-02-10','Expirada');

-- Mensagens
INSERT INTO mensagem (id_cliente, conteudo, canal)
VALUES
(1,'Bem-vindo ao plano Premium!','Email'),
(2,'Sua fatura está disponível.','WhatsApp'),
(3,'Oferta exclusiva para você.','SMS'),
(4,'Atualização de entrega.','Email'),
(5,'Promoção especial.','WhatsApp'),
(6,'Seu pagamento foi confirmado.','Email'),
(7,'Teste gratuito expira em breve.','SMS'),
(8,'Nova campanha disponível.','Email'),
(9,'Cupom de desconto.','WhatsApp'),
(10,'Mensagem de boas-vindas.','Email');

-- Campanhas
INSERT INTO campanha (nome, descricao, data_inicio, data_fim)
VALUES
('Campanha Verão','Promoções de verão','2026-01-01','2026-02-01'),
('Campanha Carnaval','Ofertas especiais','2026-02-10','2026-02-20'),
('Campanha Inverno','Descontos de inverno','2026-06-01','2026-07-01'),
('Campanha Black Friday','Mega descontos','2026-11-25','2026-11-30'),
('Campanha Natal','Ofertas natalinas','2026-12-01','2026-12-25'),
('Campanha Ano Novo','Boas-vindas 2027','2026-12-26','2027-01-05'),
('Campanha Páscoa','Promoções de páscoa','2026-03-20','2026-03-30'),
('Campanha Dia das Mães','Ofertas especiais','2026-05-01','2026-05-10'),
('Campanha Dia dos Pais','Descontos exclusivos','2026-08-01','2026-08-15'),
('Campanha Primavera','Novidades da estação','2026-09-01','2026-09-30');

-- Histórico de interações
INSERT INTO historico_interacao (id_cliente, id_mensagem, acao)
VALUES
(1,1,'Aberto'),
(2,2,'Clicado'),
(3,3,'Ignorado'),
(4,4,'Aberto'),
(5,5,'Clicado'),
(6,6,'Respondido'),
(7,7,'Ignorado'),
(8,8,'Aberto'),
(9,9,'Clicado'),
(10,10,'Respondido');

-- Segmento de clientes
INSERT INTO segmento_cliente (id_cliente, tipo_segmento)
VALUES
(1,'Premium'),
(2,'Básico'),
(3,'Trial'),
(4,'Premium'),
(5,'Básico'),
(6,'Premium'),
(7,'Trial'),
(8,'Básico'),
(9,'Premium'),
(10,'Trial');




SELECT * FROM cliente;
SELECT * FROM fornecedor;
SELECT * FROM produto;
SELECT * FROM estoque;
SELECT * FROM pedido;
SELECT * FROM item_pedido;
SELECT * FROM pagamento;
SELECT * FROM entrega;
SELECT * FROM assinatura;
SELECT * FROM mensagem;
SELECT * FROM campanha;
SELECT * FROM historico_interacao;
SELECT * FROM segmento_cliente;


--Pedidos com nome do cliente
----------------------------------------------------------------------------------
SELECT p.id_pedido, c.nome AS cliente, p.data_pedido
FROM pedido p
JOIN cliente c ON p.id_cliente = c.id_cliente;


--Itens de pedido com produto e cliente
--------------------------------------------------------------------------------------

SELECT ip.id_pedido, c.nome AS cliente, pr.nome AS produto, ip.quantidade
FROM item_pedido ip
JOIN pedido p ON ip.id_pedido = p.id_pedido
JOIN cliente c ON p.id_cliente = c.id_cliente
JOIN produto pr ON ip.id_produto = pr.id_produto;

--Pagamentos com status de entrega
----------------------------------------------------------------------------------------------



SELECT c.nome, s.plano, sc.tipo_segmento, s.status
FROM assinatura s
JOIN cliente c ON s.id_cliente = c.id_cliente
JOIN segmento_cliente sc ON c.id_cliente = sc.id_cliente
WHERE s.status = 'Ativa';


--Assinaturas ativas por segmento
--------------------------------------------------------------------------------------
SELECT c.nome, s.plano, sc.tipo_segmento, s.status
FROM assinatura s
JOIN cliente c ON s.id_cliente = c.id_cliente
JOIN segmento_cliente sc ON c.id_cliente = sc.id_cliente
WHERE s.status = 'Ativa';


--Mensagens enviadas e interações
--------------------------------------------------------------------------------------

SELECT c.nome AS cliente, m.conteudo, m.canal, hi.acao
FROM mensagem m
JOIN cliente c ON m.id_cliente = c.id_cliente
LEFT JOIN historico_interacao hi ON m.id_mensagem = hi.id_mensagem;




--Campanhas e clientes impactados
SELECT ca.nome AS campanh
a, m.conteudo, c.nome AS cliente
FROM campanha ca
JOIN mensagem m ON m.data_envio::date BETWEEN ca.data_inicio AND ca.data_fim
JOIN cliente c ON m.id_cliente = c.id_cliente;

-- |Total de Pedidos

SELECT c.nome, COUNT(p.id_pedido) AS total_pedidos
FROM cliente c
LEFT JOIN pedido p ON c.id_cliente = p.id_cliente
GROUP BY c.nome;

-- Total gasto

SELECT c.nome, SUM(pr.preco * ip.quantidade) AS total_gasto
FROM cliente c
JOIN pedido p ON c.id_cliente = p.id_cliente
JOIN item_pedido ip ON p.id_pedido = ip.id_pedido
JOIN produto pr ON ip.id_produto = pr.id_produto
GROUP BY c.nome;


-- Total Mensagens no Canal


SELECT canal, COUNT(*) AS total_mensagens
FROM mensagem
GROUP BY canal;




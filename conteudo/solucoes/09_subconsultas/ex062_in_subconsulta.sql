-- Exercício 62: Uma lista que vem de outra consulta
--
-- A lista do IN pode sair de uma subconsulta de uma coluna só.
--
-- Mostre os clientes que já fizeram algum pedido.
--
-- Banco: loja
--   clientes (id, nome, cidade, email)
--   pedidos (id, cliente_id, data, status)
--
-- Resultado esperado:
--   nome
--   -----
--   Ana
--   Bruno
--   Carla
--   Fábio

SELECT nome
FROM clientes
WHERE id IN (SELECT cliente_id FROM pedidos);

-- Exercício 54: Três tabelas
--
-- Um JOIN depois do outro vai trazendo mais tabelas. Cada um tem o seu ON.
--
-- Os itens ficam entre os pedidos e os produtos: cada um diz qual produto foi
-- vendido em qual pedido. Mostre a data em que cada produto da cozinha foi
-- vendido.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--   pedidos (id, cliente_id, data, status)
--   itens (pedido_id, produto_id, quantidade, preco)
--
-- Resultado esperado:
--   data       | nome
--   -----------|--------
--   2026-02-03 | Garrafa
--   2026-02-03 | Caneca
--   2026-03-22 | Caneca

SELECT pedidos.data, produtos.nome
FROM pedidos
JOIN itens ON itens.pedido_id = pedidos.id
JOIN produtos ON produtos.id = itens.produto_id
WHERE produtos.categoria = 'cozinha';

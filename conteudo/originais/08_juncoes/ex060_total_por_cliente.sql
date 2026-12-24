-- Exercício 60: Junção com agregação
--
-- Primeiro o banco junta as tabelas; depois agrupa o que saiu da junção.
--
-- Mostre quanto cada cliente gastou, sem contar pedidos cancelados, de quem
-- gastou mais para quem gastou menos.
--
-- Banco: loja
--   clientes (id, nome, cidade, email)
--   pedidos (id, cliente_id, data, status)
--   itens (pedido_id, produto_id, quantidade, preco)
--
-- Resultado esperado, nesta ordem:
--   nome  | gasto
--   ------|------
--   Ana   | 207.0
--   Carla | 185.0
--   Fábio | 90.0

SELECT c.nome, SUM(i.quantidade * i.preco) AS gasto
FROM clientes c
JOIN pedidos p ON p.cliente_id = c.id
JOIN itens i ON i.pedido_id = p.id
WHERE p.status <> 'cancelado'
GROUP BY p.id
ORDER BY gasto DESC;

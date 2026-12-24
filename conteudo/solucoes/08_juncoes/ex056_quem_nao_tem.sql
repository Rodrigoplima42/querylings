-- Exercício 56: Procurando quem não tem par
--
-- Depois de um LEFT JOIN, quem não achou par tem NULL em todas as colunas da
-- outra tabela. Isso responde perguntas como "quem nunca...?".
--
-- Mostre os clientes que nunca fizeram um pedido.
--
-- Banco: loja
--   clientes (id, nome, cidade, email)
--   pedidos (id, cliente_id, data, status)
--
-- Resultado esperado:
--   nome
--   -----
--   Davi
--   Elisa

SELECT c.nome
FROM clientes c
LEFT JOIN pedidos p ON p.cliente_id = c.id
WHERE p.id IS NULL;

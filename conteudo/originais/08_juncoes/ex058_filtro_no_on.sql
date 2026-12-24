-- Exercício 58: No ON ou no WHERE?
--
-- O WHERE roda depois da junção. Se ele exige algo da tabela da direita, quem
-- ficou com NULL sai, e o LEFT JOIN vira um JOIN comum. Uma regra sobre quais
-- linhas da direita servem de par fica no ON.
--
-- Mostre todos os clientes e, para quem tem, os pedidos com o status pago.
--
-- Banco: loja
--   clientes (id, nome, cidade, email)
--   pedidos (id, cliente_id, data, status)
--
-- Resultado esperado:
--   nome  | pedido_pago
--   ------|------------
--   Ana   | 7
--   Bruno | NULL
--   Carla | NULL
--   Davi  | NULL
--   Elisa | NULL
--   Fábio | 6

SELECT c.nome, p.id AS pedido_pago
FROM clientes c
LEFT JOIN pedidos p ON p.cliente_id = c.id
WHERE p.status = 'pago';

-- Exercício 52: Um JOIN sem ON
--
-- Sem o ON, o banco junta cada linha de uma tabela com todas as da outra. Com 7
-- pedidos e 6 clientes, dá 42 linhas, quase todas sem sentido.
--
-- Mostre o número de cada pedido com o nome de quem o fez.
--
-- Banco: loja
--   clientes (id, nome, cidade, email)
--   pedidos (id, cliente_id, data, status)
--
-- Resultado esperado:
--   id | nome
--   ---|------
--   1  | Ana
--   2  | Carla
--   3  | Ana
--   4  | Bruno
--   5  | Carla
--   6  | Fábio
--   7  | Ana

SELECT pedidos.id, clientes.nome
FROM pedidos
JOIN clientes ON pedidos.cliente_id = clientes.id;

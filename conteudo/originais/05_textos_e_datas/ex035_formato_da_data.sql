-- Exercício 35: A data como texto
--
-- O SQLite guarda datas como texto, no formato ano-mês-dia: '2026-03-05'. Nesse
-- formato, a ordem alfabética é também a ordem do tempo, e < e > funcionam. Em
-- outro formato, não.
--
-- Mostre os pedidos feitos a partir de 1º de março de 2026.
--
-- Banco: loja
--   pedidos (id, cliente_id, data, status)
--
-- Resultado esperado:
--   id | data
--   ---|-----------
--   5  | 2026-03-05
--   6  | 2026-03-05
--   7  | 2026-03-22

SELECT id, data
FROM pedidos
WHERE data >= '01/03/2026';

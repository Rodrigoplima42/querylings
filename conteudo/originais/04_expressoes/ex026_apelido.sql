-- Exercício 26: O nome da coluna
--
-- O AS serve para qualquer coluna. Um nome com espaço ou acento precisa ficar
-- entre aspas duplas, e por isso é mais prático usar _ no lugar do espaço.
--
-- Dê à segunda coluna o nome preco_com_desconto.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   nome    | preco_com_desconto
--   --------|-------------------
--   Garrafa | 22.5
--   Caneca  | 15.0

SELECT nome, preco * 0.5 AS preco com desconto
FROM produtos
WHERE categoria = 'cozinha';

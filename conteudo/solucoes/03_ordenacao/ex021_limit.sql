-- Exercício 21: Só as primeiras linhas
--
-- O LIMIT corta o resultado depois de um número de linhas. Ele é sempre a
-- última parte da consulta.
--
-- Mostre os três produtos mais baratos.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado, nesta ordem:
--   nome    | preco
--   --------|------
--   Caneta  | 2.5
--   Caderno | 18.5
--   Estojo  | 25.0

SELECT nome, preco
FROM produtos
ORDER BY preco
LIMIT 3;

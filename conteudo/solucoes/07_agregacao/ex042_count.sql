-- Exercício 42: Quantas linhas há
--
-- As funções de agregação olham várias linhas e devolvem um valor só. COUNT(*)
-- conta as linhas.
--
-- Mostre quantos produtos estão esgotados.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   esgotados
--   ---------
--   2

SELECT COUNT(*) AS esgotados
FROM produtos
WHERE estoque = 0;

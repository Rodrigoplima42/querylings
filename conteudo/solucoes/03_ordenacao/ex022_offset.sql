-- Exercício 22: Página por página
--
-- O OFFSET pula linhas antes de o LIMIT começar a contar. É assim que um site
-- mostra a página 2 de uma lista.
--
--   LIMIT 10 OFFSET 20   pula 20 e mostra as 10 seguintes
--
-- Com três produtos por página, em ordem de preço, mostre a segunda página.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado, nesta ordem:
--   nome    | preco
--   --------|------
--   Caneca  | 30.0
--   Agenda  | 35.0
--   Garrafa | 45.0

SELECT nome, preco
FROM produtos
ORDER BY preco
LIMIT 3 OFFSET 3;

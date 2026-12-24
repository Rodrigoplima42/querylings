-- Exercício 19: Do maior para o menor
--
-- O ORDER BY vai do menor para o maior. Para inverter, escreva DESC, de
-- "descendente", depois da coluna.
--
-- Mostre os produtos do mais caro para o mais barato.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado, nesta ordem:
--   nome      | preco
--   ----------|------
--   Mochila   | 120.0
--   Luminária | 89.9
--   Garrafa   | 45.0
--   Agenda    | 35.0
--   Caneca    | 30.0
--   Estojo    | 25.0
--   Caderno   | 18.5
--   Caneta    | 2.5

SELECT nome, preco
FROM produtos
ORDER BY preco DESC;

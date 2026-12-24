-- Exercício 61: Uma consulta dentro da outra
--
-- Uma consulta entre parênteses pode ficar no lugar de um valor. O banco
-- resolve a de dentro primeiro.
--
-- Mostre os produtos mais caros que a média de todos eles.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   nome      | preco
--   ----------|------
--   Mochila   | 120.0
--   Luminária | 89.9

SELECT nome, preco
FROM produtos
WHERE preco > (SELECT AVG(preco) FROM produtos);

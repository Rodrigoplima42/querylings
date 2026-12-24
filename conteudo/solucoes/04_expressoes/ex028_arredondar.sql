-- Exercício 28: Arredondando
--
-- ROUND(numero, casas) arredonda. Sem o segundo valor, fica sem casa decimal.
--
-- Mostre o preço dividido em 3 vezes, com duas casas decimais.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   nome      | parcela
--   ----------|--------
--   Mochila   | 40.0
--   Garrafa   | 15.0
--   Luminária | 29.97

SELECT nome, ROUND(preco / 3, 2) AS parcela
FROM produtos
WHERE preco > 40;

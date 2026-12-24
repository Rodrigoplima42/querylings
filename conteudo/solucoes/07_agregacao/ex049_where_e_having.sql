-- Exercício 49: WHERE e HAVING na mesma consulta
--
-- A ordem em que o banco trabalha é: WHERE, GROUP BY, HAVING e, por último,
-- ORDER BY.
--
-- Sem contar o que foi vendido no pedido 4, que foi cancelado, mostre os
-- produtos com 5 unidades vendidas ou mais, do mais vendido para o menos.
--
-- Banco: loja
--   itens (pedido_id, produto_id, quantidade, preco)
--
-- Resultado esperado, nesta ordem:
--   produto_id | vendidos
--   -----------|---------
--   2          | 34
--   1          | 7

SELECT produto_id, SUM(quantidade) AS vendidos
FROM itens
WHERE pedido_id <> 4
GROUP BY produto_id
HAVING SUM(quantidade) >= 5
ORDER BY vendidos DESC;

-- Exercício 44: Soma, média, menor e maior
--
-- SUM soma, AVG tira a média, MIN acha o menor e MAX, o maior. As quatro
-- ignoram o NULL.
--
-- Do pedido 1, mostre a soma das quantidades e o maior preço.
--
-- Banco: loja
--   itens (pedido_id, produto_id, quantidade, preco)
--
-- Resultado esperado:
--   unidades | maior_preco
--   ---------|------------
--   12       | 18.5

SELECT
    COUNT(quantidade) AS unidades,
    MAX(preco) AS maior_preco
FROM itens
WHERE pedido_id = 1;

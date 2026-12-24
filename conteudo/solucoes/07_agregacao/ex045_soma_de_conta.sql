-- Exercício 45: Somando uma conta
--
-- Dentro do SUM cabe uma conta, feita em cada linha antes de somar.
--
-- Mostre o valor total do pedido 3. Cada linha tem uma quantidade e o preço de
-- uma unidade.
--
-- Banco: loja
--   itens (pedido_id, produto_id, quantidade, preco)
--
-- Resultado esperado:
--   total
--   -----
--   105.0

SELECT SUM(quantidade * preco) AS total
FROM itens
WHERE pedido_id = 3;

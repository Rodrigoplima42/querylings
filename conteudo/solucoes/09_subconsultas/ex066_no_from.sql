-- Exercício 66: Uma consulta no lugar de uma tabela
--
-- O resultado de uma consulta também é uma tabela, e pode ficar no FROM. Ela
-- precisa de parênteses e, em muitos bancos, de um apelido.
--
-- Mostre a média de unidades por pedido: primeiro some as unidades de cada
-- pedido; depois tire a média dessas somas.
--
-- Banco: loja
--   itens (pedido_id, produto_id, quantidade, preco)
--
-- Resultado esperado:
--   media
--   -----
--   6.86

SELECT ROUND(AVG(unidades), 2) AS media
FROM (
    SELECT SUM(quantidade) AS unidades
    FROM itens
    GROUP BY pedido_id
) totais;

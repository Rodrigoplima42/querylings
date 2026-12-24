-- Exercício 48: Filtrando os grupos
--
-- O WHERE escolhe linhas, antes de agrupar. O HAVING escolhe grupos, depois de
-- fazer as contas, e fica logo após o GROUP BY.
--
-- Mostre as categorias com mais de um produto.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   categoria  | produtos
--   -----------|---------
--   acessórios | 2
--   cozinha    | 2
--   papelaria  | 3

SELECT categoria, COUNT(*) AS produtos
FROM produtos
GROUP BY categoria
HAVING COUNT(*) > 1;

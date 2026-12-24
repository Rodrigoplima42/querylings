-- Exercício 46: Uma conta para cada grupo
--
-- O GROUP BY junta as linhas que têm o mesmo valor, e a agregação é feita em
-- cada grupo:
--
--   SELECT cidade, COUNT(*) FROM clientes GROUP BY cidade;
--
-- Mostre quantos produtos há em cada categoria.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   categoria  | produtos
--   -----------|---------
--   acessórios | 2
--   casa       | 1
--   cozinha    | 2
--   papelaria  | 3

SELECT categoria, COUNT(*) AS produtos
FROM produtos
GROUP BY categoria;

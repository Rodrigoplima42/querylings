-- Exercício 8: Escolhendo linhas com WHERE
--
-- O WHERE fica depois do FROM e diz quais linhas entram no resultado: só as que
-- tornam a condição verdadeira.
--
--   SELECT nome FROM clientes WHERE cidade = 'Manaus';
--
-- Mostre o nome e o preço dos produtos da categoria cozinha.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   nome    | preco
--   --------|------
--   Garrafa | 45.0
--   Caneca  | 30.0

SELECT nome, preco
FROM produtos
WHERE categoria = 'cozinha';

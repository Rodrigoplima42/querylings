-- Exercício 72: Mudando o que já existe
--
-- O UPDATE muda valores, e o WHERE diz em quais linhas. Sem o WHERE, ele muda a
-- tabela inteira, e não pergunta se você tem certeza.
--
-- Aumente em 10 reais o preço da Mochila, e só o dela.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   nome      | preco
--   ----------|------
--   Mochila   | 130.0
--   Garrafa   | 45.0
--   Luminária | 89.9

UPDATE produtos
SET preco = preco + 10
WHERE nome = 'Mochila';

SELECT nome, preco FROM produtos WHERE preco > 40;

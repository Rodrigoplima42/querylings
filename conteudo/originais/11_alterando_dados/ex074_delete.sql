-- Exercício 74: Apagando linhas
--
-- O DELETE apaga linhas inteiras, e por isso não leva nome de coluna. Como no
-- UPDATE, sem o WHERE ele vale para a tabela toda. Uma boa ideia é testar antes
-- com um SELECT que tenha o mesmo WHERE.
--
-- Apague os produtos esgotados.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   id | nome      | estoque
--   ---|-----------|--------
--   1  | Caderno   | 40
--   2  | Caneta    | 300
--   3  | Mochila   | 8
--   5  | Garrafa   | 15
--   6  | Caneca    | 22
--   8  | Luminária | 5

DELETE * FROM produtos WHERE estoque = 0;

SELECT id, nome, estoque FROM produtos;

-- Exercício 75: Copiando de uma tabela para outra
--
-- No lugar do VALUES, o INSERT aceita um SELECT, e guarda tudo o que ele
-- devolver.
--
-- Guarde na tabela promocao os produtos com mais de 20 unidades em estoque,
-- pela metade do preço.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   nome    | preco
--   --------|------
--   Caderno | 9.25
--   Caneta  | 1.25
--   Caneca  | 15.0

CREATE TABLE promocao (nome TEXT, preco REAL);

INSERT INTO promocao (nome, preco)
VALUES (SELECT nome, preco / 2 FROM produtos WHERE estoque > 20);

SELECT * FROM promocao;

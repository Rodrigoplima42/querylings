-- Exercício 76: Insira ou, se já existir, atualize
--
-- O ON CONFLICT diz o que fazer quando a linha nova bate com uma que já existe:
--
--   INSERT INTO ... VALUES ...
--   ON CONFLICT (id) DO UPDATE SET coluna = excluded.coluna;
--
-- O excluded é a linha que não conseguiu entrar.
--
-- Chegaram mais 15 mochilas. Some ao estoque que já havia.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   nome    | preco | estoque
--   --------|-------|--------
--   Mochila | 120.0 | 23

INSERT INTO produtos (id, nome, estoque)
VALUES (3, 'Mochila', 15)
ON CONFLICT (id) DO UPDATE SET estoque = estoque + excluded.estoque;

SELECT nome, preco, estoque FROM produtos WHERE id = 3;

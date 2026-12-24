-- Exercício 83: Uma coluna nova em uma tabela com dados
--
-- O ALTER TABLE muda uma tabela que já existe:
--
--   ALTER TABLE produtos ADD COLUMN cor TEXT;
--
-- As linhas antigas precisam de um valor para a coluna nova. Se ela não aceita
-- NULL, é preciso dizer qual.
--
-- Todo produto começa com 0 em vendas.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   nome    | vendas
--   --------|-------
--   Caderno | 0
--   Caneta  | 0

ALTER TABLE produtos ADD COLUMN vendas INTEGER NOT NULL DEFAULT 0;

SELECT nome, vendas FROM produtos WHERE id <= 2;

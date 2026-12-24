-- Exercício 85: Voltando só até um ponto
--
-- SAVEPOINT nome marca um ponto no meio da transação. ROLLBACK TO nome desfaz
-- só o que veio depois dele, e a transação continua aberta.
--
-- O reajuste da Caneta fica; a exclusão da Mochila, não.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   nome    | preco
--   --------|------
--   Caneta  | 3.0
--   Mochila | 120.0

BEGIN;
UPDATE produtos SET preco = 3 WHERE nome = 'Caneta';
SAVEPOINT antes_de_apagar;
DELETE FROM produtos WHERE nome = 'Mochila';
ROLLBACK TO antes_de_apagar;
COMMIT;

SELECT nome, preco FROM produtos WHERE id IN (2, 3);

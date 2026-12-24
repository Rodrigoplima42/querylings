-- Exercício 84: Desfazendo tudo
--
-- Entre o BEGIN e o fim da transação, nada é definitivo. COMMIT grava tudo, e
-- ROLLBACK desfaz tudo, como se nada tivesse acontecido.
--
-- Alguém esqueceu o WHERE. Ainda dá tempo de voltar atrás.
--
-- Banco: loja
--   clientes (id, nome, cidade, email)
--
-- Resultado esperado:
--   clientes
--   --------
--   6

BEGIN;
DELETE FROM clientes;
ROLLBACK;

SELECT COUNT(*) AS clientes FROM clientes;

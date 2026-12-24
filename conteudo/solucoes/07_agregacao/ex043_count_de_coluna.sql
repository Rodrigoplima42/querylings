-- Exercício 43: COUNT(*) ou COUNT(coluna)?
--
-- COUNT(*) conta linhas. COUNT(coluna) conta só as linhas em que a coluna não é
-- NULL.
--
-- Mostre quantos clientes existem e quantos têm e-mail.
--
-- Banco: loja
--   clientes (id, nome, cidade, email)
--
-- Resultado esperado:
--   clientes | com_email
--   ---------|----------
--   6        | 4

SELECT
    COUNT(*) AS clientes,
    COUNT(email) AS com_email
FROM clientes;

-- Exercício 9: Texto ou coluna?
--
-- Sem aspas, o banco acha que a palavra é o nome de uma coluna.
--
-- Mostre os clientes do Recife.
--
-- Banco: loja
--   clientes (id, nome, cidade, email)
--
-- Resultado esperado:
--   nome  | cidade
--   ------|-------
--   Ana   | Recife
--   Carla | Recife

SELECT nome, cidade
FROM clientes
WHERE cidade = 'Recife';

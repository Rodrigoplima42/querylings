-- Exercício 38: O valor que não existe
--
-- NULL quer dizer "não se sabe", e não é igual a nada, nem a outro NULL. Por
-- isso o = nunca o encontra. Para isso existem IS NULL e IS NOT NULL.
--
-- Mostre os clientes sem e-mail.
--
-- Banco: loja
--   clientes (id, nome, cidade, email)
--
-- Resultado esperado:
--   nome
--   -----
--   Bruno
--   Davi

SELECT nome
FROM clientes
WHERE email IS NULL;

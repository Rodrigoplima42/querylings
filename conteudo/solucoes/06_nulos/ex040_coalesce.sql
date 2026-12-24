-- Exercício 40: Um valor no lugar do NULL
--
-- COALESCE(a, b, ...) devolve o primeiro que não for NULL. Serve para pôr um
-- texto no lugar do vazio.
--
-- Mostre o e-mail de cada cliente ou, para quem não tem, o texto: sem e-mail
--
-- Banco: loja
--   clientes (id, nome, cidade, email)
--
-- Resultado esperado:
--   nome  | contato
--   ------|------------------
--   Ana   | ana@exemplo.com
--   Bruno | sem e-mail
--   Carla | carla@exemplo.com
--   Davi  | sem e-mail
--   Elisa | elisa@exemplo.com
--   Fábio | fabio@exemplo.com

SELECT nome, COALESCE(email, 'sem e-mail') AS contato
FROM clientes;

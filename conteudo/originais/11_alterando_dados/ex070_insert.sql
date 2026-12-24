-- Exercício 70: Guardando linhas novas
--
-- O INSERT acrescenta linhas. Diga as colunas e, depois, os valores na mesma
-- ordem:
--
--   INSERT INTO autores (id, nome) VALUES (6, 'Sol Vieira');
--
-- O que você não citar fica com NULL.
--
-- Banco: loja
--   clientes (id, nome, cidade, email)
--
-- Resultado esperado:
--   id | nome  | cidade   | email
--   ---|-------|----------|------------------
--   6  | Fábio | Curitiba | fabio@exemplo.com
--   7  | Gil   | Salvador | NULL

INSERT INTO clientes (id, nome, cidade)
VALUES (7, 'Salvador', 'Gil');

SELECT * FROM clientes WHERE id > 5;

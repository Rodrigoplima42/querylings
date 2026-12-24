-- Exercício 36: Só o mês
--
-- STRFTIME(formato, data) tira partes de uma data. O resultado é um texto.
--
--   %Y  o ano, com 4 números      %d  o dia
--   %m  o mês, de 01 a 12         %H  a hora
--
-- Mostre quem faz aniversário em maio.
--
-- Banco: cadastro
--   contatos (id, nome, email, telefone, nascimento)
--
-- Resultado esperado:
--   id | nascimento
--   ---|-----------
--   1  | 1990-05-20
--   3  | 2001-05-07

SELECT id, nascimento
FROM contatos
WHERE STRFTIME('%m', nascimento) = '05';

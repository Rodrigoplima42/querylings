-- Exercício 98: O índice que não serve
--
-- Um índice guarda os valores da coluna. Se o WHERE passa a coluna por uma
-- função, ele procura outra coisa, e o índice não ajuda. Mas dá para criar um
-- índice do resultado da função.
--
-- Não mude a consulta: mude o índice, para o plano dizer SEARCH.
--
-- Banco: cadastro
--   contatos (id, nome, email, telefone, nascimento)
--
-- Resultado esperado:
--   plano
--   ---------------------------------------------------------
--   SEARCH contatos USING INDEX contatos_por_email (<expr>=?)

CREATE INDEX contatos_por_email ON contatos (LOWER(email));

EXPLAIN QUERY PLAN
SELECT nome FROM contatos WHERE LOWER(email) = 'ana@exemplo.com';

-- Exercício 97: Achar sem ler tudo
--
-- Sem um índice, o banco lê a tabela inteira (SCAN). Com um índice na coluna do
-- WHERE, ele vai direto às linhas certas (SEARCH), como quem usa o índice de um
-- livro. O preço é ocupar espaço e deixar as gravações um pouco mais lentas.
--
-- EXPLAIN QUERY PLAN mostra como o banco pretende fazer a consulta, sem
-- fazê-la.
--
-- Crie o índice na coluna certa.
--
-- Banco: biblioteca
--   livros (id, titulo, autor_id, ano, paginas, genero)
--
-- Resultado esperado:
--   plano
--   ------------------------------------------------
--   SEARCH livros USING INDEX livros_por_ano (ano=?)

CREATE INDEX livros_por_ano ON livros (paginas);

EXPLAIN QUERY PLAN
SELECT titulo FROM livros WHERE ano = 2012;

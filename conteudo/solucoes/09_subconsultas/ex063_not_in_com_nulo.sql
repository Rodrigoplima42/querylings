-- Exercício 63: A armadilha do NOT IN
--
-- Se a lista de um NOT IN tiver um NULL, o resultado vem sempre vazio: o banco
-- não tem como garantir que o valor é diferente de algo que não se sabe.
--
-- Mostre os autores que não têm nenhum livro.
--
-- Banco: biblioteca
--   autores (id, nome, pais)
--   livros (id, titulo, autor_id, ano, paginas, genero)
--
-- Resultado esperado:
--   nome
--   -----------
--   Rita Campos

SELECT nome
FROM autores
WHERE id NOT IN (SELECT autor_id FROM livros WHERE autor_id IS NOT NULL);

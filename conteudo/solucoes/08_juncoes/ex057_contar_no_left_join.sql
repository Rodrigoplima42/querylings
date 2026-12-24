-- Exercício 57: Contando pares
--
-- Em um LEFT JOIN, quem não tem par ainda ocupa uma linha, e o COUNT(*) conta
-- essa linha.
--
-- Mostre quantos livros cada autor tem, inclusive quem não tem nenhum.
--
-- Banco: biblioteca
--   autores (id, nome, pais)
--   livros (id, titulo, autor_id, ano, paginas, genero)
--
-- Resultado esperado:
--   nome        | livros
--   ------------|-------
--   Lia Prado   | 2
--   Tomás Reis  | 2
--   Nara Luz    | 2
--   Ivo Matos   | 1
--   Rita Campos | 0

SELECT a.nome, COUNT(l.id) AS livros
FROM autores a
LEFT JOIN livros l ON l.autor_id = a.id
GROUP BY a.id;

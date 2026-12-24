-- Exercício 18: Colocando em ordem
--
-- Sem o ORDER BY, o banco devolve as linhas na ordem que achar mais fácil. Se a
-- ordem importa, peça:
--
--   ORDER BY nome
--
-- Mostre os livros anteriores a 2010, do mais antigo para o mais novo.
--
-- Banco: biblioteca
--   livros (id, titulo, autor_id, ano, paginas, genero)
--
-- Resultado esperado, nesta ordem:
--   titulo          | ano
--   ----------------|-----
--   Cartas sem Nome | 1975
--   O Farol Apagado | 1998
--   Contos de Chuva | 2001
--   Mapa de Areia   | 2005

SELECT titulo, ano
FROM livros
WHERE ano < 2010
ORDER BY titulo;

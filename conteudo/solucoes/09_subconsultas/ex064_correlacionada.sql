-- Exercício 64: A subconsulta que olha para fora
--
-- A subconsulta pode usar uma coluna da consulta de fora. Nesse caso, ela é
-- refeita para cada linha.
--
-- Mostre, em cada gênero, o livro com mais páginas.
--
-- Banco: biblioteca
--   livros (id, titulo, autor_id, ano, paginas, genero)
--
-- Resultado esperado:
--   genero   | titulo          | paginas
--   ---------|-----------------|--------
--   aventura | Mapa de Areia   | 340
--   contos   | Contos de Chuva | 150
--   policial | O Último Trem   | 410
--   romance  | Vento Sul       | 220

SELECT genero, titulo, paginas
FROM livros l
WHERE paginas = (SELECT MAX(paginas) FROM livros WHERE genero = l.genero);

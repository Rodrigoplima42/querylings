-- Exercício 15: Entre dois valores
--
-- O BETWEEN pega um intervalo, e os dois extremos entram:
--
--   WHERE ano BETWEEN 2000 AND 2010
--
-- O menor vem primeiro. Ao contrário, nenhum valor serve.
--
-- Mostre os livros que têm de 150 a 220 páginas.
--
-- Banco: biblioteca
--   livros (id, titulo, autor_id, ano, paginas, genero)
--
-- Resultado esperado:
--   titulo          | paginas
--   ----------------|--------
--   O Farol Apagado | 210
--   A Casa do Rio   | 180
--   Contos de Chuva | 150
--   Vento Sul       | 220

SELECT titulo, paginas
FROM livros
WHERE paginas BETWEEN 150 AND 220;

-- Exercício 16: Procurando um pedaço de texto
--
-- O LIKE compara com um molde, em que o % vale por qualquer quantidade de
-- letras, até nenhuma:
--
--   'Ca%'   começa com Ca
--   '%a'    termina com a
--   '%de%'  tem de em algum lugar
--
-- Mostre os livros que têm a palavra "de" no meio do título.
--
-- Banco: biblioteca
--   livros (id, titulo, autor_id, ano, paginas, genero)
--
-- Resultado esperado:
--   titulo
--   ---------------
--   Mapa de Areia
--   Contos de Chuva

SELECT titulo
FROM livros
WHERE titulo LIKE '% de %';

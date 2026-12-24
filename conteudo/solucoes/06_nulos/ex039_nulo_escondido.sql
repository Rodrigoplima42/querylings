-- Exercício 39: Quem some por causa do NULL
--
-- Se a coluna é NULL, coluna <> 'x' também não é verdadeiro: não se sabe. A
-- linha some do resultado, e nada avisa.
--
-- Mostre os livros que não são da autora de número 1, inclusive o que não tem
-- autor conhecido.
--
-- Banco: biblioteca
--   livros (id, titulo, autor_id, ano, paginas, genero)
--
-- Resultado esperado:
--   titulo          | autor_id
--   ----------------|---------
--   Mapa de Areia   | 2
--   Noite em Luanda | 4
--   Contos de Chuva | 3
--   O Último Trem   | 2
--   Cartas sem Nome | NULL
--   Vento Sul       | 3

SELECT titulo, autor_id
FROM livros
WHERE autor_id <> 1 OR autor_id IS NULL;

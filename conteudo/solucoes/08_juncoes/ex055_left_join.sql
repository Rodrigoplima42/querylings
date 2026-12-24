-- Exercício 55: Sem deixar ninguém de fora
--
-- O JOIN só mostra o que tem par dos dois lados. O LEFT JOIN mantém todas as
-- linhas da tabela da esquerda, que é a do FROM, e completa com NULL quando não
-- há par.
--
-- Mostre todos os livros, inclusive o que não tem autor conhecido.
--
-- Banco: biblioteca
--   autores (id, nome, pais)
--   livros (id, titulo, autor_id, ano, paginas, genero)
--
-- Resultado esperado:
--   titulo          | autor
--   ----------------|-----------
--   O Farol Apagado | Lia Prado
--   Mapa de Areia   | Tomás Reis
--   A Casa do Rio   | Lia Prado
--   Noite em Luanda | Ivo Matos
--   Contos de Chuva | Nara Luz
--   O Último Trem   | Tomás Reis
--   Cartas sem Nome | NULL
--   Vento Sul       | Nara Luz

SELECT l.titulo, a.nome AS autor
FROM livros l
LEFT JOIN autores a ON l.autor_id = a.id;

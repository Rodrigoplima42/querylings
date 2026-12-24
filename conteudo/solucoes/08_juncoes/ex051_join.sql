-- Exercício 51: Juntando duas tabelas
--
-- O livro guarda só o número do autor: autor_id. O nome está na tabela autores.
-- O JOIN põe lado a lado as linhas das duas que combinam, e o ON diz como saber
-- se combinam:
--
--   FROM livros JOIN autores ON livros.autor_id = autores.id
--
-- Mostre cada livro com o nome do autor.
--
-- Banco: biblioteca
--   autores (id, nome, pais)
--   livros (id, titulo, autor_id, ano, paginas, genero)
--
-- Resultado esperado:
--   titulo          | nome
--   ----------------|-----------
--   O Farol Apagado | Lia Prado
--   Mapa de Areia   | Tomás Reis
--   A Casa do Rio   | Lia Prado
--   Noite em Luanda | Ivo Matos
--   Contos de Chuva | Nara Luz
--   O Último Trem   | Tomás Reis
--   Vento Sul       | Nara Luz

SELECT livros.titulo, autores.nome
FROM livros
JOIN autores ON livros.autor_id = autores.id;

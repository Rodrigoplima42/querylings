-- Exercício 6: Dois comandos no mesmo arquivo
--
-- Um arquivo pode ter vários comandos. O ponto e vírgula mostra onde um termina
-- e o outro começa; mudar de linha não basta.
--
-- Banco: biblioteca
--   autores (id, nome, pais)
--   livros (id, titulo, autor_id, ano, paginas, genero)
--
-- Resultado esperado:
--   nome
--   -----------
--   Lia Prado
--   Tomás Reis
--   Nara Luz
--   Ivo Matos
--   Rita Campos
--
-- Resultado esperado:
--   titulo
--   ---------------
--   O Farol Apagado
--   Mapa de Areia
--   A Casa do Rio
--   Noite em Luanda
--   Contos de Chuva
--   O Último Trem
--   Cartas sem Nome
--   Vento Sul

SELECT nome FROM autores;

SELECT titulo FROM livros;

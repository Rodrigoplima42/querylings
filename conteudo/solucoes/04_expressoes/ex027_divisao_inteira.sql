-- Exercício 27: A divisão que perde a vírgula
--
-- Entre dois números inteiros, a divisão joga fora a parte quebrada: 7 / 2 dá
-- 3. Basta um dos dois ter ponto para a conta sair completa: 7 / 2.0 dá 3.5.
--
-- Mostre quantas horas leva para ler cada livro, a 50 páginas por hora.
--
-- Banco: biblioteca
--   livros (id, titulo, autor_id, ano, paginas, genero)
--
-- Resultado esperado:
--   titulo          | horas
--   ----------------|------
--   O Farol Apagado | 4.2
--   A Casa do Rio   | 3.6
--   Vento Sul       | 4.4

SELECT titulo, paginas / 50.0 AS horas
FROM livros
WHERE genero = 'romance';

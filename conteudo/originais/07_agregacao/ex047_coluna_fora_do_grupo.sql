-- Exercício 47: A coluna que não está no grupo
--
-- Com GROUP BY, cada grupo vira uma linha. Uma coluna que não está no GROUP BY
-- nem em uma agregação teria vários valores para uma linha só. Muitos bancos
-- recusam a consulta; o SQLite escolhe um valor qualquer, sem avisar.
--
-- Mostre a média de cada matéria.
--
-- Banco: escola
--   notas (aluno_id, materia, nota)
--
-- Resultado esperado:
--   materia    | media
--   -----------|------
--   história   | 7.8
--   matemática | 6.8
--   português  | 7.1

SELECT aluno_id, materia, ROUND(AVG(nota), 1) AS media
FROM notas
GROUP BY materia;

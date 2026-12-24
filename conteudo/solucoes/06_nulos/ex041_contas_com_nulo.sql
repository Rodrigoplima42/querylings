-- Exercício 41: O NULL estraga a conta
--
-- Qualquer conta com NULL dá NULL: se uma parte não se sabe, o total também
-- não.
--
-- Mostre a nota de história com 1 ponto de bônus. Quem faltou à prova começa do
-- zero, e fica só com o bônus.
--
-- Banco: escola
--   notas (aluno_id, materia, nota)
--
-- Resultado esperado:
--   aluno_id | final
--   ---------|------
--   1        | 9.0
--   2        | 1
--   3        | 11.0
--   4        | 7.0
--   5        | 8.0

SELECT aluno_id, COALESCE(nota, 0) + 1 AS final
FROM notas
WHERE materia = 'história';

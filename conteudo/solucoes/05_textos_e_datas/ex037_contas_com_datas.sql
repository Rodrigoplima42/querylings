-- Exercício 37: Contas com datas
--
-- DATE(data, '+7 days') soma dias a uma data. Também há months e years, e o
-- sinal de menos volta no tempo.
--
-- JULIANDAY(data) transforma a data em um número de dias. Subtraindo dois
-- deles, dá para saber quantos dias se passaram.
--
-- Mostre até quando cada livro devia voltar, 14 dias depois da retirada, e com
-- quantos dias ele voltou.
--
-- Banco: biblioteca
--   emprestimos (id, livro_id, leitor, retirada, devolucao)
--
-- Resultado esperado:
--   leitor | prazo      | dias
--   -------|------------|-----
--   Ana    | 2026-03-15 | 9.0
--   Ana    | 2026-03-26 | 8.0
--   Dora   | 2026-04-01 | 15.0
--   Ana    | 2026-04-17 | 6.0

SELECT
    leitor,
    DATE(retirada, '+14 days') AS prazo,
    JULIANDAY(devolucao) - JULIANDAY(retirada) AS dias
FROM emprestimos
WHERE devolucao IS NOT NULL;

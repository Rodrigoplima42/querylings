-- Exercício 93: O primeiro de cada grupo
--
-- As funções de janela são calculadas depois do WHERE, e por isso ele não as
-- enxerga. Para filtrar por uma, calcule antes, em uma subconsulta ou em um
-- WITH.
--
-- Mostre o dia de maior venda de cada loja.
--
-- Banco: sorveteria
--   vendas (dia, loja, valor)
--
-- Resultado esperado:
--   loja   | dia        | valor
--   -------|------------|------
--   Centro | 2026-01-05 | 200
--   Praia  | 2026-01-03 | 500

WITH numeradas AS (
    SELECT loja, dia, valor, ROW_NUMBER() OVER (PARTITION BY loja ORDER BY valor DESC) AS posicao
    FROM vendas
)
SELECT loja, dia, valor
FROM numeradas
WHERE posicao = 1;

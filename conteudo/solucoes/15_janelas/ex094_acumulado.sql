-- Exercício 94: O total acumulado
--
-- Com um ORDER BY dentro do OVER, o SUM vai somando do começo até a linha
-- atual.
--
-- Mostre as vendas do Centro com o total acumulado até cada dia.
--
-- Banco: sorveteria
--   vendas (dia, loja, valor)
--
-- Resultado esperado, nesta ordem:
--   dia        | valor | acumulado
--   -----------|-------|----------
--   2026-01-01 | 100   | 100
--   2026-01-02 | 150   | 250
--   2026-01-03 | 150   | 400
--   2026-01-04 | 80    | 480
--   2026-01-05 | 200   | 680

SELECT
    dia,
    valor,
    SUM(valor) OVER (ORDER BY dia) AS acumulado
FROM vendas
WHERE loja = 'Centro'
ORDER BY dia;

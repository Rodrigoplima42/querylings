-- Exercício 95: A linha de antes
--
-- LAG(coluna) traz o valor da linha anterior, e LEAD(coluna), o da seguinte. Na
-- primeira linha, o LAG dá NULL: não há nada antes dela.
--
-- Mostre quanto as vendas do Centro subiram ou caíram em relação ao dia
-- anterior.
--
-- Banco: sorveteria
--   vendas (dia, loja, valor)
--
-- Resultado esperado, nesta ordem:
--   dia        | valor | diferenca
--   -----------|-------|----------
--   2026-01-01 | 100   | NULL
--   2026-01-02 | 150   | 50
--   2026-01-03 | 150   | 0
--   2026-01-04 | 80    | -70
--   2026-01-05 | 200   | 120

SELECT
    dia,
    valor,
    valor - LEAD(valor) OVER (ORDER BY dia) AS diferenca
FROM vendas
WHERE loja = 'Centro'
ORDER BY dia;

-- Exercício 89: Um total ao lado de cada linha
--
-- Com o GROUP BY, as linhas somem dentro do grupo. Uma função com OVER faz a
-- conta e mantém todas as linhas. OVER () quer dizer "sobre o resultado
-- inteiro".
--
-- Mostre cada venda do dia 5 com o total do dia ao lado.
--
-- Banco: sorveteria
--   vendas (dia, loja, valor)
--
-- Resultado esperado:
--   loja   | valor | total_do_dia
--   -------|-------|-------------
--   Centro | 200   | 600
--   Praia  | 400   | 600

SELECT
    loja,
    valor,
    SUM(valor) OVER () AS total_do_dia
FROM vendas
WHERE dia = '2026-01-05';

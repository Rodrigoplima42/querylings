-- Exercício 87: Uma consulta que se repete
--
-- No WITH RECURSIVE, a segunda parte usa o resultado da volta anterior, até não
-- sobrar nenhuma linha. O WHERE dela é que decide quando parar.
--
-- Gere os dias de 1 a 5 de janeiro e mostre em qual deles a loja da Praia não
-- abriu.
--
-- Banco: sorveteria
--   vendas (dia, loja, valor)
--
-- Resultado esperado:
--   dia
--   ----------
--   2026-01-04

WITH RECURSIVE dias (dia) AS (
    SELECT '2026-01-01'
    UNION ALL
    SELECT DATE(dia, '+1 day')
    FROM dias
    WHERE dia < '2026-01-05'
)
SELECT dias.dia
FROM dias
LEFT JOIN vendas ON vendas.dia = dias.dia AND vendas.loja = 'Praia'
WHERE vendas.dia IS NULL;

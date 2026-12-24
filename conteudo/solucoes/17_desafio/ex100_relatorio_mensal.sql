-- Exercício 100: Desafio final: o relatório do mês
--
-- Um pouco de tudo. Esta consulta roda, mas quase tudo nela está errado. O
-- relatório precisa ter uma linha por mês, sem contar pedidos cancelados, com:
--
--   mes          o mês, no formato 2026-01
--   pedidos      quantos pedidos foram feitos
--   faturamento  a soma de quantidade vezes preço de todos os itens
--   diferenca    quanto o faturamento mudou em relação ao mês anterior
--
-- Cuidado: depois do JOIN, um pedido com dois itens ocupa duas linhas.
--
-- Banco: loja
--   pedidos (id, cliente_id, data, status)
--   itens (pedido_id, produto_id, quantidade, preco)
--
-- Resultado esperado, nesta ordem:
--   mes     | pedidos | faturamento | diferenca
--   --------|---------|-------------|----------
--   2026-01 | 2       | 172.0       | NULL
--   2026-02 | 1       | 105.0       | -67.0
--   2026-03 | 3       | 205.0       | 100.0

WITH mensal AS (
    SELECT
        STRFTIME('%Y-%m', p.data) AS mes,
        COUNT(DISTINCT p.id) AS pedidos,
        SUM(i.quantidade * i.preco) AS faturamento
    FROM pedidos p
    JOIN itens i ON i.pedido_id = p.id
    WHERE p.status <> 'cancelado'
    GROUP BY mes
)
SELECT
    mes,
    pedidos,
    faturamento,
    faturamento - LAG(faturamento) OVER (ORDER BY mes) AS diferenca
FROM mensal
ORDER BY mes;

-- Exercício 92: Empates em um ranking
--
-- ROW_NUMBER dá números diferentes até para quem empatou. RANK dá o mesmo
-- número e pula os seguintes: 1, 2, 2, 4. DENSE_RANK dá o mesmo número e não
-- pula nenhum: 1, 2, 2, 3.
--
-- Mostre o ranking de salários da TI. Quem ganha igual fica na mesma posição, e
-- nenhuma posição é pulada.
--
-- Banco: empresa
--   funcionarios (id, nome, departamento_id, chefe_id, salario, admissao)
--
-- Resultado esperado, nesta ordem:
--   nome   | salario | posicao
--   -------|---------|--------
--   Sônia  | 12000   | 1
--   Rafael | 8000    | 2
--   Tânia  | 8000    | 2
--   Joana  | 3000    | 3

SELECT
    nome,
    salario,
    DENSE_RANK() OVER (ORDER BY salario DESC) AS posicao
FROM funcionarios
WHERE departamento_id = 2
ORDER BY posicao, nome;

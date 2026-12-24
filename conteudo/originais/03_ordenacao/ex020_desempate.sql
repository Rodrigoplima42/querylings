-- Exercício 20: Desempatando
--
-- Com mais de uma coluna no ORDER BY, a segunda só decide quando há empate na
-- primeira. O DESC vale apenas para a coluna que vem logo antes dele.
--
-- Mostre os funcionários do maior salário para o menor e, quando o salário for
-- igual, em ordem alfabética.
--
-- Banco: empresa
--   funcionarios (id, nome, departamento_id, chefe_id, salario, admissao)
--
-- Resultado esperado, nesta ordem:
--   nome   | salario
--   -------|--------
--   Helena | 20000
--   Sônia  | 12000
--   Marcos | 9000
--   Rafael | 8000
--   Tânia  | 8000
--   Otávio | 7000

SELECT nome, salario
FROM funcionarios
WHERE salario >= 7000
ORDER BY salario DESC, nome DESC;

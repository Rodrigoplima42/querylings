-- Exercício 90: Uma janela para cada grupo
--
-- PARTITION BY, dentro do OVER, separa as linhas em grupos para a conta, mas
-- sem juntá-las.
--
-- Mostre cada funcionário com o maior salário do departamento dele.
--
-- Banco: empresa
--   funcionarios (id, nome, departamento_id, chefe_id, salario, admissao)
--
-- Resultado esperado:
--   nome   | salario | maior_do_departamento
--   -------|---------|----------------------
--   Marcos | 9000    | 9000
--   Pedro  | 4000    | 9000
--   Lívia  | 4500    | 9000
--   Sônia  | 12000   | 12000
--   Rafael | 8000    | 12000
--   Tânia  | 8000    | 12000
--   Joana  | 3000    | 12000
--   Otávio | 7000    | 7000

SELECT
    nome,
    salario,
    MAX(salario) OVER (PARTITION BY departamento_id) AS maior_do_departamento
FROM funcionarios
WHERE departamento_id IS NOT NULL;

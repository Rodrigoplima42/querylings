-- Exercício 59: Uma tabela com ela mesma
--
-- O chefe de um funcionário também é um funcionário. Para juntar uma tabela com
-- ela mesma, use-a duas vezes, com apelidos diferentes, e pense nelas como duas
-- listas: a de funcionários e a de chefes.
--
-- Mostre cada funcionário com o nome do chefe.
--
-- Banco: empresa
--   funcionarios (id, nome, departamento_id, chefe_id, salario, admissao)
--
-- Resultado esperado:
--   funcionario | chefe
--   ------------|-------
--   Marcos      | Helena
--   Sônia       | Helena
--   Pedro       | Marcos
--   Lívia       | Marcos
--   Rafael      | Sônia
--   Tânia       | Sônia
--   Otávio      | Helena
--   Joana       | Rafael

SELECT f.nome AS funcionario, chefe.nome AS chefe
FROM funcionarios f
JOIN funcionarios chefe ON chefe.id = f.chefe_id;

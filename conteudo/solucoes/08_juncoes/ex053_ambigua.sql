-- Exercício 53: De qual tabela é?
--
-- Se as duas tabelas têm uma coluna com o mesmo nome, é preciso dizer de qual
-- você fala: tabela.coluna. Para não escrever tanto, dê um apelido a cada
-- tabela logo depois do nome dela.
--
-- Mostre o nome de cada funcionário e o do departamento dele.
--
-- Banco: empresa
--   departamentos (id, nome)
--   funcionarios (id, nome, departamento_id, chefe_id, salario, admissao)
--
-- Resultado esperado:
--   funcionario | departamento
--   ------------|-------------
--   Marcos      | Vendas
--   Sônia       | TI
--   Pedro       | Vendas
--   Lívia       | Vendas
--   Rafael      | TI
--   Tânia       | TI
--   Otávio      | Financeiro
--   Joana       | TI

SELECT f.nome AS funcionario, d.nome AS departamento
FROM funcionarios f
JOIN departamentos d ON f.departamento_id = d.id;

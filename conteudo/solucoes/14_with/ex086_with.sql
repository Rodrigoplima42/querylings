-- Exercício 86: Dando nome a uma consulta
--
-- O WITH dá nome a uma consulta, que depois é usada como se fosse uma tabela. É
-- uma subconsulta escrita antes, e não no meio, o que facilita a leitura.
--
-- Mostre os departamentos em que a soma dos salários passa de 20000.
--
-- Banco: empresa
--   departamentos (id, nome)
--   funcionarios (id, nome, departamento_id, chefe_id, salario, admissao)
--
-- Resultado esperado:
--   nome | total
--   -----|------
--   TI   | 31000

WITH folha AS (
    SELECT departamento_id, SUM(salario) AS total
    FROM funcionarios
    GROUP BY departamento_id
)
SELECT d.nome, folha.total
FROM folha
JOIN departamentos d ON d.id = folha.departamento_id
WHERE folha.total > 20000;

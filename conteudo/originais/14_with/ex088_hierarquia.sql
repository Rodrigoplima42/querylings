-- Exercício 88: Subindo e descendo a árvore
--
-- Com o WITH RECURSIVE dá para percorrer uma hierarquia de qualquer tamanho:
-- comece por uma pessoa e, a cada volta, traga quem responde a alguém que já
-- está na lista.
--
-- Mostre todos os que estão abaixo de Sônia, e quantos níveis abaixo.
--
-- Banco: empresa
--   funcionarios (id, nome, departamento_id, chefe_id, salario, admissao)
--
-- Resultado esperado:
--   nome   | nivel
--   -------|------
--   Rafael | 1
--   Tânia  | 1
--   Joana  | 2

WITH RECURSIVE equipe (id, nome, nivel) AS (
    SELECT id, nome, 0 FROM funcionarios WHERE nome = 'Sônia'
    UNION ALL
    SELECT f.id, f.nome, equipe.nivel + 1
    FROM funcionarios f
    JOIN equipe ON f.id = equipe.id
    WHERE equipe.nivel < 5
)
SELECT nome, nivel
FROM equipe
WHERE nivel > 0;

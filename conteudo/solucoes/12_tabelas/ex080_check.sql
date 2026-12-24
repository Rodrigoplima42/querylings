-- Exercício 80: Regras que o banco confere
--
-- CHECK (condição) faz o banco recusar as linhas que não obedecem à condição.
-- Assim a regra vale para todos os programas que usam o banco.
--
-- O INSERT OR IGNORE tenta inserir e, se a linha for recusada, segue em frente.
--
-- Não deixe entrar uma nota fora do intervalo de 0 a 10.
--
-- Banco: vazio
--
-- Resultado esperado:
--   aluno | nota
--   ------|-----
--   Alice | 9.0
--   Diego | 10.0

CREATE TABLE avaliacoes (
    aluno TEXT,
    nota REAL CHECK (nota BETWEEN 0 AND 10)
);

INSERT OR IGNORE INTO avaliacoes VALUES ('Alice', 9), ('Breno', 95), ('Eva', -1), ('Diego', 10);
SELECT * FROM avaliacoes;

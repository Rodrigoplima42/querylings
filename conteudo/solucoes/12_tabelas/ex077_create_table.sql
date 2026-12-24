-- Exercício 77: Criando uma tabela
--
-- O CREATE TABLE lista as colunas e o tipo de cada uma: INTEGER para inteiros,
-- REAL para números com vírgula e TEXT para textos.
--
-- Banco: vazio
--
-- Resultado esperado:
--   titulo  | ano  | nota
--   --------|------|-----
--   A Volta | 2021 | 8.5

CREATE TABLE filmes (
    titulo TEXT,
    ano INTEGER,
    nota REAL
);

INSERT INTO filmes VALUES ('A Volta', 2021, 8.5);
SELECT * FROM filmes;

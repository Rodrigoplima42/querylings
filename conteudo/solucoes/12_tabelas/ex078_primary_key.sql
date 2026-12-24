-- Exercício 78: A identidade de cada linha
--
-- A chave primária identifica a linha: nunca se repete. No SQLite, uma coluna
-- INTEGER PRIMARY KEY ainda se preenche sozinha com o próximo número.
--
-- Faça o id ser a chave primária.
--
-- Banco: vazio
--
-- Resultado esperado:
--   id | texto
--   ---|--------------
--   1  | lavar a louça
--   2  | estudar SQL

CREATE TABLE tarefas (
    id INTEGER PRIMARY KEY,
    texto TEXT
);

INSERT INTO tarefas (texto) VALUES ('lavar a louça'), ('estudar SQL');
SELECT * FROM tarefas;

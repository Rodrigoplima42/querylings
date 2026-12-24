CREATE TABLE alunos (id INTEGER PRIMARY KEY, nome TEXT, turma TEXT);
INSERT INTO alunos VALUES
    (1, 'Alice', 'A'), (2, 'Breno', 'A'), (3, 'Cecília', 'B'),
    (4, 'Diego', 'B'), (5, 'Eva', 'A'), (6, 'Felipe', 'B');

-- A nota é NULL quando o aluno faltou à prova. Felipe acabou de chegar e não tem nenhuma.
CREATE TABLE notas (aluno_id INTEGER, materia TEXT, nota REAL);
INSERT INTO notas VALUES
    (1, 'matemática', 9.0), (1, 'português', 7.5), (1, 'história', 8.0),
    (2, 'matemática', 5.0), (2, 'português', 6.0), (2, 'história', NULL),
    (3, 'matemática', 9.0), (3, 'português', 9.5), (3, 'história', 10.0),
    (4, 'matemática', 4.0), (4, 'português', 5.5), (4, 'história', 6.0),
    (5, 'matemática', 7.0), (5, 'português', NULL), (5, 'história', 7.0);

-- Exercício 81: Sem repetir a dupla
--
-- UNIQUE proíbe valores repetidos. Para proibir uma combinação, e não cada
-- valor sozinho, ele vai em uma linha própria, no fim da tabela:
--
--   UNIQUE (coluna_a, coluna_b)
--
-- Cada pessoa pode votar uma vez em cada enquete.
--
-- Banco: vazio
--
-- Resultado esperado:
--   pessoa | enquete | voto
--   -------|---------|-----
--   Ana    | 1       | sim
--   Ana    | 2       | não
--   Beto   | 1       | sim

CREATE TABLE votos (
    pessoa TEXT,
    enquete INTEGER,
    voto TEXT,
    UNIQUE (pessoa, enquete)
);

INSERT OR IGNORE INTO votos VALUES
    ('Ana', 1, 'sim'),
    ('Ana', 2, 'não'),
    ('Ana', 1, 'não'),
    ('Beto', 1, 'sim');
SELECT * FROM votos;

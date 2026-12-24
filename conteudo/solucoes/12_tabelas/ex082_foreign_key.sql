-- Exercício 82: Uma linha que depende de outra
--
-- REFERENCES cria uma chave estrangeira: o banco garante que a linha citada
-- existe, e não deixa apagar uma que ainda esteja em uso. Com ON DELETE
-- CASCADE, apagar a principal leva junto as que dependem dela.
--
-- O SQLite só confere isso depois de um PRAGMA foreign_keys = ON, que o
-- querylings já faz por você.
--
-- Ao apagar um álbum, as músicas dele devem ir junto.
--
-- Banco: vazio
--
-- Resultado esperado:
--   nome    | album_id
--   --------|---------
--   Neblina | 2

CREATE TABLE albuns (id INTEGER PRIMARY KEY, nome TEXT);
CREATE TABLE musicas (
    nome TEXT,
    album_id INTEGER REFERENCES albuns (id) ON DELETE CASCADE
);

INSERT INTO albuns VALUES (1, 'Maré'), (2, 'Serra');
INSERT INTO musicas VALUES ('Onda', 1), ('Areia', 1), ('Neblina', 2);

DELETE FROM albuns WHERE id = 1;
SELECT * FROM musicas;

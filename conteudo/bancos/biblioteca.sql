-- Rita Campos ainda não tem livro.
CREATE TABLE autores (id INTEGER PRIMARY KEY, nome TEXT, pais TEXT);
INSERT INTO autores VALUES
    (1, 'Lia Prado', 'Brasil'),
    (2, 'Tomás Reis', 'Portugal'),
    (3, 'Nara Luz', 'Brasil'),
    (4, 'Ivo Matos', 'Angola'),
    (5, 'Rita Campos', 'Brasil');

-- Ninguém sabe quem escreveu Cartas sem Nome.
CREATE TABLE livros (id INTEGER PRIMARY KEY, titulo TEXT, autor_id INTEGER, ano INTEGER, paginas INTEGER, genero TEXT);
INSERT INTO livros VALUES
    (1, 'O Farol Apagado', 1, 1998, 210, 'romance'),
    (2, 'Mapa de Areia', 2, 2005, 340, 'aventura'),
    (3, 'A Casa do Rio', 1, 2012, 180, 'romance'),
    (4, 'Noite em Luanda', 4, 2019, 260, 'policial'),
    (5, 'Contos de Chuva', 3, 2001, 150, 'contos'),
    (6, 'O Último Trem', 2, 2019, 410, 'policial'),
    (7, 'Cartas sem Nome', NULL, 1975, 95, 'contos'),
    (8, 'Vento Sul', 3, 2012, 220, 'romance');

-- Sem data de devolução, o livro ainda está com o leitor.
CREATE TABLE emprestimos (id INTEGER PRIMARY KEY, livro_id INTEGER, leitor TEXT, retirada TEXT, devolucao TEXT);
INSERT INTO emprestimos VALUES
    (1, 1, 'Ana', '2026-03-01', '2026-03-10'),
    (2, 3, 'Beto', '2026-03-02', NULL),
    (3, 6, 'Ana', '2026-03-12', '2026-03-20'),
    (4, 1, 'Caio', '2026-03-15', NULL),
    (5, 5, 'Dora', '2026-03-18', '2026-04-02'),
    (6, 6, 'Beto', '2026-04-01', NULL),
    (7, 2, 'Ana', '2026-04-03', '2026-04-09');

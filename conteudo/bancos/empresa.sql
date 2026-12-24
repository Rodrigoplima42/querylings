-- O Jurídico ainda não tem ninguém.
CREATE TABLE departamentos (id INTEGER PRIMARY KEY, nome TEXT);
INSERT INTO departamentos VALUES (1, 'Vendas'), (2, 'TI'), (3, 'Financeiro'), (4, 'Jurídico');

-- Helena é a presidente: não tem chefe nem departamento.
CREATE TABLE funcionarios (id INTEGER PRIMARY KEY, nome TEXT, departamento_id INTEGER, chefe_id INTEGER, salario INTEGER, admissao TEXT);
INSERT INTO funcionarios VALUES
    (1, 'Helena', NULL, NULL, 20000, '2015-02-01'),
    (2, 'Marcos', 1, 1, 9000, '2016-05-10'),
    (3, 'Sônia', 2, 1, 12000, '2017-03-20'),
    (4, 'Pedro', 1, 2, 4000, '2020-08-03'),
    (5, 'Lívia', 1, 2, 4500, '2019-01-14'),
    (6, 'Rafael', 2, 3, 8000, '2021-06-01'),
    (7, 'Tânia', 2, 3, 8000, '2018-11-05'),
    (8, 'Otávio', 3, 1, 7000, '2022-02-17'),
    (9, 'Joana', 2, 6, 3000, '2024-09-09');

-- Exercício 71: Várias linhas de uma vez
--
-- Um INSERT só pode trazer várias linhas: cada uma tem os seus parênteses, e há
-- uma vírgula entre elas.
--
-- Banco: biblioteca
--   autores (id, nome, pais)
--
-- Resultado esperado:
--   id | nome        | pais
--   ---|-------------|---------
--   5  | Rita Campos | Brasil
--   6  | Sol Vieira  | Brasil
--   7  | Teo Nunes   | Portugal
--   8  | Uma Costa   | Angola

INSERT INTO autores (id, nome, pais) VALUES
    (6, 'Sol Vieira', 'Brasil'),
    (7, 'Teo Nunes', 'Portugal'),
    (8, 'Uma Costa', 'Angola');

SELECT * FROM autores WHERE id > 4;

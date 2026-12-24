-- Exercício 68: Sem tirar os repetidos
--
-- O UNION ALL junta tudo como está. É mais rápido e, quando os repetidos
-- contam, é o único certo.
--
-- Uma votação teve duas urnas. Mostre quantos votos cada opção recebeu ao todo.
--
-- Banco: vazio
--
-- Resultado esperado:
--   voto  | votos
--   ------|------
--   praia | 4
--   serra | 2

CREATE TABLE urna_1 (voto TEXT);
CREATE TABLE urna_2 (voto TEXT);
INSERT INTO urna_1 VALUES ('praia'), ('praia'), ('serra');
INSERT INTO urna_2 VALUES ('serra'), ('praia'), ('praia');

SELECT voto, COUNT(*) AS votos
FROM (
    SELECT voto FROM urna_1
    UNION ALL
    SELECT voto FROM urna_2
) todos
GROUP BY voto;

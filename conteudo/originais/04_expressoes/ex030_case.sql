-- Exercício 30: Escolhendo com CASE
--
-- O CASE testa as condições de cima para baixo e fica com a primeira
-- verdadeira:
--
--   CASE
--       WHEN nota >= 7 THEN 'aprovado'
--       WHEN nota >= 5 THEN 'recuperação'
--       ELSE 'reprovado'
--   END
--
-- Classifique o estoque: 0 é esgotado, abaixo de 10 é acabando, e o resto é ok.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   nome      | situacao
--   ----------|---------
--   Caderno   | ok
--   Caneta    | ok
--   Mochila   | acabando
--   Estojo    | esgotado
--   Garrafa   | ok
--   Caneca    | ok
--   Agenda    | esgotado
--   Luminária | acabando

SELECT
    nome,
    CASE
        WHEN estoque < 10 THEN 'acabando'
        WHEN estoque = 0 THEN 'esgotado'
        ELSE 'ok'
    END AS situacao
FROM produtos;

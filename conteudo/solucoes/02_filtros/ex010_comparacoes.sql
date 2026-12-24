-- Exercício 10: Maior, menor e diferente
--
-- Os operadores de comparação são estes:
--
--   =   igual             <>  diferente
--   <   menor             >   maior
--   <=  menor ou igual    >=  maior ou igual
--
-- Mostre os produtos que custam 30 ou mais.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   nome      | preco
--   ----------|------
--   Mochila   | 120.0
--   Garrafa   | 45.0
--   Caneca    | 30.0
--   Agenda    | 35.0
--   Luminária | 89.9

SELECT nome, preco
FROM produtos
WHERE preco >= 30;

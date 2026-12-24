-- Exercício 96: Uma consulta guardada
--
-- Uma view é uma consulta com nome, guardada no banco. Ela não copia os dados:
-- cada vez que é usada, a consulta roda de novo.
--
-- A view deve mostrar só os produtos que têm estoque.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   nome      | estoque
--   ----------|--------
--   Mochila   | 8
--   Garrafa   | 15
--   Caneca    | 22
--   Luminária | 5

CREATE TABLE disponiveis AS
SELECT nome, estoque FROM produtos WHERE estoque > 0;

UPDATE produtos SET estoque = 0 WHERE categoria = 'papelaria';
SELECT * FROM disponiveis;

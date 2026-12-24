-- Exercício 11: Duas condições ao mesmo tempo
--
-- O AND junta duas condições, e as duas precisam ser verdadeiras.
--
-- Mostre os produtos da papelaria que ainda têm estoque.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   nome    | estoque
--   --------|--------
--   Caderno | 40
--   Caneta  | 300

SELECT nome, estoque
FROM produtos
WHERE categoria = 'papelaria' AND estoque > 0;

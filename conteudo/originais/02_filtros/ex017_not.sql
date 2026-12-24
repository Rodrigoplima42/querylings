-- Exercício 17: O contrário de uma condição
--
-- O NOT inverte: NOT IN, NOT LIKE e NOT BETWEEN pegam justamente o que ficaria
-- de fora.
--
-- Mostre os produtos que não são nem da papelaria nem da cozinha.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   nome      | categoria
--   ----------|-----------
--   Mochila   | acessórios
--   Estojo    | acessórios
--   Luminária | casa

SELECT nome, categoria
FROM produtos
WHERE categoria <> 'papelaria' OR categoria <> 'cozinha';

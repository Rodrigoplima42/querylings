-- Exercício 25: Contas no SELECT
--
-- Uma coluna do resultado pode ser uma conta: + - * / funcionam como na
-- calculadora. Dê nome a ela com AS.
--
-- Mostre quanto vale todo o estoque de cada produto da papelaria: o preço vezes
-- a quantidade em estoque.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--
-- Resultado esperado:
--   nome    | valor_total
--   --------|------------
--   Caderno | 740.0
--   Caneta  | 750.0
--   Agenda  | 0.0

SELECT nome, preco * estoque AS valor_total
FROM produtos
WHERE categoria = 'papelaria';

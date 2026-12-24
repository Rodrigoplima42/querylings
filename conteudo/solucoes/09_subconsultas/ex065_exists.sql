-- Exercício 65: Existe pelo menos um?
--
-- EXISTS (subconsulta) é verdadeiro se ela devolver alguma linha. O que está no
-- SELECT dela não importa, e por isso é comum escrever SELECT 1. O NOT EXISTS é
-- o contrário, e não tem a armadilha do NULL.
--
-- Mostre os produtos que nunca foram vendidos.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--   itens (pedido_id, produto_id, quantidade, preco)
--
-- Resultado esperado:
--   nome
--   ------
--   Estojo

SELECT nome
FROM produtos p
WHERE NOT EXISTS (SELECT 1 FROM itens i WHERE i.produto_id = p.id);

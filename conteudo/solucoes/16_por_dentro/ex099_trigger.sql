-- Exercício 99: O banco reage sozinho
--
-- Um TRIGGER, ou gatilho, roda comandos quando algo acontece em uma tabela.
-- Dentro dele, NEW é a linha como ficou, e OLD, a linha como era.
--
-- Cada venda deve diminuir o estoque do produto vendido, e só o dele.
--
-- Banco: loja
--   produtos (id, nome, categoria, preco, estoque)
--   itens (pedido_id, produto_id, quantidade, preco)
--
-- Resultado esperado:
--   id | nome    | estoque
--   ---|---------|--------
--   1  | Caderno | 36
--   7  | Agenda  | 0

CREATE TRIGGER baixar_estoque AFTER INSERT ON itens
BEGIN
    UPDATE produtos
    SET estoque = estoque - NEW.quantidade
    WHERE id = NEW.produto_id;
END;

INSERT INTO itens VALUES (7, 1, 4, 18.5);
SELECT id, nome, estoque FROM produtos WHERE id IN (1, 7);

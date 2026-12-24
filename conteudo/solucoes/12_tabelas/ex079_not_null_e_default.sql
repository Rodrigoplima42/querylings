-- Exercício 79: Obrigatório, mas com um valor padrão
--
-- NOT NULL proíbe deixar a coluna vazia. DEFAULT diz qual valor usar quando o
-- INSERT não cita a coluna. Eles podem andar juntos.
--
-- Quem não disser a quantidade está pedindo 1.
--
-- Banco: vazio
--
-- Resultado esperado:
--   item  | quantidade
--   ------|-----------
--   ovos  | 12
--   leite | 1

CREATE TABLE compras (
    item TEXT NOT NULL,
    quantidade INTEGER NOT NULL DEFAULT 1
);

INSERT INTO compras (item, quantidade) VALUES ('ovos', 12);
INSERT INTO compras (item) VALUES ('leite');
SELECT * FROM compras;

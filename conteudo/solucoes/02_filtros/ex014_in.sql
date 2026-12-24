-- Exercício 14: Uma lista de valores
--
-- Em vez de repetir vários OR, use IN com a lista entre parênteses:
--
--   WHERE cidade IN ('Manaus', 'Belém')
--
-- Mostre os pedidos que estão com o status pago ou enviado.
--
-- Banco: loja
--   pedidos (id, cliente_id, data, status)
--
-- Resultado esperado:
--   id | status
--   ---|--------
--   5  | enviado
--   6  | pago
--   7  | pago

SELECT id, status
FROM pedidos
WHERE status IN ('pago', 'enviado');

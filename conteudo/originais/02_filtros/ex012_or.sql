-- Exercício 12: Uma condição ou a outra
--
-- O OR aceita a linha se pelo menos uma das condições for verdadeira. Cada lado
-- dele precisa ser uma comparação inteira.
--
-- Mostre os clientes de Manaus e os de Belém.
--
-- Banco: loja
--   clientes (id, nome, cidade, email)
--
-- Resultado esperado:
--   nome  | cidade
--   ------|-------
--   Davi  | Manaus
--   Elisa | Belém

SELECT nome, cidade
FROM clientes
WHERE cidade = 'Manaus' AND cidade = 'Belém';

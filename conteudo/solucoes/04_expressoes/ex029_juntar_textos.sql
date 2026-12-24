-- Exercício 29: Juntando textos
--
-- Em SQL, dois textos são juntados com || (duas barras em pé). O + é só para
-- números.
--
-- Mostre cada cliente do Recife assim: Ana, de Recife
--
-- Banco: loja
--   clientes (id, nome, cidade, email)
--
-- Resultado esperado:
--   cliente
--   ----------------
--   Ana, de Recife
--   Carla, de Recife

SELECT nome || ', de ' || cidade AS cliente
FROM clientes
WHERE cidade = 'Recife';

-- Exercício 67: Empilhando resultados
--
-- O JOIN põe tabelas lado a lado. O UNION põe uma embaixo da outra, e tira as
-- linhas repetidas. As duas consultas precisam ter o mesmo número de colunas, e
-- os nomes são os da primeira.
--
-- Mostre, em uma lista só, os nomes dos clientes da loja e as cidades deles.
--
-- Banco: loja
--   clientes (id, nome, cidade, email)
--
-- Resultado esperado:
--   palavra
--   --------
--   Ana
--   Belém
--   Bruno
--   Carla
--   Curitiba
--   Davi
--   Elisa
--   Fábio
--   Manaus
--   Recife

SELECT nome AS palavra FROM clientes
UNION
SELECT cidade, email FROM clientes;

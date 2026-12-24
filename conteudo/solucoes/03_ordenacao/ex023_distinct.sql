-- Exercício 23: Sem repetir
--
-- O DISTINCT, logo depois do SELECT, tira as linhas repetidas do resultado.
--
-- Mostre as cidades onde a loja tem clientes, sem repetir nenhuma, em ordem
-- alfabética.
--
-- Banco: loja
--   clientes (id, nome, cidade, email)
--
-- Resultado esperado, nesta ordem:
--   cidade
--   --------
--   Belém
--   Curitiba
--   Manaus
--   Recife

SELECT DISTINCT cidade
FROM clientes
ORDER BY cidade;

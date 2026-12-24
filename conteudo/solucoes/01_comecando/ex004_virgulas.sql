-- Exercício 4: As vírgulas entre as colunas
--
-- Sem a vírgula, o banco entende outra coisa: que a segunda palavra é um novo
-- nome para a primeira coluna. Não dá erro nenhum, só vem o resultado errado.
--
-- Banco: loja
--   clientes (id, nome, cidade, email)
--
-- Resultado esperado:
--   nome  | cidade
--   ------|---------
--   Ana   | Recife
--   Bruno | Curitiba
--   Carla | Recife
--   Davi  | Manaus
--   Elisa | Belém
--   Fábio | Curitiba

SELECT
    nome,
    cidade
FROM clientes;

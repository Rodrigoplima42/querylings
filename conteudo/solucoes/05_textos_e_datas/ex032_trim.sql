-- Exercício 32: Espaços sobrando
--
-- TRIM(texto) tira os espaços do começo e do fim. LENGTH(texto) conta quantos
-- caracteres há.
--
-- Mostre quantos caracteres tem cada nome, sem contar os espaços que sobram nas
-- pontas.
--
-- Banco: cadastro
--   contatos (id, nome, email, telefone, nascimento)
--
-- Resultado esperado:
--   nome_limpo | tamanho
--   -----------|--------
--   Ana Lima   | 8
--   Bruno Sá   | 8
--   Carla Dias | 10
--   Davi Melo  | 9

SELECT
    TRIM(nome) AS nome_limpo,
    LENGTH(TRIM(nome)) AS tamanho
FROM contatos;

-- Exercício 91: Numerando as linhas
--
-- ROW_NUMBER() numera as linhas, na ordem dada pelo ORDER BY que está dentro do
-- OVER. Esse ORDER BY é só da conta.
--
-- Numere os livros do mais antigo para o mais novo. Em caso de empate, vale a
-- ordem alfabética.
--
-- Banco: biblioteca
--   livros (id, titulo, autor_id, ano, paginas, genero)
--
-- Resultado esperado, nesta ordem:
--   posicao | titulo          | ano
--   --------|-----------------|-----
--   1       | Cartas sem Nome | 1975
--   2       | O Farol Apagado | 1998
--   3       | Contos de Chuva | 2001
--   4       | Mapa de Areia   | 2005
--   5       | A Casa do Rio   | 2012
--   6       | Vento Sul       | 2012
--   7       | Noite em Luanda | 2019
--   8       | O Último Trem   | 2019

SELECT
    ROW_NUMBER() OVER (ORDER BY ano, titulo) AS posicao,
    titulo,
    ano
FROM livros
ORDER BY posicao;

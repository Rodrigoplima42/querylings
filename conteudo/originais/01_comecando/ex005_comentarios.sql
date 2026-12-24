-- Exercício 5: Comentários
--
-- Tudo o que vem depois de dois traços é um comentário: o banco ignora. Serve
-- para explicar a consulta, ou para desligar uma linha sem apagá-la.
--
-- Alguém desligou uma coluna que faz falta no resultado.
--
-- Banco: biblioteca
--   livros (id, titulo, autor_id, ano, paginas, genero)
--
-- Resultado esperado:
--   titulo          | ano  | paginas
--   ----------------|------|--------
--   O Farol Apagado | 1998 | 210
--   Mapa de Areia   | 2005 | 340
--   A Casa do Rio   | 2012 | 180
--   Noite em Luanda | 2019 | 260
--   Contos de Chuva | 2001 | 150
--   O Último Trem   | 2019 | 410
--   Cartas sem Nome | 1975 | 95
--   Vento Sul       | 2012 | 220

SELECT
    titulo,
    -- ano,
    paginas
FROM livros;

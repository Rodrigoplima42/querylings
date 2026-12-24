-- Exercício 69: O que há em comum e o que sobra
--
-- INTERSECT fica com as linhas que estão nas duas consultas. EXCEPT fica com as
-- que estão na primeira e não estão na segunda.
--
-- Mostre quem já devolveu algum livro e não está com nenhum agora.
--
-- Banco: biblioteca
--   emprestimos (id, livro_id, leitor, retirada, devolucao)
--
-- Resultado esperado:
--   leitor
--   ------
--   Ana
--   Dora

SELECT leitor FROM emprestimos WHERE devolucao IS NOT NULL
INTERSECT
SELECT leitor FROM emprestimos WHERE devolucao IS NULL;

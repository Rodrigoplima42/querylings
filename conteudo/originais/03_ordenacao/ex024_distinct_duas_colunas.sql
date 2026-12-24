-- Exercício 24: O DISTINCT olha a linha inteira
--
-- O DISTINCT vale para todas as colunas do SELECT juntas: só some a linha que
-- for igual em tudo.
--
-- Cada leitor deve aparecer uma vez só, em ordem alfabética.
--
-- Banco: biblioteca
--   emprestimos (id, livro_id, leitor, retirada, devolucao)
--
-- Resultado esperado, nesta ordem:
--   leitor
--   ------
--   Ana
--   Beto
--   Caio
--   Dora

SELECT DISTINCT leitor, retirada
FROM emprestimos
ORDER BY leitor;

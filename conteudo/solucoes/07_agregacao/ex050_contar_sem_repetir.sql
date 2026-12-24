-- Exercício 50: Contando sem repetir
--
-- COUNT(DISTINCT coluna) conta quantos valores diferentes há.
--
-- Mostre quantos empréstimos a biblioteca fez e quantas pessoas pegaram livros.
--
-- Banco: biblioteca
--   emprestimos (id, livro_id, leitor, retirada, devolucao)
--
-- Resultado esperado:
--   emprestimos | pessoas
--   ------------|--------
--   7           | 4

SELECT
    COUNT(*) AS emprestimos,
    COUNT(DISTINCT leitor) AS pessoas
FROM emprestimos;

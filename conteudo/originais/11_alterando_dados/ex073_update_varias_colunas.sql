-- Exercício 73: Duas colunas no mesmo UPDATE
--
-- Para mudar mais de uma coluna, separe as mudanças com vírgula. A palavra SET
-- aparece uma vez só.
--
-- Beto devolveu A Casa do Rio em 10 de abril. Aproveite e corrija o nome dele
-- para Roberto nesse empréstimo.
--
-- Banco: biblioteca
--   emprestimos (id, livro_id, leitor, retirada, devolucao)
--
-- Resultado esperado:
--   id | leitor  | devolucao
--   ---|---------|-----------
--   2  | Roberto | 2026-04-10

UPDATE emprestimos
SET devolucao = '2026-04-10' AND leitor = 'Roberto'
WHERE id = 2;

SELECT id, leitor, devolucao FROM emprestimos WHERE id = 2;

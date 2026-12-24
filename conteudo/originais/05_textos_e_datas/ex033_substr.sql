-- Exercício 33: Um pedaço do texto
--
-- SUBSTR(texto, inicio, quantidade) recorta um pedaço. Em SQL, a primeira letra
-- é a posição 1, e não a 0.
--
-- Mostre o DDD de cada telefone: os dois primeiros números.
--
-- Banco: cadastro
--   contatos (id, nome, email, telefone, nascimento)
--
-- Resultado esperado:
--   id | ddd
--   ---|----
--   1  | 81
--   2  | 41
--   3  | 81
--   4  | 92

SELECT id, SUBSTR(telefone, 0, 2) AS ddd
FROM contatos;

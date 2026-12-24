-- Exercício 34: Trocando um pedaço
--
-- REPLACE(texto, o que sai, o que entra) troca todas as vezes em que o pedaço
-- aparece. Trocar por '' é o mesmo que apagar.
--
-- Mostre os telefones só com números: sem o espaço e sem o traço.
--
-- Banco: cadastro
--   contatos (id, nome, email, telefone, nascimento)
--
-- Resultado esperado:
--   id | so_numeros
--   ---|------------
--   1  | 81900000001
--   2  | 41900000002
--   3  | 81900000003
--   4  | 92900000004

SELECT id, REPLACE(REPLACE(telefone, '-', ''), ' ', '') AS so_numeros
FROM contatos;

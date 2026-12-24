-- Exercício 31: Maiúsculas não são minúsculas
--
-- Para o =, 'Ana' e 'ana' são textos diferentes. Quando os dados foram
-- digitados de qualquer jeito, passe tudo para minúsculas com LOWER antes de
-- comparar. O UPPER faz o contrário.
--
-- Encontre o contato com o e-mail carla@exemplo.com.
--
-- Banco: cadastro
--   contatos (id, nome, email, telefone, nascimento)
--
-- Resultado esperado:
--   id | email
--   ---|------------------
--   3  | Carla@Exemplo.com

SELECT id, email
FROM contatos
WHERE LOWER(email) = 'carla@exemplo.com';

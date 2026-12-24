-- Exercício 13: AND e OR na mesma condição
--
-- O AND é resolvido antes do OR, como a multiplicação antes da soma. Quando os
-- dois aparecem juntos, use parênteses para dizer o que vai com o quê.
--
-- Mostre os livros de romance ou policial, desde que sejam de 2012 em diante.
--
-- Banco: biblioteca
--   livros (id, titulo, autor_id, ano, paginas, genero)
--
-- Resultado esperado:
--   titulo          | genero   | ano
--   ----------------|----------|-----
--   A Casa do Rio   | romance  | 2012
--   Noite em Luanda | policial | 2019
--   O Último Trem   | policial | 2019
--   Vento Sul       | romance  | 2012

SELECT titulo, genero, ano
FROM livros
WHERE (genero = 'romance' OR genero = 'policial') AND ano >= 2012;

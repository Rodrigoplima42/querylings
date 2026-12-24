"""Explica em português, sem jargão, o que cada erro do SQLite quer dizer."""

import re

from executor import Situacao


def explicar(resultado):
    """A explicação do erro que parou o exercício, ou None se não houver uma."""
    if resultado.situacao is Situacao.NAO_TERMINA:
        return (
            "A consulta não parou de produzir linhas e precisei encerrá-la. Em um WITH RECURSIVE,\n"
            "a parte que se repete precisa de um WHERE que um dia deixe de ser verdadeiro."
        )
    if resultado.erro is None:
        return None
    for padrao, texto in EXPLICACOES:
        if re.search(padrao, resultado.erro.mensagem, re.IGNORECASE):
            return texto.strip()
    return None


# A primeira que servir é a usada, então as mais específicas vêm antes.
EXPLICACOES = [
    # Sintaxe
    (
        r"incomplete input",
        """
O comando acabou antes da hora: falta alguma coisa no fim dele. Procure um parêntese que
não foi fechado, um END de um CASE ou uma parte que ficou sem o que vinha depois.
""",
    ),
    (
        r"unrecognized token: \"['\"]",
        """
Uma aspa foi aberta e nunca foi fechada, então o resto do arquivo virou parte do texto.
""",
    ),
    (
        r"unrecognized token",
        """
Há um símbolo, ou um nome começando com número, que não existe em SQL.
""",
    ),
    (
        r"near \"(from|where|group|order|having|\))\": syntax error",
        """
O comando estava indo bem até essa palavra. Olhe o que vem logo antes dela: costuma ser uma
vírgula sobrando, um valor que ficou faltando ou uma parte fora de ordem. A ordem é SELECT,
FROM, WHERE, GROUP BY, HAVING, ORDER BY e LIMIT.
""",
    ),
    (
        r"near \"(select|insert|update|delete|create|drop|with|alter|begin|commit|rollback)\": syntax error",
        """
Um comando novo começou antes de o anterior terminar. Cada comando termina com ponto e
vírgula, e uma consulta dentro de outra fica entre parênteses.
""",
    ),
    (
        r"near \";\": syntax error",
        """
O ponto e vírgula chegou antes da hora: o comando ainda esperava alguma coisa. Olhe a última
palavra antes dele.
""",
    ),
    (
        r"syntax error",
        """
O SQLite não reconhece o que está escrito nesse ponto. Olhe ali e a palavra anterior: costuma
ser uma palavra escrita errado, uma vírgula que falta ou um texto sem aspas simples.
""",
    ),
    # Nomes
    (
        r"should this be a string literal in single-quotes",
        """
Aspas duplas são para nomes de colunas e tabelas. Um texto fica entre aspas simples: 'assim'.
""",
    ),
    (
        r"no such column: \w+\.\w+",
        """
Essa tabela, ou esse apelido, não tem uma coluna com esse nome, ou não aparece no FROM desta
consulta.
""",
    ),
    (
        r"no such column",
        """
Nenhuma tabela desta consulta tem uma coluna com esse nome. Pode ser um erro de digitação, um
texto sem as aspas simples ou uma coluna de uma tabela que não está no FROM.
""",
    ),
    (
        r"no such table",
        """
Não existe uma tabela com esse nome. Aperte b para ver as que existem. Se é uma que o próprio
exercício cria, ela precisa ser criada antes de ser usada.
""",
    ),
    (
        r"no such function",
        """
O SQLite não tem uma função com esse nome. Veja se está escrito certo: outros bancos têm
funções com nomes diferentes.
""",
    ),
    (
        r"no such savepoint",
        """
Não há um SAVEPOINT aberto com esse nome.
""",
    ),
    (
        r"ambiguous column name",
        """
Mais de uma tabela da consulta tem uma coluna com esse nome, e o banco não sabe qual você
quer. Diga de qual tabela ela é: tabela.coluna.
""",
    ),
    (
        r"cannot join using column",
        """
O USING só serve quando as duas tabelas têm uma coluna com esse mesmo nome.
""",
    ),
    (
        r"already exists",
        """
Já existe uma tabela, view ou índice com esse nome, e não pode haver dois.
""",
    ),
    (
        r"duplicate column name",
        """
A tabela já tem uma coluna com esse nome.
""",
    ),
    # Agregação e janelas
    (
        r"misuse of aggregate",
        """
COUNT, SUM, AVG, MIN e MAX só existem depois que as linhas são agrupadas, e o WHERE roda antes
disso. Para filtrar pelo resultado de uma delas, use HAVING, depois do GROUP BY.
""",
    ),
    (
        r"aggregate functions are not allowed in the GROUP BY",
        """
O GROUP BY diz como juntar as linhas, então não pode usar uma conta feita sobre linhas já
juntas. Agrupe por uma coluna.
""",
    ),
    (
        r"HAVING clause on a non-aggregate",
        """
O HAVING filtra grupos, e esta consulta não forma nenhum. Para filtrar linhas, use WHERE.
""",
    ),
    (
        r"window function",
        """
Essa função precisa de um OVER (...) logo depois dela, e só pode ficar no SELECT ou no ORDER
BY. Para filtrar pelo resultado, calcule em uma subconsulta, ou em um WITH, e filtre por fora.
""",
    ),
    (
        r"wrong number of arguments",
        """
A função recebeu valores a mais ou a menos entre os parênteses.
""",
    ),
    # Formas que não combinam
    (
        r"sub-select returns \d+ columns|row value misused",
        """
Nesse lugar cabe um valor só, e a subconsulta devolve mais de uma coluna. Deixe só a que
interessa no SELECT dela.
""",
    ),
    (
        r"do not have the same number of result columns",
        """
UNION, INTERSECT e EXCEPT empilham resultados, e por isso os dois lados precisam ter o mesmo
número de colunas.
""",
    ),
    (
        r"clause should come after",
        """
O ORDER BY e o LIMIT valem para o resultado já junto. Escreva-os uma vez só, no fim de tudo.
""",
    ),
    (
        r"(ORDER|GROUP) BY term out of range",
        """
Um número no ORDER BY ou no GROUP BY é a posição de uma coluna do SELECT, e não há tantas.
""",
    ),
    (
        r"ORDER BY term does not match",
        """
Depois de juntar consultas, só dá para ordenar por uma coluna que esteja no resultado.
""",
    ),
    (
        r"has \d+ columns but \d+ values|\d+ values for \d+ columns|all VALUES must have the same",
        """
O número de valores não é igual ao de colunas. Em um INSERT, cada coluna da lista precisa de
um valor, na mesma ordem.
""",
    ),
    (
        r"has no column named",
        """
O INSERT cita uma coluna que essa tabela não tem.
""",
    ),
    (
        r"has \d+ values for \d+ columns|table .* has \d+ columns",
        """
A lista de nomes entre parênteses não tem o mesmo tamanho do que a consulta devolve.
""",
    ),
    # Regras das tabelas
    (
        r"UNIQUE constraint failed",
        """
Já existe uma linha com esse valor em uma coluna que não aceita repetidos, como uma chave
primária. A mensagem diz a tabela e a coluna.
""",
    ),
    (
        r"NOT NULL constraint failed",
        """
Essa coluna não aceita ficar vazia. Dê um valor para ela no INSERT ou, se fizer sentido, um
DEFAULT na criação da tabela.
""",
    ),
    (
        r"CHECK constraint failed",
        """
O valor não obedece à regra do CHECK, escrita na criação da tabela.
""",
    ),
    (
        r"FOREIGN KEY constraint failed",
        """
Esse comando deixaria uma linha apontando para outra que não existe. Ou você está inserindo
uma referência a algo que ainda não foi criado, ou apagando algo que outros ainda usam.
""",
    ),
    (
        r"foreign key mismatch",
        """
Uma chave estrangeira precisa apontar para uma coluna que seja PRIMARY KEY ou UNIQUE na outra
tabela.
""",
    ),
    (
        r"ON CONFLICT clause does not match",
        """
O ON CONFLICT precisa citar uma coluna que seja PRIMARY KEY ou UNIQUE: só nelas há conflito.
""",
    ),
    (
        r"cannot store \w+ value in \w+ column|datatype mismatch",
        """
O valor não é do tipo que a coluna guarda, como um texto em uma coluna de números.
""",
    ),
    (
        r"unknown datatype|missing datatype",
        """
Em uma tabela STRICT, os tipos são só INTEGER, REAL, TEXT, BLOB e ANY.
""",
    ),
    (
        r"cannot (INSERT into|UPDATE) generated column",
        """
O valor de uma coluna gerada é sempre calculado pelo banco. Não dá para escrevê-lo.
""",
    ),
    (
        r"cannot modify .* because it is a view",
        """
Uma view é só uma consulta com nome. Os dados estão nas tabelas dela, e é lá que se mexe.
""",
    ),
    (
        r"Cannot add a (NOT NULL|UNIQUE|PRIMARY KEY|REFERENCES) column",
        """
As linhas que já existem precisam de algum valor na coluna nova. Com NOT NULL, dê também um
DEFAULT que não seja NULL.
""",
    ),
    # Transações
    (
        r"cannot start a transaction within a transaction",
        """
Já há uma transação aberta por um BEGIN. Termine-a com COMMIT ou ROLLBACK antes de abrir outra.
""",
    ),
    (
        r"cannot (commit|rollback) - no transaction is active",
        """
Não há uma transação aberta. Falta o BEGIN antes, ou ela já terminou.
""",
    ),
]

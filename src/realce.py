"""Colore os exemplos de SQL da teoria, como um editor faria."""

import re

from terminal import amarelo, ciano, magenta, verde

# A ordem importa: dentro de um texto ou de um comentário, nada mais é colorido.
PARTES = re.compile(
    r"""
    (?P<comentario>--.*)
    |(?P<texto>'(?:[^']|\'\')*')
    |(?P<tipo>\b(?:INTEGER|TEXT|REAL|BLOB)\b|\b[A-Z][A-Z_]+(?=\())
    |(?P<palavra>\b(?:ADD|AFTER|ALL|ALTER|ANALYZE|AND|AS|ASC|BEFORE|BEGIN|BETWEEN|BY|CASCADE|CASE|CHECK|COLUMN
        |COMMIT|CONFLICT|CREATE|CROSS|DEFAULT|DELETE|DESC|DISTINCT|DO|DROP|EACH|ELSE|END|ESCAPE|EXCEPT|EXISTS
        |EXPLAIN|FOR|FOREIGN|FROM|FULL|GROUP|HAVING|IGNORE|IN|INDEX|INNER|INSERT|INTERSECT|INTO|IS|JOIN|KEY
        |LEFT|LIKE|LIMIT|NEW|NOT|NOTHING|NULL|NULLS|OFFSET|OLD|ON|OR|ORDER|OVER|PARTITION|PLAN|PRAGMA|PRIMARY
        |QUERY|RECURSIVE|REFERENCES|RELEASE|RENAME|REPLACE|RESTRICT|RETURNING|RIGHT|ROLLBACK|ROW|ROWS|SAVEPOINT
        |SELECT|SET|TABLE|THEN|TO|TRIGGER|UNION|UNIQUE|UPDATE|USING|VALUES|VIEW|WHEN|WHERE|WINDOW|WITH)\b)
    |(?P<numero>\b\d+(?:\.\d+)?\b)
    """,
    re.VERBOSE,
)
CORES = {"comentario": verde, "texto": amarelo, "tipo": ciano, "palavra": magenta, "numero": amarelo}


def colorir(codigo):
    return PARTES.sub(lambda parte: CORES[parte.lastgroup](parte[0]), codigo)

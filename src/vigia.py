"""Roda um exercício em um processo separado e anota em um arquivo o que ele devolveu.

Uso: vigia.py <anotação> <banco.sql> <exercício.sql>
"""

import json
import re
import sqlite3
import sys

MAX_LINHAS = 1000

# Comentários e textos entre aspas contam como um pedaço só, para que um ; dentro deles não separe
# nada. Uma aspa que nunca fecha vai até o fim.
PEDACO = re.compile(
    r"""(?P<vazio>--[^\n]*|/\*.*?(?:\*/|$)|\s+)|'(?:[^']|'')*(?:'|$)|"(?:[^"]|"")*(?:"|$)|\w+|.""", re.DOTALL
)


def main():
    anotacao, banco, exercicio = sys.argv[1:]
    conexao = abrir(banco)
    with open(exercicio, encoding="utf-8", errors="replace") as arquivo:
        texto = arquivo.read()

    resultados, erro, sem_fim = [], None, False
    for inicio, comando in separar(texto):
        try:
            cursor = conexao.execute(comando)
            if cursor.description is None:
                continue
            linhas = cursor.fetchmany(MAX_LINHAS + 1)
        except sqlite3.Error as problema:
            posicao = inicio + localizar(conexao, comando, str(problema))
            erro = {
                "mensagem": str(problema),
                "linha": texto.count("\n", 0, posicao) + 1,
                "coluna": posicao - (texto.rfind("\n", 0, posicao) + 1) + 1,
            }
            break
        except MemoryError:
            sem_fim = True
            break
        colunas = [coluna[0] for coluna in cursor.description]
        if colunas[-1] == "detail":
            # Do EXPLAIN QUERY PLAN, só o texto interessa: os números mudam de uma versão para outra.
            colunas, linhas = ["plano"], [linha[-1:] for linha in linhas]
        if len(linhas) > MAX_LINHAS:
            linhas, sem_fim = linhas[:8], True
        resultados.append({"colunas": colunas, "linhas": [[como_texto(v) for v in linha] for linha in linhas]})
        if sem_fim:
            break

    with open(anotacao, "w", encoding="utf-8") as saida:
        json.dump({"resultados": resultados, "erro": erro, "sem_fim": sem_fim}, saida)


def abrir(banco):
    # Sem isolation_level, o Python não abre transações por conta própria.
    conexao = sqlite3.connect(":memory:", isolation_level=None)
    with open(banco, encoding="utf-8") as arquivo:
        conexao.executescript(arquivo.read())
    conexao.execute("PRAGMA foreign_keys = ON")
    # Por padrão, o SQLite aceita "Ana" como texto quando não há uma coluna com esse nome.
    conexao.setconfig(sqlite3.SQLITE_DBCONFIG_DQS_DML, False)
    conexao.setconfig(sqlite3.SQLITE_DBCONFIG_DQS_DDL, False)
    return conexao


def separar(texto):
    """Cada comando com a posição em que começa. Um CREATE TRIGGER tem ; no meio, e fica inteiro."""
    inicio = None
    for pedaco in PEDACO.finditer(texto):
        if pedaco["vazio"] is not None:
            continue
        if inicio is None:
            if pedaco[0] == ";":
                continue
            inicio = pedaco.start()
        if pedaco[0] == ";" and sqlite3.complete_statement(texto[inicio : pedaco.end()]):
            yield inicio, texto[inicio : pedaco.end()]
            inicio = None
    if inicio is not None:
        yield inicio, texto[inicio:].rstrip()


def localizar(conexao, comando, mensagem):
    """A posição do erro no comando. O SQLite só diz perto de quê ele está."""
    if mensagem == "incomplete input":
        return max(p.end() for p in PEDACO.finditer(comando) if p["vazio"] is None) - 1
    citado = re.search(
        r'near "(.*?)": syntax error|unrecognized token: "(.*)"|(?:no such column|no such table|no such function'
        r"|ambiguous column name|no such index|no such view): (\S+)|misuse of (?:window function|aggregate function|aggregate:?)"
        r" (\w+)|(?:table|view|index|trigger) (\w+) already exists|wrong number of arguments to function (\w+)"
        r"|has no column named (\w+)|Cannot add a (\w+) column",
        mensagem,
        re.DOTALL,
    )
    if not citado:
        return 0
    nome = next(grupo for grupo in citado.groups() if grupo is not None)
    pedacos = [p for p in PEDACO.finditer(comando) if p["vazio"] is None]
    if "syntax error" in mensagem:
        # O comando cortado logo depois do culpado dá o mesmo erro; cortado antes, dá outro.
        for pedaco in pedacos:
            if pedaco[0].lower() == nome.lower() and _erro_de(conexao, comando[: pedaco.end()]) == mensagem:
                return pedaco.start()
    simples = nome.rpartition(".")[2].strip("\"'").lower()
    for pedaco in pedacos:
        if pedaco[0].strip("\"'").lower() == simples or (len(nome) > 1 and pedaco[0].startswith(nome)):
            return pedaco.start()
    return max(comando.lower().find(nome.lower()), 0)


def _erro_de(conexao, comando):
    """O EXPLAIN faz o SQLite ler o comando sem executá-lo."""
    try:
        conexao.execute("EXPLAIN " + comando).close()
    except sqlite3.Error as problema:
        return str(problema)
    return None


def como_texto(valor):
    if valor is None:
        return "NULL"
    if isinstance(valor, float):
        return repr(round(valor, 6) + 0.0)
    if isinstance(valor, bytes):
        return f"x'{valor.hex()}'"
    return str(valor)


main()

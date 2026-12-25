"""Roda os exercícios em outro processo, com um banco novo na memória a cada vez."""

import json
import os
import re
import sqlite3
import subprocess
import sys
import tempfile
from collections import Counter
from dataclasses import dataclass, field
from enum import Enum, auto
from pathlib import Path

LIMITE_SEGUNDOS = 5

# Memória em KB e tempo de processador em segundos. O segundo só serve para o caso de o querylings
# ser morto e deixar para trás uma consulta que não termina.
COM_LIMITES = 'ulimit -v 1500000; ulimit -t 20; exec "$0" "$@"'


class Situacao(Enum):
    PASSOU = auto()
    NAO_ENTENDEU = auto()  # erro de sintaxe
    DEU_ERRO = auto()  # o comando faz sentido, mas o banco o recusou
    DIFERENTE = auto()  # o resultado não é o esperado
    NAO_TERMINA = auto()


@dataclass
class Erro:
    mensagem: str
    linha: int
    coluna: int
    trecho: str


@dataclass
class Tabela:
    """O resultado de uma consulta, com todos os valores já em texto."""

    colunas: list
    linhas: list
    em_ordem: bool = True  # só importa na esperada


@dataclass
class Resultado:
    situacao: Situacao
    tabelas: list = field(default_factory=list)
    erro: Erro | None = None
    diferenca: str = ""

    @property
    def passou(self):
        return self.situacao is Situacao.PASSOU


def avaliar(exercicio, fonte):
    """A fonte é o arquivo do aluno, o original ou a solução do exercício."""
    anotado = rodar(exercicio.banco, fonte)
    if anotado is None:
        return Resultado(Situacao.NAO_TERMINA)
    tabelas = [Tabela(t["colunas"], t["linhas"]) for t in anotado["resultados"]]
    if anotado["sem_fim"]:
        return Resultado(Situacao.NAO_TERMINA, tabelas)
    if erro := anotado["erro"]:
        trecho = fonte.read_text(encoding="utf-8", errors="replace").split("\n")[erro["linha"] - 1]
        sintaxe = any(t in erro["mensagem"] for t in ("syntax error", "incomplete input", "unrecognized token"))
        situacao = Situacao.NAO_ENTENDEU if sintaxe else Situacao.DEU_ERRO
        return Resultado(situacao, tabelas, Erro(erro["mensagem"], erro["linha"], erro["coluna"], trecho))
    if diferenca := comparar(exercicio.esperadas, tabelas):
        return Resultado(Situacao.DIFERENTE, tabelas, diferenca=diferenca)
    return Resultado(Situacao.PASSOU, tabelas)


def rodar(banco, fonte):
    """O que o vigia.py anotou, ou None se foi preciso encerrá-lo."""
    with tempfile.TemporaryDirectory(prefix="querylings-") as pasta:
        anotacao = Path(pasta, "resultado.json")
        vigia = Path(__file__).with_name("vigia.py")
        comando = ["sh", "-c", COM_LIMITES, sys.executable, "-X", "utf8", vigia, anotacao, banco, fonte]
        try:
            # O relógio do exercício é sempre o mesmo fuso, para datas não mudarem de um lugar para outro.
            terminou = subprocess.run(
                comando, capture_output=True, text=True, timeout=LIMITE_SEGUNDOS, env={**os.environ, "TZ": "UTC"}
            )
        except subprocess.TimeoutExpired:
            return None
        if not anotacao.exists():
            if terminou.returncode < 0 or "MemoryError" in terminou.stderr:
                return None
            raise RuntimeError(f"o vigia.py falhou em {fonte}:\n{terminou.stderr}")
        return json.loads(anotacao.read_text(encoding="utf-8"))


def comparar(esperadas, obtidas):
    """Em português, a primeira diferença entre o que era esperado e o que veio, ou "" se não houver."""
    if not obtidas:
        return "Nenhuma consulta devolveu um resultado."
    for numero, (esperada, obtida) in enumerate(zip(esperadas, obtidas), start=1):
        if diferenca := _comparar_tabelas(esperada, obtida):
            return (f"No {numero}º resultado: " if len(esperadas) > 1 else "") + diferenca
    if len(obtidas) != len(esperadas):
        return f"O esperado são {_contar(esperadas, 'resultado')}, e o seu tem {len(obtidas)}."
    return ""


def _comparar_tabelas(esperada, obtida):
    if len(esperada.colunas) != len(obtida.colunas):
        return (
            f"o esperado tem {_contar(esperada.colunas, 'coluna')} ({', '.join(esperada.colunas)}), "
            f"e o seu tem {len(obtida.colunas)} ({', '.join(obtida.colunas)})."
        )
    certas = [tuple(map(_sem_zero, linha)) for linha in esperada.linhas]
    vieram = [tuple(map(_sem_zero, linha)) for linha in obtida.linhas]
    faltam = list((Counter(certas) - Counter(vieram)).elements())
    sobram = list((Counter(vieram) - Counter(certas)).elements())
    if faltam or sobram:
        partes = []
        if len(certas) != len(vieram):
            partes.append(f"o esperado tem {_contar(certas, 'linha')}, e o seu tem {len(vieram)}.")
        partes += [f"falta a linha:  {' | '.join(faltam[0])}"] if faltam else []
        partes += [f"está sobrando:  {' | '.join(sobram[0])}"] if sobram else []
        return "\n".join(partes)
    if esperada.em_ordem and certas != vieram:
        return "as linhas estão certas, mas não nessa ordem."
    for posicao, (certa, veio) in enumerate(zip(esperada.colunas, obtida.colunas), start=1):
        if certa.lower() != veio.lower():
            return f"os valores estão certos, mas a coluna {posicao} deveria se chamar {certa}, e não {veio}."
    return ""


def _contar(lista, nome):
    return f"{len(lista)} {nome}" + ("s" if len(lista) != 1 else "")


def _sem_zero(valor):
    """Para o banco, 5 e 5.0 são iguais, e o aluno pode ter chegado a qualquer um dos dois."""
    return re.sub(r"^(-?\d+)\.0$", r"\1", valor)


def desenhar(tabela):
    """A tabela em linhas de texto alinhadas: os nomes das colunas, um traço e os valores."""
    todas = [tabela.colunas, *tabela.linhas]
    larguras = [max(len(linha[i]) for linha in todas) for i in range(len(tabela.colunas))]
    linhas = [" | ".join(v.ljust(largura) for v, largura in zip(linha, larguras)).rstrip() for linha in todas]
    linhas.insert(1, "-|-".join("-" * largura for largura in larguras))
    return linhas


def ler_tabela(linhas, em_ordem):
    """O caminho de volta do desenhar."""
    separadas = [[celula.strip() for celula in linha.split("|")] for linha in linhas]
    return Tabela(separadas[0], separadas[2:], em_ordem)


def ler_banco(banco):
    """O nome e o conteúdo de cada tabela do banco."""
    conexao = sqlite3.connect(":memory:")
    conexao.executescript(banco.read_text(encoding="utf-8"))
    nomes = [nome for (nome,) in conexao.execute("SELECT name FROM sqlite_schema WHERE type = 'table' ORDER BY rowid")]
    tabelas = []
    for nome in nomes:
        cursor = conexao.execute(f'SELECT * FROM "{nome}"')
        linhas = [["NULL" if valor is None else str(valor) for valor in linha] for linha in cursor]
        tabelas.append((nome, Tabela([coluna[0] for coluna in cursor.description], linhas)))
    conexao.close()
    return tabelas

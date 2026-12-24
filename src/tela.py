"""Tudo o que é impresso na tela."""

from pathlib import Path

from executor import Situacao, desenhar, ler_banco
from explicador import explicar
from realce import colorir
from terminal import amarelo, apagado, ciano, negrito, verde, vermelho

MAX_LINHAS = 30
LARGURA_BARRA = 30


def cabecalho(curso, exercicio):
    feitos, total = curso.total_feitos, len(curso.exercicios)
    cheio = feitos * LARGURA_BARRA // total
    barra = verde("█" * cheio) + apagado("░" * (LARGURA_BARRA - cheio))
    print(f"{negrito('QUERYLINGS')}  {barra}  {feitos}/{total}\n")
    print(negrito(f"Exercício {exercicio.numero}: {exercicio.titulo}"))
    print(ciano(caminho(exercicio.arquivo)) + "\n")


def resultado(r):
    for tabela in r.tabelas:
        _tabela(tabela)

    match r.situacao:
        case Situacao.PASSOU:
            print(verde(negrito("✓ Passou!")))
        case Situacao.NAO_ENTENDEU:
            print(vermelho(negrito("✗ O SQLite não entendeu o comando")))
            _erro(r.erro)
        case Situacao.DEU_ERRO:
            print(vermelho(negrito("✗ O banco recusou o comando")))
            _erro(r.erro)
        case Situacao.DIFERENTE:
            print(vermelho(negrito("✗ Funciona, mas o resultado não é o esperado")))
            for linha in r.diferenca.split("\n"):
                print("  " + linha[0].upper() + linha[1:])
        case Situacao.NAO_TERMINA:
            print(vermelho(negrito("✗ A consulta não termina")))


def _erro(erro):
    print()
    print(vermelho(f"linha {erro.linha}: ") + erro.mensagem)
    margem = f"{erro.linha:5} | "
    print(apagado(margem) + erro.trecho.replace("\t", " "))
    print(" " * (len(margem) + erro.coluna - 1) + vermelho("^"))
    print()


def _tabela(tabela):
    nomes, traco, *linhas = desenhar(tabela)
    print("  " + negrito(nomes))
    print("  " + apagado(traco))
    for linha in linhas[:MAX_LINHAS]:
        print("  " + linha)
    if len(linhas) > MAX_LINHAS:
        print(apagado(f"  ... e mais {len(linhas) - MAX_LINHAS} linhas"))
    if not linhas:
        print(apagado("  (nenhuma linha)"))
    print()


def banco(exercicio):
    """As tabelas com que o exercício começa, com tudo o que há nelas."""
    print(negrito(f"Banco {exercicio.nome_do_banco}") + "  " + ciano(caminho(exercicio.banco)) + "\n")
    tabelas = ler_banco(exercicio.banco)
    for nome, tabela in tabelas:
        print(amarelo(negrito(nome)))
        _tabela(tabela)
    if not tabelas:
        print("Este exercício começa sem nenhuma tabela.\n")


def dicas(exercicio, r, quantas):
    """O botão de dica: explica o erro atual e mostra as primeiras dicas do exercício."""
    print()
    if explicacao := explicar(r):
        print(amarelo(negrito("O que esse erro quer dizer")))
        _recuado(explicacao)
    total = len(exercicio.dicas)
    for numero, dica in enumerate(exercicio.dicas[: max(quantas, 0)], start=1):
        print(amarelo(negrito(f"Dica {numero} de {total}")))
        _recuado(dica)


def _recuado(texto):
    for linha in texto.split("\n"):
        print("  " + linha)
    print()


def teoria(exercicio):
    """O botão de teoria: o que está por trás do exercício, sem entregar a resposta."""
    titulo, _, texto = exercicio.teoria.partition("\n")
    print(amarelo(negrito(f"Teoria: {titulo}")) + "\n")
    for linha in texto.strip("\n").split("\n"):
        # Os exemplos de código são as linhas recuadas.
        print("  " + (colorir(linha) if linha.startswith("    ") else linha) if linha else "")


def solucao(exercicio):
    print(apagado(f"Compare com uma solução possível: {caminho(exercicio.solucao)}"))


def mapa(curso, atual):
    """Uma linha por tópico, para caber na tela."""
    print(negrito(f"Progresso: {curso.total_feitos}/{len(curso.exercicios)}") + "\n")
    for topico, grupo in curso.por_topico:
        marcas = "".join(amarelo("▶") if e == atual else _marca(curso, e) for e in grupo)
        print(f"  {topico:<18} {grupo[0].numero:3} a {grupo[-1].numero:<3}  {marcas}")
    print()


def lista(curso):
    for topico, grupo in curso.por_topico:
        print(negrito(topico))
        for e in grupo:
            print(f"  {_marca(curso, e)} {e.numero:3}  {e.titulo}")
    print(f"\nFeitos: {curso.total_feitos}/{len(curso.exercicios)}")


def _marca(curso, exercicio):
    return verde("✓") if curso.feito(exercicio) else apagado("·")


def fim():
    print(verde(negrito("Você terminou todos os exercícios. Parabéns!")))


def caminho(arquivo):
    """Relativo à pasta atual, se estiver dentro dela."""
    atual = Path.cwd()
    return str(arquivo.relative_to(atual) if arquivo.is_relative_to(atual) else arquivo)

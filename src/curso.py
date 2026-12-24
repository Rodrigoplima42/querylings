"""Os exercícios, na ordem do curso, e o progresso do aluno."""

from dataclasses import dataclass
from functools import cached_property
from itertools import groupby, takewhile
from pathlib import Path

from executor import ler_tabela

MARCA_BANCO = "-- Banco: "
MARCA_ESPERADO = "-- Resultado esperado"


@dataclass(frozen=True)
class Exercicio:
    """O original, a solução, as dicas e a teoria ficam em conteudo/ e nunca mudam; o aluno edita a
    cópia que está em exercicios/."""

    raiz: Path
    topico: str  # 07_agregacao
    nome: str  # ex047_group_by

    @property
    def numero(self):
        return int(self.nome[2:5])

    @property
    def arquivo(self):
        return self.raiz / "exercicios" / self.topico / f"{self.nome}.sql"

    @property
    def original(self):
        return self.raiz / "conteudo" / "originais" / self.topico / f"{self.nome}.sql"

    @property
    def solucao(self):
        return self.raiz / "conteudo" / "solucoes" / self.topico / f"{self.nome}.sql"

    @cached_property
    def _linhas(self):
        return self.original.read_text(encoding="utf-8").splitlines()

    @property
    def titulo(self):
        """A primeira linha do arquivo é sempre "-- Exercício 40: Título"."""
        return self._linhas[0].partition(":")[2].strip()

    @cached_property
    def dicas(self):
        """Da mais leve para a mais direta. No arquivo, são separadas por uma linha com "~"."""
        arquivo = self.raiz / "conteudo" / "dicas" / self.topico / f"{self.nome}.txt"
        return arquivo.read_text(encoding="utf-8").strip().split("\n~\n")

    @cached_property
    def teoria(self):
        """O que está por trás do exercício. A primeira linha é o título. Vazio se não houver."""
        arquivo = self.raiz / "conteudo" / "teoria" / self.topico / f"{self.nome}.txt"
        return arquivo.read_text(encoding="utf-8").strip() if arquivo.exists() else ""

    @cached_property
    def nome_do_banco(self):
        return next(li for li in self._linhas if li.startswith(MARCA_BANCO)).removeprefix(MARCA_BANCO).strip()

    @property
    def banco(self):
        """As tabelas com que o exercício começa."""
        return self.raiz / "conteudo" / "bancos" / f"{self.nome_do_banco}.sql"

    @cached_property
    def esperadas(self):
        """As tabelas dos blocos "Resultado esperado" do cabeçalho, para o aluno também poder ver. Há
        um bloco para cada consulta do exercício."""
        tabelas = []
        for posicao, marca in enumerate(self._linhas):
            if marca.startswith(MARCA_ESPERADO):
                bloco = takewhile(lambda linha: linha.startswith("--   "), self._linhas[posicao + 1 :])
                tabelas.append(ler_tabela([linha[5:] for linha in bloco], "nesta ordem" in marca))
        return tabelas

    def voltar_ao_original(self):
        self.arquivo.parent.mkdir(parents=True, exist_ok=True)
        self.arquivo.write_bytes(self.original.read_bytes())


class Curso:
    def __init__(self, raiz):
        originais = sorted((raiz / "conteudo" / "originais").glob("*/ex*.sql"))
        self.exercicios = [Exercicio(raiz, a.parent.name, a.stem) for a in originais]
        self._progresso = raiz / ".progresso"
        self._feitos = set()
        if self._progresso.exists():
            self._feitos.update(self._progresso.read_text(encoding="utf-8").split())

    @property
    def total_feitos(self):
        return sum(map(self.feito, self.exercicios))

    @property
    def por_topico(self):
        return [(topico, list(grupo)) for topico, grupo in groupby(self.exercicios, lambda e: e.topico)]

    def feito(self, exercicio):
        return exercicio.nome in self._feitos

    def por_numero(self, numero):
        return next((e for e in self.exercicios if e.numero == numero), None)

    def primeiro_pendente(self):
        return next((e for e in self.exercicios if not self.feito(e)), None)

    def proximo_pendente(self, atual):
        """O próximo depois do atual; se não houver, volta aos que foram pulados."""
        depois = (e for e in self.exercicios if e.numero > atual.numero and not self.feito(e))
        return next(depois, None) or self.primeiro_pendente()

    def preparar_exercicios(self):
        """Cria em exercicios/ as cópias que ainda não existem, sem tocar nas que o aluno já editou."""
        for exercicio in self.exercicios:
            if not exercicio.arquivo.exists():
                exercicio.voltar_ao_original()

    def marcar_feito(self, exercicio):
        if not self.feito(exercicio):
            self._feitos.add(exercicio.nome)
            self._salvar()

    def recomecar(self, exercicio):
        exercicio.voltar_ao_original()
        self._feitos.discard(exercicio.nome)
        self._salvar()

    def recomecar_tudo(self):
        for exercicio in self.exercicios:
            exercicio.voltar_ao_original()
        self._feitos.clear()
        self._salvar()

    def _salvar(self):
        self._progresso.write_text("".join(f"{n}\n" for n in sorted(self._feitos)), encoding="utf-8")

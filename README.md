<p align="center">
  <img src="logo.svg" alt="querylings" width="520">
</p>

100 exercícios curtos para aprender SQL. Cada um é uma consulta quebrada ou
incompleta: você conserta, salva e vê a tabela do resultado na hora. É irmão do
javalings, do cpplings, do sharplings, do gopherlings, do snakelings, do
crablings, do jslings e do typelings.

> [!IMPORTANT]
> - **Tudo aqui foi gerado por IA:** o código, os exercícios, as soluções, as
>   dicas, a teoria, a logo e este texto, com o Claude Code, da Anthropic. Pode
>   haver erros.
> - **Só funciona em Linux.**
> - **Inspirado no [rustlings](https://github.com/rust-lang/rustlings)**, os
>   exercícios de Rust que deram origem à ideia. Este projeto não é oficial nem
>   tem ligação com ele.

Precisa do Python 3.12 ou mais novo, que já vem na maioria das distribuições e
já traz o banco de dados usado aqui, o SQLite (3.39 ou mais novo). Não há mais
nada para instalar.

**Para ler ou imprimir:** a teoria deste curso também está em uma [apostila em PDF](https://github.com/Rodrigoplima42/buglings-curse/blob/main/pdf/apostila-sql.pdf), com desenhos. A numeração é a mesma dos exercícios.

## Como usar

```sh
git clone https://github.com/Rodrigoplima42/querylings.git
cd querylings
./querylings
```

Deixe o programa aberto em um terminal e edite, no seu editor, o arquivo que
ele indicar dentro de `exercicios/`. A cada vez que você salva, ele roda de
novo, sempre em um banco novo: não há como estragar os dados.

A pasta `exercicios/` é criada na primeira vez que você roda. Ela e o seu
progresso ficam só no seu computador: o git ignora os dois.

| Tecla | O que faz |
|-------|-----------|
| `d` | **Dica.** Explica em português o erro atual e mostra uma dica. Aperte de novo para a próxima, cada vez mais direta |
| `e` | **Teoria.** Explica o que está por trás do exercício, com outro exemplo e os enganos mais comuns. Aperte de novo para voltar |
| `n` | Vai para o próximo, depois que o exercício passa |
| `p` | Pula o exercício e deixa para depois |
| `b` | Mostra o banco: as tabelas do exercício, com tudo o que há nelas |
| `l` | Mostra o progresso e permite ir para qualquer exercício |
| `r` | Recomeça o exercício do zero (pede confirmação) |
| `t` | Reseta tudo: devolve todos os exercícios ao original e zera o progresso (pede para digitar `sim`) |
| `s` | Sai. O progresso fica salvo |

Também há comandos avulsos, como `./querylings rodar 12`, `./querylings dica 12`,
`./querylings teoria 12` e `./querylings banco 12`. Veja todos com
`./querylings ajuda`.

## Como o resultado é conferido

No começo de cada arquivo está o resultado esperado. Os valores e os nomes das
colunas precisam ser os mesmos. A ordem das linhas só conta quando o exercício
diz "nesta ordem".

## O que ele reprova além do normal

O SQLite é mais tolerante que outros bancos. Aqui, duas coisas são diferentes do
padrão dele:

- um texto entre aspas duplas é um erro, como manda o SQL;
- as chaves estrangeiras são conferidas (`PRAGMA foreign_keys = ON`).

Quase tudo o que está nos exercícios vale também para o PostgreSQL, o MySQL e
outros. O que mais muda de um banco para outro são as funções de data e os tipos
das colunas.

## Temas

| Exercícios | Tema |
|-----------|------|
| 1 a 7 | Primeiros passos |
| 8 a 17 | Filtros com `WHERE` |
| 18 a 24 | Ordenação, `LIMIT` e `DISTINCT` |
| 25 a 30 | Contas, textos e `CASE` |
| 31 a 37 | Funções de texto e de data |
| 38 a 41 | `NULL` |
| 42 a 50 | Agregação e `GROUP BY` |
| 51 a 60 | Junções |
| 61 a 66 | Subconsultas |
| 67 a 69 | `UNION`, `INTERSECT` e `EXCEPT` |
| 70 a 76 | `INSERT`, `UPDATE` e `DELETE` |
| 77 a 83 | Criação de tabelas e regras |
| 84 a 85 | Transações |
| 86 a 88 | `WITH` e consultas recursivas |
| 89 a 95 | Funções de janela |
| 96 a 99 | Views, índices e gatilhos |
| 100 | Desafio final |

## Como mexer no conteúdo

- `conteudo/originais`: os exercícios como o aluno os recebe. São copiados para
  `exercicios/`, e só o que ainda não existe lá é copiado.
- `conteudo/solucoes`: uma solução para cada exercício.
- `conteudo/dicas`: as dicas, da mais leve à mais direta, separadas por `~`.
- `conteudo/teoria`: a teoria de cada exercício. A primeira linha é o título, e as
  linhas recuadas com 4 espaços são código.
- `conteudo/bancos`: as tabelas com que os exercícios começam.
- `src/vigia.py`: roda o exercício em outro processo e anota o resultado.
- `src/explicador.py`: a explicação de cada erro.
- `src/realce.py`: as cores dos exemplos de código da teoria.
- `logo.svg` e `icone.svg`: a logo, com e sem o nome.

A ordem é a do nome dos arquivos. No cabeçalho de um exercício, a linha
`-- Banco:` diz com quais tabelas ele começa, e cada bloco
`-- Resultado esperado:` é comparado com o resultado de uma consulta, na ordem em
que aparecem. Com `, nesta ordem` antes dos dois pontos, a ordem das linhas
também é conferida.

Depois de mudar algo, rode `./querylings validar`, ou
`./querylings validar 12 13` para conferir só alguns: ele confere se todo
original falha, se toda solução passa, se todo erro tem explicação e se nenhuma
teoria está faltando.

## Licença

[MIT](LICENSE). Você pode usar, modificar e distribuir à vontade, mantendo o aviso
da licença. O projeto é entregue como está, sem nenhuma garantia, e o autor não
se responsabiliza por problemas causados pelo uso.

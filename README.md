# Rua Cimarron

*Sobreviva às noites como o último homem vivo.*

Jogo de sobrevivência top-down inspirado no livro **Eu Sou a Lenda** (1954), de Richard Matheson. Trabalho acadêmico da disciplina **Fundamentos de Sistemas de Informação** — curso de Sistemas de Informação da **Universidade do Estado do Amazonas (UEA)**.

| | |
|---|---|
| 🎮 **Jogar no navegador** | https://tiago-jura.itch.io/rua-cimarron |
| 🌐 **Site do jogo** | https://sites.google.com/view/ruacimarron |
| 📅 **Cronograma (GitHub Projects / Gantt)** | https://github.com/users/tiagojura/projects/1 |
| 📄 **Game Design Document** | [docs/GDD.md](docs/GDD.md) |

---

## Sobre o jogo

Los Angeles, 1976. Uma pandemia transformou a humanidade em criaturas noturnas. Robert Neville é, até onde sabe, o único sobrevivente. De dia, a cidade é silenciosa e segura. À noite, os infectados cercam a sua casa na Rua Cimarron.

O jogador controla Neville e precisa sobreviver a **três noites**.

## Como jogar

| Ação | Tecla |
|---|---|
| Mover | **WASD** ou **setas** |
| Recomeçar (nas telas de fim) | **Enter** |

**Regras:**
- O relógio no canto da tela mostra o dia, a fase (dia ou noite) e o tempo restante.
- **Quando anoitecer, Neville precisa estar dentro de casa.** Se estiver fora, a partida termina.
- À noite, infectados surgem nos cantos do mapa e perseguem Neville. Eles podem entrar pela porta e pelas janelas. Se alcançarem Neville, a partida termina.
- A cada noite surgem mais infectados (2, 3 e 4). Ao amanhecer, eles desaparecem.
- **Sobreviva à terceira noite para vencer.**

## Relação com o livro

| No jogo | No livro |
|---|---|
| Ciclo de dia e noite | De dia Neville sai em segurança; à noite os vampiros cercam a casa |
| Derrota fora de casa ao anoitecer | O episódio em que o relógio de Neville para e ele é surpreendido longe de casa ao entardecer |
| A casa como única proteção | A casa fortificada de Neville, com janelas tapadas |
| Inimigos "infectados" | No livro, o vampirismo é causado por um bacilo, ou seja, uma infecção |

A inspiração vem do livro, e não das adaptações para o cinema.

## Como executar a partir do código-fonte

1. Instale o **Godot 4.7.2** (versão padrão, não a .NET): https://godotengine.org
2. Clone o repositório:
   ```
   git clone https://github.com/tiagojura/rua-cimarron.git
   ```
3. No Godot, clique em **Import** e selecione o arquivo `project.godot`.
4. Aperte **F5** para jogar.

## Arquitetura

O jogo é organizado em **cenas** do Godot, cada uma com sua responsabilidade:

| Cena | Arquivo | Responsabilidade |
|---|---|---|
| **Mundo** | `mundo/mundo.tscn` + `mundo.gd` | Cena principal. Contém o mapa (TileMapLayer com colisão), controla o ciclo de dia e noite como uma **máquina de estados**, atualiza o relógio (HUD), verifica se Neville está em casa ao anoitecer (Area2D) e cria/remove os infectados |
| **Jogador** | `entidades/jogador/` | Neville (CharacterBody2D): movimento em 8 direções com velocidade normalizada e animação nas 4 direções |
| **Infectado** | `entidades/infectado/` | Inimigo (CharacterBody2D): persegue o alvo calculando a direção entre as posições; causa a derrota ao alcançá-lo. É instanciado por código a partir da cena-molde |
| **Telas finais** | `telas/` | Telas de vitória e derrota, que reiniciam o jogo com Enter (`tela_final.gd`, reaproveitado pelas duas) |

```
rua-cimarron/
├── assets/thelazystone/   # sprites utilizados (ver CREDITOS.md)
├── docs/GDD.md            # Game Design Document
├── entidades/
│   ├── jogador/           # cena e script do Neville
│   └── infectado/         # cena e script do infectado
├── mundo/                 # cena principal, script do ciclo e TileSet
├── telas/                 # telas de vitória e derrota
└── project.godot
```

## Escopo

**Entregue nesta versão:** mapa com colisão, movimento e animação do jogador, ciclo de dia e noite com relógio, regra de estar em casa ao anoitecer, infectados que surgem à noite e perseguem o jogador, condições de vitória e derrota, publicação para navegador.

**Planejado, mas não implementado** (retirado do escopo no replanejamento, por prazo): janelas com resistência e conserto com tábuas, coleta de recursos, alho, caça com estacas, áudio, menu inicial e diário. Essas funcionalidades estão registradas como trabalho futuro no GitHub Projects.

## Processo de desenvolvimento

- **Planejamento:** análise do livro, Game Design Document e escopo dividido em MVP e extras.
- **Cronograma:** GitHub Projects com diagrama de Gantt, issues ligadas aos commits (`closes #N`).
- **Versionamento:** Git e GitHub, com commits por funcionalidade seguindo o padrão Conventional Commits.
- **Replanejamento:** diante de atrasos, o escopo foi reduzido duas vezes, priorizando entregar um jogo completo (com vitória e derrota) em vez de muitos sistemas incompletos.

## Tecnologias

- **Godot 4.7.2** — engine (renderizador Compatibility, para exportação web)
- **GDScript** — linguagem do código-fonte
- **Git e GitHub** — versionamento
- **GitHub Projects** — cronograma e diagrama de Gantt
- **itch.io** — publicação do jogo no navegador
- **Google Sites** — site do jogo

## Uso de inteligência artificial

A inteligência artificial (Claude) foi usada como **mentora**, para aprender as ferramentas (Godot, Git, GitHub Projects), apoiar o planejamento e revisar o código escrito pelo autor. **Todo o código-fonte do jogo foi escrito pelo autor.** Os textos deste README e do site foram redigidos com auxílio de IA e revisados pelo autor.

## Créditos

- **Desenvolvimento:** Tiago ([tiagojura](https://github.com/tiagojura))
- **Arte:** Post-Apocalypse Pixel Art Asset Pack, de TheLazyStone — https://thelazystone.itch.io/post-apocalypse-pixel-art-asset-pack (detalhes em [CREDITOS.md](CREDITOS.md))
- **Obra de inspiração:** *Eu Sou a Lenda*, de Richard Matheson
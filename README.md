![MagnosMax Team](assets/magnos-max-team.png)

# MagnosMax

Executador experimental de títulos Xbox Series no Windows, usando Direct3D 12.
O projeto é distribuído como código-fonte Rust e não inclui arquivos do jogo.

## Teste rápido para a equipe

Baixe o pacote pronto na [release v0.1.1](https://github.com/newmagnos25/MagnosMax/releases/tag/v0.1.1):

[**Baixar MagnosMax-teste-equipe.zip**](https://github.com/newmagnos25/MagnosMax/releases/download/v0.1.1/MagnosMax-teste-equipe.zip)

1. Extraia o ZIP. Ele criará a pasta `MagnosMax-teste-equipe`.
2. Abra essa pasta e execute `Iniciar-MagnosMax.cmd`.
3. Informe a pasta que contém `game_scarlett_master.exe` quando solicitado.
4. O caminho será salvo e o perfil recomendado será iniciado automaticamente nas próximas vezes.

O pacote não contém arquivos do jogo. Cada integrante deve usar uma cópia legítima instalada em sua própria máquina. O manual completo está em [`MagnosMax-teste-equipe/README-TESTE.md`](MagnosMax-teste-equipe/README-TESTE.md).

Para medir desempenho de forma comparável, use `teste\Teste-A.cmd` e `teste\Teste-B.cmd` no mesmo local e direção da câmera. O roteiro para registrar FPS, GPU, driver e logs está em [`MagnosMax-teste-equipe/RELATORIO-FPS.md`](MagnosMax-teste-equipe/RELATORIO-FPS.md). O perfil `teste\Jogar-Melhor-8GB.cmd` é destinado a placas com 8 GB de VRAM.

## Requisitos

- Windows x64;
- Rust 1.88 ou superior (`rustup` recomendado);
- GPU com suporte a Direct3D 12;
- uma cópia legítima do jogo Xbox em uma pasta local, contendo
  `game_scarlett_master.exe`;
- arquivos do NVIDIA Streamline/DLSS ou AMD FidelityFX quando o perfil escolhido
  usar essas tecnologias.

## Compilar

Abra o PowerShell ou o Prompt de Comando nesta pasta e execute:

```bat
Compilar-MagnosMax.cmd
```

O script executa `cargo build --release -p magnosmax`, grava o log em
`compilar.log` e copia o resultado para `teste\magnosmax.exe`.

Também é possível compilar manualmente:

```powershell
cd MagnosMax-src
cargo build --release -p magnosmax
```

## Preparar a pasta de jogo

1. Abra `teste\pasta-do-jogo.txt`.
2. Substitua a única linha pelo caminho absoluto da pasta que contém
   `game_scarlett_master.exe`.
3. Salve o arquivo e mantenha os dados do jogo fora deste repositório.

Para não usar o arquivo, defina a variável de ambiente na sessão:

```powershell
$env:MAGNOSMAX_GAME_DIR = 'C:\\Caminho\\Do\\Jogo'
```

## Jogar

Entre em `teste` e execute um dos atalhos:

```bat
Jogar-Melhor.cmd       :: perfil recomendado, 30 FPS
Jogar.cmd sd           :: Series S + DLSS Quality, sem geração de quadros
Jogar.cmd sdf          :: Series S + DLSS Quality, geração de quadros 2x
Jogar.cmd sdb          :: Series S + DLSS Balanced
Jogar.cmd x            :: 1080p para 1440p, perfil Series X
Jogar.cmd s            :: sem DLSS (AMD/Intel ou NVIDIA sem DLSS)
```

Na primeira execução, o perfil DLSS pode baixar os componentes da NVIDIA. Em
placas AMD ou Intel use `Jogar.cmd s`. O cache de shaders fica em `cache\` e os
logs de execução em `%LOCALAPPDATA%\magnosmax\logs`.

Antes de jogar pela primeira vez, opcionalmente execute
`teste\Preparar-Shaders.cmd` com o jogo fechado. Essa etapa pode demorar e é
retomável.

## Diagnóstico

O menu de ajustes abre com **F1** e o painel de estatísticas com **F3**. Para
investigar uma falha, envie o log correspondente de
`%LOCALAPPDATA%\magnosmax\logs` sem incluir arquivos do jogo.

## Limpeza

Os diretórios `target\`, `cache\` e os logs são arquivos gerados. Eles podem ser
apagados a qualquer momento; serão recriados no próximo build ou execução.
Nunca adicione dumps, `.rpf`, `.xvd`, executáveis do jogo ou DLLs proprietárias ao
Git.

## Licença

O código é GPL-3.0-or-later. Consulte `MagnosMax-src\LICENSE` e os avisos de
terceiros no código-fonte.

## Publicar uma cópia própria no GitHub

Crie um repositório vazio e, na pasta do projeto, execute:

```powershell
git init
git add README.md .gitignore Compilar-MagnosMax.cmd MagnosMax-src teste
git commit -m "Publica o MagnosMax"
git branch -M main
git remote add origin https://github.com/SEU-USUARIO/SEU-REPOSITORIO.git
git push -u origin main
```

O `.gitignore` impede o envio do executável, DLLs, caches, logs e arquivos do
jogo. Revise `git status` antes do primeiro `push`.


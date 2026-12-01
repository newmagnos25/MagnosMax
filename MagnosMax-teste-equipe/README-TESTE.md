# MagnosMax — pacote para testes da equipe

Este pacote contém somente o launcher e os arquivos auxiliares. **Os arquivos do jogo não estão incluídos.** Cada integrante precisa ter uma cópia legítima do jogo em sua própria máquina.

## Como instalar

1. Extraia a pasta `MagnosMax-teste-equipe` em um local simples, por exemplo `C:\MagnosMax`.
2. Abra `teste\pasta-do-jogo.txt` e substitua a linha pelo caminho da pasta que contém `game_scarlett_master.exe`.
3. Execute `teste\Jogar-Melhor.cmd`.

Não mova nem renomeie somente o `magnosmax.exe`; mantenha os arquivos dentro da pasta `teste`.

## Perfis

- `Jogar-Melhor.cmd`: perfil recomendado para o teste.
- `Jogar.cmd sd`: DLSS Quality sem geração de quadros.
- `Jogar.cmd sdf`: DLSS Quality com geração de quadros.
- `Jogar.cmd sdb`: DLSS Balanced.
- `Jogar.cmd x`: perfil Series X, 1080p para 1440p.
- `Jogar.cmd s`: sem DLSS, para AMD/Intel ou NVIDIA sem DLSS.

Antes do primeiro teste, pode executar `teste\Preparar-Shaders.cmd` com o jogo fechado. Essa etapa pode demorar e é retomável.

## Relatar resultados

Para cada teste, envie à equipe:

- GPU e versão do driver;
- perfil usado;
- resolução e quantidade de memória da GPU;
- se o jogo abriu e por quanto tempo foi testado;
- FPS percebido ou mostrado pelo painel F3;
- problemas visuais, travamentos ou mensagens de erro.

Os logs ficam em `%LOCALAPPDATA%\magnosmax\logs`. Envie apenas os logs, nunca os arquivos do jogo.

## Observações

O cache de shaders é criado automaticamente na pasta `cache` ao lado de `teste`. Ele pode ser apagado para repetir um teste limpo. O pacote é experimental; resultados podem variar entre GPUs e drivers.

# MagnosMax — pacote para testes da equipe

Este pacote contém o launcher e os arquivos auxiliares. **Os arquivos do jogo não estão incluídos.** Cada integrante precisa ter uma cópia legítima do jogo em sua própria máquina.

## Início rápido

1. Extraia a pasta `MagnosMax-teste-equipe` em um local simples, por exemplo `C:\MagnosMax`.
2. Execute **`Iniciar-MagnosMax.cmd`** na raiz da pasta.
3. Na primeira execução, informe a pasta que contém `game_scarlett_master.exe`.
4. O caminho será salvo automaticamente e o perfil recomendado será iniciado.

Nas próximas execuções, basta abrir `Iniciar-MagnosMax.cmd`. Para trocar a instalação do jogo, edite `teste\pasta-do-jogo.txt` ou apague o arquivo e execute o iniciador novamente.

## Perfis

- `Iniciar-MagnosMax.cmd`: configuração automática + perfil recomendado.
- `teste\Jogar-Melhor.cmd`: perfil recomendado para o teste.
- `teste\Jogar.cmd sd`: DLSS Quality sem geração de quadros.
- `teste\Jogar.cmd sdf`: DLSS Quality com geração de quadros.
- `teste\Jogar.cmd sdb`: DLSS Balanced.
- `teste\Jogar.cmd x`: perfil Series X, 1080p para 1440p.
- `teste\Jogar.cmd s`: sem DLSS, para AMD/Intel ou NVIDIA sem DLSS.

Antes do primeiro teste, opcionalmente execute `teste\Preparar-Shaders.cmd` com o jogo fechado. Essa etapa pode demorar e é retomável.

Para os testes padronizados de FPS, consulte [RELATORIO-FPS.md](RELATORIO-FPS.md) e execute 	este\Teste-A.cmd e 	este\Teste-B.cmd.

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


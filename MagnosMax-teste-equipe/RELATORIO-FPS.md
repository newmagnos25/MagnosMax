# Testes de FPS e diagnóstico

Use sempre o mesmo local do jogo, a mesma resolução e a mesma direção da câmera para comparar resultados.

## Teste A — referência sem trava de 30 FPS

1. Feche o jogo.
2. Execute `teste\Teste-A.cmd`.
3. Vá para o local combinado pela equipe.
4. Fique parado por 1 minuto olhando para a mesma direção.
5. Observe o painel com **F3** e anote FPS, estabilidade e problemas visuais.
6. Feche o jogo e copie os logs de `%LOCALAPPDATA%\magnosmax\logs`.

## Teste B — Resizable BAR

Repita exatamente o mesmo procedimento usando `teste\Teste-B.cmd`. Compare com o Teste A, principalmente FPS mínimo, travamentos e alterações na iluminação.

## Perfil para placas com 8 GB

Use `teste\Jogar-Melhor-8GB.cmd` quando a placa tiver pouca VRAM. Esse perfil reduz o uso de memória para evitar falta de espaço durante o teste.

## Relatório para a equipe

Envie:

- modelo da GPU e quantidade de VRAM;
- versão do driver;
- resolução usada;
- nome do teste (`Teste-A`, `Teste-B` ou `Jogar-Melhor-8GB`);
- FPS observado no F3 e sensação de estabilidade;
- se houve travamento, tela preta, piscadas ou artefatos;
- os arquivos de log de `%LOCALAPPDATA%\magnosmax\logs`.

Não envie arquivos do jogo, dumps ou caches de shaders. O cache `cache-diagnostic` é gerado localmente e não deve ser compartilhado como parte do pacote.

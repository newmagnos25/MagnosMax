# Caminhada automática offline

Este recurso mantém o personagem se movimentando durante uma live offline. Ele envia apenas teclas normais e não injeta código no jogo, lê memória ou controla o mouse.

## Como usar

1. Instale o AutoHotkey v2 no Windows.
2. Abra o GTA offline e deixe a janela do jogo em primeiro plano.
3. Execute `Iniciar-Autowalk.cmd`.
4. Pressione `F8` para iniciar ou pausar a caminhada.
5. Pressione `F9` para parar imediatamente.
6. Pressione `F7` para testar manualmente a tecla `R` no jogo.
7. Pressione `F11` para recarregar o assistente depois de uma atualizacao, sem fechar ou reiniciar o jogo. Se ele estava rodando, a caminhada sera retomada automaticamente; caso contrario, pressione `F8`.
8. Pressione `F10` para fechar o assistente.

O assistente repete infinitamente um circuito previsível para evitar que o personagem fique sempre no mesmo ponto: frente (`W`), frente-direita, frente-esquerda, ré (`S`), ré-esquerda, ré-direita e uma parada curta. Ele também faz toques curtos em `I`, `J`, `K` ou `L` para mexer a câmera e pressiona `Espaço` ocasionalmente para ajudar a sair de pequenas irregularidades do terreno. Depois de iniciado, o circuito continua mesmo quando a janela do jogo perde o foco.

As teclas são enviadas para a janela do jogo identificada no momento em que você aperta `F8`; trocar de janela não redireciona o bot para outro programa. Se o jogo for fechado, inicie o assistente novamente para capturar a nova janela.

O loop não termina sozinho. Use `F9` para parar a movimentação e `F10` para fechar o assistente.

## Mapeamento

- `W`: frente.
- `S`: ré.
- `A`/`D`: diagonais e correções laterais.
- `I`/`J`/`K`/`L`: movimentos curtos da câmera.
- `Espaço`: salto ocasional.
- `Enter`: toque ocasional conforme o mapeamento do jogo.
- `R`: acao contextual mostrada na tela (por exemplo, "Usar desentupidor"); tambem pode ser testada com `F7`.
- `F8`: iniciar ou pausar.
- `F9`: parar e liberar todas as teclas.
- `F11`: recarregar o script sem reiniciar o jogo; retoma automaticamente se o bot estava ativo.
- `F10`: fechar o assistente.

Na imagem enviada, o simbolo exibido e `R`: use a tecla `R` do teclado. Nao ha um botao de mouse indicado nesse aviso. O script tenta essa tecla em intervalos longos e tambem permite o teste manual com `F7`.

O arquivo não faz navegação por GPS nem descobre pontos do mapa. Para isso seria necessário um mapa ou uma rota definida pelo jogador. Use somente em modo offline e respeite as regras do servidor quando estiver conectado.

# Arenis 0.6.13 — despejo e seleção de níveis

Código Android 20. O objetivo foi corrigir a trajetória da areia no nível 22, dar movimento às cores que ficam no tubo e simplificar o menu. As regras, o progresso e a paleta permanecem iguais.

## O que mudou na jogada

Ao despejar do sexto tubo no quinto, o ajuste que mantinha o vidro dentro da tela deslocava a saída para a esquerda. A corrente terminava no fundo do recipiente certo, mas atravessava a parede. Na prévia anterior, as cores que ficavam no tubo também se inclinavam em faixas paralelas.

![Nível 22 com a prévia anterior à esquerda e a correção à direita](imagens/ajustes-0.6.13/nivel-22-comparacao.gif)

À esquerda, a prévia que reproduz o problema. À direita, a mesma jogada corrigida. Os dois recortes alinham as aberturas do destino.

O frasco gira em torno da boca, com a saída sobre o destino. Quando o espaço lateral é curto, ele diminui ligeiramente durante a inclinação e recupera o tamanho ao voltar. Há uma faixa livre acima da primeira fileira para preservar o título, o contador e o mascote.

Cada camada tem uma curva própria. A superfície desliza mais que o fundo, e o desenho conserva a área de cada cor no espaço interno do tubo. No destino, os grãos atingem o topo de um pequeno monte que se nivela ao terminar a porção. É uma representação visual em 2D. As cores continuam na mesma ordem antes e depois de desfazer.

- [Nível 10](imagens/ajustes-0.6.13/nivel-10.gif) — o coral sai na primeira fileira e ficam duas cores.
- [Nível 18](imagens/ajustes-0.6.13/nivel-18.gif) — duas porções lilás passam juntas.
- Nível 22 em [tema claro](imagens/ajustes-0.6.13/nivel-22.gif), [tema escuro](imagens/ajustes-0.6.13/nivel-22-escuro.gif) e [vídeo MP4](imagens/ajustes-0.6.13/nivel-22.mp4) — sai o amarelo, ficam três cores e o desfazer devolve o amarelo.

## Seleção de níveis

“Sua jornada” ocupa o cabeçalho com os controles e o mascote. Os cartões e os botões de navegação voltaram a ter cantos arredondados. As setas são espelhadas e as estrelas ficam mais afastadas da borda inferior. A grade mantém os quinze níveis por trecho, a transparência e o toque direto para jogar.

[Claro](imagens/ajustes-0.6.13/grid-light.png) · [Escuro](imagens/ajustes-0.6.13/grid-dark.png) · [Tela baixa com recuos](imagens/ajustes-0.6.13/short-safe-insets.png) · [Trecho futuro](imagens/ajustes-0.6.13/future-dark.png)

## Verificação

- O Godot 4.7.2 concluiu as 25 suítes com 9.556 verificações e zero falhas. Os seis cenários da linha de comando passaram.
- Os testes cobrem, entre outros pontos, o nível 22, a transferência vertical e sua inversão, a conservação da área das camadas e o assentamento no destino.
- Uma verificação geométrica adicional mediu todos os pares de posições de um tabuleiro de cada tamanho da campanha em janelas de 540 × 800, 540 × 960 e 540 × 1200. Nas 1.278 combinações, o maior desvio lateral da saída foi de 4,50 unidades para um raio interno de 23. O menor espaço vertical até a abertura foi de 17,06 unidades. Esse ensaio inclui posições mesmo quando a regra de cor impediria a jogada.
- As prévias foram capturadas no Godot para computador com perfis temporários. O desempenho em aparelho Android físico segue sem validação nesta revisão. As capturas locais da ficha da loja foram atualizadas nos três idiomas.

## Pacote Android

O AAB local `build/android/arenis-0.6.13-release.aab` usa anúncios de teste. Assinatura, estrutura, manifesto, alinhamento de 16 KB e correspondência das seis bibliotecas com o arquivo de símbolos da versão 0.6.12 foram verificados. Consulte a [inspeção do pacote](aab-0.6.13.json) para o SHA-256 e os detalhes técnicos. O pacote e os arquivos de assinatura ficam fora do repositório público. Nenhum envio ao Google Play foi realizado.

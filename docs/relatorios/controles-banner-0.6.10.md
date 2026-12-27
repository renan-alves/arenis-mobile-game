# Banner, ícones e barra de status — 0.6.10

Executado em 10/12/2026. Pacote `com.frontmakers.arenis`, versão 0.6.10, código 17. Atualização instalada no Samsung SM-S918B.

## Resultado

O banner inferior tem espaço reservado desde a montagem inicial da interface. Sua chegada não desloca os cartões nem os tubos. A reserva continua existindo durante o carregamento e se o anúncio ficar indisponível.

Os ícones de configuração, tema, ajuda, desfazer, menu e navegação usam desenho de 48 unidades em controles de 64 × 64 unidades, próximos ao tamanho visível do mascote. Ações com texto têm ícones de 40 unidades e margens simétricas para manter o texto centralizado. Cadeados passam de 16 para 24 unidades; estrelas ganham fonte de 18 unidades. Os SVGs são importados com resolução de 48 × 48 para evitar ampliar a antiga textura de 24 × 24. Os controles de alternância já tinham representação de 56 unidades e continuam legíveis.

A barra de status usa ícones escuros no tema claro do jogo e claros no escuro. A barra de navegação também acompanha esse contraste. A preferência manual do jogo é encaminhada à janela Android e reaplicada após retorno ao app ou recuperação do foco.

## Implementação

- O plugin calcula antecipadamente a altura do mesmo `AdSize` adaptativo que será usado no `AdView`. Ela é somada ao recuo inferior do sistema e exposta de forma síncrona antes de montar a grade.
- O cálculo não depende da visibilidade do anúncio nem de sucesso da rede. O evento de carregamento deixa de alterar a reserva.
- A interface ignora medidas repetidas ou nulas transitórias, evitando relayout desnecessário. Mudanças reais de dimensões/recuos continuam atualizando a reserva.
- Variações de tema `IconButton` e `ActionButton` compartilham paleta e estados dos botões do Arenis. Espaçamento do cabeçalho e posição do tema foram ajustados preservando o alinhamento vertical com o mascote.
- Android API 30+ usa `WindowInsetsController`; versões anteriores usam as flags compatíveis de contraste, preservando os demais flags da janela.

O SDK fornece uma altura adaptativa a partir da largura disponível. A janela Android permite escolher a aparência dos ícones das barras para contrastar com o conteúdo. [AdSize](https://developers.google.com/admob/android/reference/com/google/android/gms/ads/AdSize), [barras do sistema em edge-to-edge](https://developer.android.com/develop/ui/views/layout/edge-to-edge).

## Verificação

- **8213 verificações em 24 suítes**, zero falhas, mais seis cenários de CLI.
- 40 casos novos cobrem estabilidade da grade e dos tubos com medidas repetidas/indisponíveis, conversão de pixels, ícones maiores, alinhamento do tema, cadeados, separação entre ícone e texto e encaminhamento do tema à camada nativa.
- Auditoria existente cobre os menus, resultados, ajuda e configurações em dois tamanhos de viewport, dois temas e três idiomas.
- Dez capturas renderizadas de perfis fictícios conferidas, incluindo grade, tabuleiro, menu e configurações. Exemplos: [grade clara](imagens/controles-0.6.10/new-profile-light.png), [tabuleiro](imagens/controles-0.6.10/game-light.png) e [menu escuro](imagens/controles-0.6.10/menu-dark.png).
- APK: assinatura válida, versão/código corretos, 150 níveis, três idiomas e ARM64. `git diff --check` sem erros.

## Aparelho

Na gravação de 720 × 1544, a região de referência da última fileira ficou em **y=1140** tanto antes do banner (2,110 s) como depois (2,625 s), com correspondência visual superior a 99%. Deslocamento medido: **zero pixels**. O anúncio de teste apareceu no espaço inferior reservado.

Capturas confirmaram os ícones claros sobre o fundo escuro, escuros sobre o fundo claro, o contraste correto depois de sair e retornar ao app e a restauração do tema escuro original. Capturas e vídeo do aparelho permanecem somente em `tmp/`, ignorado pelo Git, pois podem conter dados do dispositivo.

Preferências e estado de serviços tiveram hashes idênticos antes/depois. O conteúdo do progresso também permaneceu idêntico, exceto pelo contador normal de gravação da tentativa (sequência 4 → 6), verificado reconstruindo o hash anterior com esse único campo. A geração continua 2; não há novo reset, mudança de regras ou migração de campanha.

A conferência física desta revisão cobriu o SM-S918B. O caminho de contraste das APIs 24–29 foi compilado, mas não foi conferido em um segundo aparelho nesta entrega. A gravação física mostra carregamento de anúncio bem-sucedido; a reserva em falhas usa o mesmo cálculo independente de visibilidade, com regressão no Godot.

## Artefato

`build/android/arenis-0.6.10-debug.apk` — desenvolvimento, anúncios de teste, sem publicação na loja.

SHA-256:

```text
4db3ec48a87da3b1d4ded09b6c029cffb6fcb430990f2bd06fe36c91e425dc33
```

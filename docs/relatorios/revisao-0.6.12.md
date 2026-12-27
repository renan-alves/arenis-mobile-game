# Arenis 0.6.12 — identidade, areia e preparação da versão

Código Android 19. A entrega reúne a evolução visual autorizada e os ajustes de transferência, areia misteriosa, publicidade e diagnósticos do Play Console. O repositório oficial é `arenis-mobile-game`.

## Resultado visual

A [auditoria anterior à implementação](auditoria-visual-0.6.12.md) identificou bordas duplicadas nos controles e gradiente no cenário. O componente `Outline` passa a compartilhar traço médio, canto geométrico e abertura deliberada entre botões, seletores, toggles e cartões. Foco, áreas de toque, alinhamento central e indicação de bloqueio foram mantidos. A ajuda e a nova tentativa recebem vinhetas vetoriais; a demonstração interativa e o mascote continuam ativos.

As declarações das duas paletas, dez famílias de areia e cores de símbolos foram comparadas com a cópia anterior e permanecem idênticas. As cores existentes das dunas também foram preservadas. O céu usa planos chapados; as curvas têm contornos leves com uma abertura intencional. Os frascos perderam a sombra e o excesso de reflexos. A referência orienta linguagem e composição, com formas originais.

[Prévia clara da jornada](imagens/identidade-0.6.12/journey-light.png) · [Jornada escura](imagens/identidade-0.6.12/grid-dark.png) · [Areia misteriosa](imagens/identidade-0.6.12/mystery-light.png) · [Configurações](imagens/identidade-0.6.12/settings-dark.png) · [Nova tentativa](imagens/identidade-0.6.12/retry-dark.png).

## Transferência e revelação

A boca é a origem dos grãos, e a superfície preenchida do destino é o ponto de chegada. A mesma curva controla o esvaziamento e o preenchimento, com defasagem do voo. A areia móvel muda de forma sob a gravidade quando o tubo inclina; não fica como um bloco rígido preso ao frasco. A corrente termina antes do retorno do tubo, com tempo para o último grão chegar e assentar. Desfazer usa a mesma animação e continua contando como jogada.

A revelação lógica agora registra apenas a porção exposta. Porções da mesma cor ainda cobertas permanecem misteriosas. A transferência revela cada porção que passa pela boca. Descobertas sobrevivem ao desfazer e são reconstruídas pelo diário da tentativa. O padrão neutro com interrogação distingue mistério de cor comum, com transição de 280 ms ao revelar.

[Animação clara](imagens/areia-0.6.12/light-pour.gif) · [Animação escura](imagens/areia-0.6.12/dark-pour.gif). Essas animações usam um tabuleiro de teste com dez tubos para inspecionar o movimento; não representam o Nível 1 da campanha. As capturas da ficha da loja usam os níveis reais 8, 26 e 61.

## Publicidade

Banner permanente. Os primeiros dez níveis continuam isentos de intersticiais, inclusive rejogadas. Depois deles, uma oportunidade exige quatro conclusões elegíveis e pelo menos 180 segundos desde a última exibição. O anúncio só é solicitado ao sair de um resultado concluído. Reinícios e derrotas não acumulam tentativas para publicidade. Falhas ou ausência de anúncio não consomem a oportunidade, e a contagem satura em uma oportunidade. A migração da política anterior conserva tempo, contagem elegível e escolha de sincronização.

## Validação e limites

25 suítes, 8.392 verificações e seis cenários CLI, sem falhas. A auditoria de telas cobre 540 × 960 e 540 × 800, claro/escuro e os três idiomas. Foram conferidos contraste dos toggles, preservação de estilos derivados, revelação individual, persistência, desfazer, volume da areia sob inclinação, chegada dos grãos, política de anúncios e as soluções/mínimos das 150 fases.

Assinatura JAR e estrutura do AAB passaram por jarsigner e bundletool. O manifesto confirma versão 19, pacote oficial, depuração desativada e anúncios de teste. O bundle contém 150 fases e três idiomas; não inclui diretórios de desenvolvimento, credenciais nem diagnósticos locais. Bibliotecas de 64 bits e configuração do bundle mantêm alinhamento de 16 KB. [Inspeção do pacote](aab-0.6.12.json).

Nenhum aparelho estava conectado no ADB ao concluir a revisão. As imagens foram produzidas pelo renderizador do jogo. A instalação e a atualização pela Play ainda precisam ser conferidas com a assinatura da loja. Não houve alteração de catálogo, mínimos, geração de progresso ou snapshot remoto, nem novo reset de jogadores.

## Arquivos de entrega e avisos da Play

- `build/android/arenis-0.6.12-release.aab`: 82.752.215 bytes, anúncios de teste, assinado com a chave de upload existente.
- SHA-256 do AAB: `f5f6250a8e32bcc162ec4f8c7426e33ad4ed5aac266cd401ebcf0fa419652da7`.
- `build/android/arenis-0.6.12-native-symbols.zip`: 645.187.089 bytes, seis bibliotecas com GNU build IDs idênticos aos do AAB.
- SHA-256 do ZIP: `a1002c155cd44d6325547122979e7f4717ca077668072c1c4a30f9de096d60f8`.
- `docs/google-play/`: capturas atualizadas nos três idiomas e textos da ficha preservados. A prévia local está em `preview.html`.

O ZIP corresponde também às bibliotecas do código 18. Pode ser anexado ao artefato correspondente no Play Console. A correspondência precisa ser conferida novamente quando houver troca de template/engine; `tools/prepare_native_symbols.py` faz essa verificação antes de preparar outro arquivo. O limite documentado para o ZIP é 800 MB. [Documentação Google Play](https://support.google.com/googleplay/android-developer/answer/9848633?hl=pt-BR).

O aviso de mapeamento R8 não exige arquivo neste build sem ofuscação. O ZIP nativo foi preparado localmente; seu envio no Console permanece pendente. [Instruções de upload](../android.md#símbolos-nativos-e-aviso-de-desofuscação). Nenhuma nova versão foi publicada na loja nesta execução.

Builds, keystore, senha DPAPI, configuração local dos serviços e diagnósticos permanecem fora do Git. O commit reúne também as revisões anteriores da grade, abertura, banner e ficha que ainda estavam apenas no clone local. A alteração de publicidade na página pública acompanha a política atual do jogo; o push aciona o workflow existente do GitHub Pages.

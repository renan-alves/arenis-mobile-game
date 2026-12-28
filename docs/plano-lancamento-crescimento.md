# Plano de lançamento e crescimento do Arenis

Este plano substitui a lista de sugestões anterior. O lançamento foi autorizado com a exclusão dos testes A/B. O nome comercial permanece Arenis: Sand Sort Challenge, e os idiomas de lançamento são pt-BR, en-US e es-419.

## Proposta e descoberta

Arenis apresenta organização de areia por cores em uma jornada de 150 níveis, com visual minimalista, acessibilidade por símbolos e obstáculos introduzidos gradualmente. A experiência e a comunicação priorizam a mecânica real.

A pesquisa das fichas públicas de [Sand Sorting Challenge](https://play.google.com/store/apps/details?id=puzzle.sand.sort.challenge), [Sand Sort Puzzle](https://play.google.com/store/apps/details?id=com.smilecode.magicsand) e [Sand Sort Puzzle Game](https://play.google.com/store/apps/details?id=com.the_lazy_bear_club.sand_sort_puzzle_game) encontrou recorrência de termos de ordenação de areia, cores e lógica. Algumas avaliações consultadas apontam excesso de publicidade. São observações de uma amostra pública, sem pesquisa estatística ou comprovação de volume de palavras-chave.

| Mercado | Termos a acompanhar |
|---|---|
| Brasil | jogo de areia, separar cores, quebra-cabeça de cores, jogo de lógica |
| Inglês | sand sort, sand sort puzzle, color sort puzzle, sorting game |
| Espanhol latino-americano | ordenar arena, ordenar colores, puzzle de colores, juego de lógica |

Esses termos orientam a redação natural das descrições. O Console será a fonte dos termos que geram visitas. Não há garantia de posição nas pesquisas nem estimativa confirmada de demanda. Não serão compradas instalações ou avaliações.

## Execução de lançamento

| Frente | Entrega |
|---|---|
| Texto da ficha | Nome consistente e descrições curtas/completas nos três idiomas, com regras e recursos verificáveis. |
| Recursos visuais | Oito capturas por idioma, com transferência, mistério, trancas, jornada, limite de movimentos, símbolos, tema escuro e conclusão. |
| Identidade | Evolução dos vetores existentes do ícone e do recurso gráfico, preservando os elementos e as cores da marca. |
| Vídeo | 25 segundos de jogabilidade e telas reais. Arquivo disponível em docs/google-play/trailer.mp4 e no site. |
| Classificação | Jogo / Quebra-cabeça. Tags Quebra-cabeça e Quebra-cabeça de lógica. |
| Versão Android | 1.0.0, código 22, pacote com.frontmakers.arenis, anúncios de produção e SDK oficial de avaliações. |
| Avaliações | Pedido após dez níveis distintos, duas sessões e dois dias. Intervalo de 90 dias. Sem filtragem por satisfação, sem incentivo e sem intersticial na mesma transição. A exibição efetiva depende do Google Play. |
| Privacidade | Divulgação do controle local de frequência de avaliações e do formulário opcional do Google. Arquivos de configuração e assinatura fora do repositório. |
| SEO do site | Título, descrição, canonical, Open Graph, sitemap, robots.txt, link oficial, capturas e vídeo. |
| Distribuição | Usar a disponibilidade mundial já preparada no Console. Conferir o resumo de produção antes do envio. |
| Qualidade | Suíte completa, build Android, assinatura e estrutura do bundle, ABI/16 KB, biblioteca de avaliações e IDs reais de anúncios. Teste em aparelho físico depende de dispositivo conectado. |
| Observabilidade inicial | Play Console para aquisição, avaliações e retenção. Android vitals para estabilidade e ANRs. AdMob para impressão e receita. |
| Publicação | Submeter o pacote, os idiomas, os recursos e os países. A liberação pública depende da revisão do Google. |

As capturas devem respeitar a [orientação de recursos de prévia do Google Play](https://support.google.com/googleplay/android-developer/answer/9866151?hl=pt-BR). A solicitação de avaliação segue a [API oficial](https://developer.android.com/guide/playcore/in-app-review).

## Acompanhamento após aprovação

| Quando | Verificação | Decisão baseada no resultado |
|---|---|---|
| Primeiras 24 horas de disponibilidade | Instalação da loja, abertura, sincronização opcional, publicidade e idiomas. | Corrigir falhas que impeçam jogar ou continuar a campanha. |
| Primeiros 7 dias | Android vitals, avaliações, falhas por modelo e aquisição por país. | Priorizar correções pela gravidade e frequência. |
| Dia 14 | Comparar visitantes, instalações, conversão e termos de pesquisa. Separar usuários de teste dos dados de lançamento quando o Console permitir. | Ajustar descrições e ordenar recursos conforme a intenção observada. |
| Dia 30 | Retenção D1/D7, receita e sinais de abandono. D30 exige coorte que já tenha completado 30 dias. | Revisar ritmo das fases e anúncios com dados suficientes. |
| Mensalmente | Reavaliar palavras-chave, avaliações, versões Android e SDKs. | Planejar atualização de conteúdo e manutenção. |

Sem testes A/B. As revisões serão sequenciais e terão data registrada, evitando atribuir variações de tráfego a uma mudança sem evidência suficiente.

Não foi criado acompanhamento automático contínuo. Os relatórios serão gerados nas revisões do projeto com os dados então disponíveis. O Console pode demorar a consolidar indicadores.

## Evolução orientada por demanda

Firebase Analytics e Crashlytics não foram adicionados neste lançamento. A observabilidade inicial usa as ferramentas já integradas à distribuição. Uma integração Firebase exigirá projeto e eventos definidos, avaliação do consentimento e atualização da declaração de dados. Não se deve publicar uma integração sem configuração ou eventos que sugiram métricas que não são coletadas.

Desafio diário, conquistas, temas adicionais, remoção de anúncios por compra, expansão de idiomas e páginas personalizadas de loja continuam como evolução de produto. Essas propostas têm escopo e impacto próprios. Serão priorizadas com os dados de uso e uma definição concreta da experiência, preservando as regras já aprovadas.

## Divulgação preparada

O vídeo e as capturas podem ser usados em conteúdo orgânico. Sugestões de publicações, sem prometer funções adicionais:

- Qual tubo você escolheria primeiro? Acompanhe uma jogada de Arenis e tente encontrar a próxima.
- Uma cor escondida pode mudar seu plano. Descubra os desafios da jornada de Arenis.
- Cada movimento conta. Refaça uma fase e tente conquistar três estrelas.
- Cores, dunas e lógica. Conheça Arenis: Sand Sort Challenge para Android.

A distribuição em redes sociais exige contas e destinos definidos. Não foram contratadas campanhas, assinaturas de ferramentas ou serviços pagos. O vídeo para a ficha do Play exige uma URL do YouTube. O arquivo local e a hospedagem no site não substituem esse requisito.

## Critérios de sucesso

O primeiro objetivo é permitir descobrir, instalar e jogar sem falhas impeditivas, com uma ficha que represente o produto. Depois será estabelecida uma linha de base por mercado para conversão, retenção e receita. Não foram fixados alvos numéricos sem dados do Arenis. Downloads, avaliações e disponibilidade pública precisam ser verificados no Console e na loja após aprovação.

## Revisão da ficha após o lançamento

O usuário escolheu o título localizado pt-BR Arenis: Desafio das Cores e recusou publicação do vídeo no YouTube. A ficha ficará sem vídeo de prévia. Textos e recursos revisados estão preparados no repositório; a aplicação no Console continua pendente. Consulte docs/relatorios/ficha-loja-recursos.md para a situação efetiva, que substitui o estado anterior desta frente. O nome interno do app permanece Arenis: Sand Sort Challenge.

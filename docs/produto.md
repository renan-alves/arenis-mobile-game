# Produto — jornada 0.6.10

Arenis: Sand Sort Challenge é um jogo Android para público geral. A reestruturação de 22/11/2026 substitui as três dificuldades por uma campanha de 150 níveis sequenciais, todos predefinidos e com mínimo comprovado. Novas fases são distribuídas em atualizações do app. Nomes exibidos são Nível 1, Nível 2 etc., traduzidos nos três idiomas.

## Progressão

Concluir a revisão atual de um nível libera o seguinte, qualquer que seja a quantidade de estrelas. Fases concluídas permanecem rejogáveis. A jornada aumenta cores, misturas, capacidade e tubos, com fases de respiro. Começa sem limites; introduz jogadas no nível 16, areia escondida no 26, tempo no 48 e trancas combinadas no 61. Limites de jogadas e tempo não aparecem juntos. Não há vidas, dicas ou vantagens compradas/obtidas em anúncios.

A tela inicial mostra uma grade de três colunas e cinco linhas, com 15 níveis por trecho e sem rolagem. Os trechos são apenas páginas da campanha única. A grade abre no trecho da tentativa em andamento ou do primeiro nível sem conclusão. Um toque em um nível disponível já abre a fase, inclusive para rejogar. Não há botão ou resumo de fase abaixo da grade. Os fundos dos cartões têm 80% de opacidade, ou 90% no destaque, com números, estrelas, cadeados e bordas opacos. As dunas têm camadas mais definidas na jornada, com paletas próprias para os dois temas. As estrelas ficam dentro dos cartões e os cadeados indicam níveis futuros, mantendo os números centralizados. As setas permitem consultar todos os trechos, sem liberar fases. Ao abrir outra fase, a confirmação existente protege uma partida com jogadas já feitas. Reiniciar exige confirmação e fica no menu da fase. A ajuda oferece prática e mantém as ações visíveis enquanto o texto rola. Outros menus só rolam se o conteúdo não couber.

A abertura Android mostra o mascote centralizado sobre as mesmas dunas da seleção. O mascote desaparece por completo antes de a grade e os controles começarem a aparecer. O cenário permanece visível durante toda a transição; voltar ao menu não repete a abertura.

Dentro da fase: controles por ícone no topo, nível e tipo de desafio, mascote, jogadas usadas/restantes e cronômetro quando aplicável. Tubos finos com reflexos de vidro e fundo de deserto discreto mantêm legibilidade. Sem nome do app durante o tabuleiro. O mascote acompanha seleções/despejos, pisca e descansa quando ocioso.

## Preferências e salvamento

Os ícones interativos têm área de 64 × 64 unidades e desenho de 48 unidades; ações com texto mantêm o rótulo centralizado. Os ícones das barras do Android ficam escuros no tema claro e claros no escuro.

Tema segue o Android inicialmente, com controle sempre visível para alternar claro/escuro. Idioma segue o sistema ou é escolhido entre pt-BR, inglês e es-419. Símbolos de cores são opcionais, desligados inicialmente. Há efeitos sonoros com volume, sem música.

Uma tentativa local persiste com histórico de ações, descobertas, trancas e tempo. Escrita atômica mantém backup. Resultados concluídos têm estrelas e melhor número de jogadas sem regressão ao rejogar. Sincronização opcional via Play Games transfere apenas conclusões, estrelas e recordes; preferências e tentativas não são enviadas.

Por decisão explícita do responsável, a beta anterior não migra progresso para essa jornada. Novo arquivo e snapshot isolam os resultados anteriores. Preferências continuam válidas, mas o treino das regras 3 é apresentado novamente.

## Reset único da beta — 0.6.8

Por solicitação do responsável, resultados, estrelas, recordes e tentativas anteriores são descartados uma única vez ao entrar na nova geração de salvamento. O marcador é gravado mesmo antes de jogar. Reabrir o app, sincronizar ou atualizar para versões posteriores da mesma geração mantém todo o progresso novo. Tema, idioma, áudio, tutoriais já vistos e escolha de sincronização são preservados.

O reset vale para os jogadores que instalarem a atualização. Backups antigos do Play Games ficam isolados do novo salvamento e não são importados; não há uma exclusão administrativa remota de todas as contas.

## Monetização e publicação

Banner adaptativo inferior em todas as telas, com altura e recuo do sistema reservados antes do carregamento, inclusive sem rede. A chegada do anúncio não desloca a interface. Níveis 1 a 10 nunca exibem intersticial, inclusive ao rejogar, e não entram na contagem. A partir do Nível 11, intersticial somente na saída do resultado após quatro conclusões elegíveis e pelo menos três minutos desde a última exibição. As duas condições precisam ser atendidas. Há uma carência inicial de três minutos ao ativar essa política; contador e referência de tempo são persistidos. Tentativas fracassadas, abertura do app, tutoriais e reinícios não exibem intersticiais. Sem recompensas por publicidade. Testes usam os IDs de exemplo do Google. Falhas de anúncios ou nuvem não impedem jogar offline.

App ainda não lançado. Pacote `com.frontmakers.arenis`, APK de teste 0.6.10 (código 17). Release, revisão de políticas da loja e homologação final continuam etapas de publicação.

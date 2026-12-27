# Toque direto nos níveis — 0.6.4

Revisão de 09/12/2026. Antes, o toque em um cartão apenas selecionava o nível e exigia um segundo toque no botão inferior. Agora, um toque em qualquer nível disponível já inicia, retoma ou rejoga aquela fase. O botão inferior é um atalho estável para a tentativa em andamento ou o próximo nível, mesmo ao consultar trechos anteriores ou futuros.

Níveis bloqueados permanecem indisponíveis. A confirmação existente continua protegendo a partida quando outra fase substituiria uma tentativa com jogadas já realizadas. Estrelas, recordes, progressão, anúncios e salvamento mantêm as regras anteriores. O sol removido na 0.6.3 continua ausente.

## Verificação

A suíte específica da grade passou com 617 verificações, incluindo toque direto em nível novo e concluído, atalho a partir de trecho futuro, retomada do tabuleiro salvo, bloqueios e confirmação antes de substituir uma tentativa. Também verifica os dois temas, três idiomas e dois tamanhos de tela com áreas seguras e reserva para o banner.

A checagem completa passou com **8.116 verificações em 21 suítes, zero falhas**, mais seis cenários CLI.

[Resultado estruturado](toque-direto-0.6.4.json).

## APK e teste no celular

APK inspecionado: assinatura válida, pacote `com.frontmakers.arenis`, versão 0.6.4/código 11, 150 níveis, três idiomas e ARM64. Arquivo `build/android/arenis-0.6.4-debug.apk` (253977968 bytes), com anúncios de teste.

SHA-256: `92214e5fb390b82ce04f44bd9d03eabd68ab4021f9bf9aa1839454174027822e`.

Instalado como atualização no Samsung SM-S918B, sem desinstalar ou limpar dados. Um único toque no cartão 6 iniciou a fase. O tutorial inicial ainda pendente nesse aparelho foi apresentado e fechado pelo botão Voltar do Android; a captura seguinte confirmou o Nível 6 com zero jogadas. O botão Jogar inferior não foi utilizado no teste. A tela inicial também foi inspecionada e o sol continua ausente. As capturas do celular ficam no diretório local ignorado `tmp/`.

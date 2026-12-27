# Grade sem botão inferior — 0.6.5

Revisão de 09/12/2026. Removido o botão inferior de jogar/continuar/rejogar da seleção de níveis e seu código de atalho. A grade ocupa o espaço liberado; o pequeno resumo da fase atual permanece. Os níveis disponíveis continuam abrindo com um toque nos cartões, com retomada e confirmação antes de substituir uma partida em andamento. Banner, estrelas e bloqueios preservados.

## Verificação

Importação Godot concluída. **3.901 verificações em três suítes, zero falhas**: grade (605), jornada (2.708) e auditoria de telas (588). As verificações existentes foram adaptadas à remoção do atalho. Incluem navegação, rejogada, retomada, confirmação de substituição, temas claro/escuro, três idiomas e encaixe em 540×960 e 540×800, com áreas seguras e reserva para anúncio.

Produzidas seis capturas renderizadas. Foram inspecionados visualmente os dois temas e a tela curta, confirmando o espaço ocupado pela grade e a ausência do botão.

- [Tema claro](imagens/grade-0.6.5/grid-light.png)
- [Tema escuro](imagens/grade-0.6.5/grid-dark.png)
- [Tela curta](imagens/grade-0.6.5/short-safe-insets.png)

[Resultado estruturado](grade-sem-botao-0.6.5.json).

## APK e celular

Versão 0.6.5/código 12 inspecionada e instalada como atualização no Samsung SM-S918B, sem desinstalar ou limpar os dados. Assinatura válida, 150 níveis, três idiomas e ARM64 conferidos. Captura do aparelho inspecionada: botão inferior ausente, grade ampliada e banner visível.

APK: `build/android/arenis-0.6.5-debug.apk` (254363256 bytes). SHA-256: `4b740e43ed2163f0d22b193e2b7ee4928d9059ff8c71c5c288b1ebbaeed3eb7c`.

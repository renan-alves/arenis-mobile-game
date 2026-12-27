# Grade sem resumo inferior — 0.6.6

Revisão de 09/12/2026. Removida a linha inferior que repetia o nível atual e seu status, como Em andamento. A grade ocupa todo o espaço disponível até a margem acima do anúncio. O destaque da fase atual, a abertura com um toque, as estrelas, os bloqueios e o banner foram preservados. Foi removido também o estado de apresentação que alimentava os textos.

## Verificação

Importação Godot concluída. **3.901 verificações em três suítes, zero falhas**: grade (605), jornada (2.708) e auditoria de telas (588). Verificados acesso direto, retomada, confirmação de substituição de tentativa, navegação, dois temas, três idiomas e encaixe em 540×960 e 540×800 com áreas seguras e banner. As verificações existentes foram adaptadas à retirada dos textos.

Seis capturas produzidas; temas claro/escuro e tela curta inspecionados visualmente.

- [Tema claro](imagens/grade-0.6.6/grid-light.png)
- [Tema escuro](imagens/grade-0.6.6/grid-dark.png)
- [Tela curta](imagens/grade-0.6.6/short-safe-insets.png)

[Resultado estruturado](grade-sem-resumo-0.6.6.json).

## APK e celular

APK de desenvolvimento com anúncios de teste: `build/android/arenis-0.6.6-debug.apk` (254498258 bytes). Assinatura válida, pacote `com.frontmakers.arenis`, versão 0.6.6/código 13, 150 níveis, três idiomas e ARM64 conferidos.

SHA-256: `17ba48e26e3622b9bbecd3bea15a300b7312ed675467de4d2c7ef4479b23a0c7`.

Instalado como atualização no Samsung SM-S918B, sem desinstalar ou limpar os dados. Pacote consultado e app aberto com sucesso. A captura do celular confirmou a ausência do botão e da linha de nível/status, com a grade ampliada acima do banner. A captura do aparelho permanece no diretório local ignorado `tmp/`.

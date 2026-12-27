# Cenário e cartões translúcidos — 0.6.7

Revisão de 09/12/2026. Fundos dos cartões de nível com 80% de opacidade, permitindo ver as dunas através da grade. A fase atual e os estados hover/pressionado usam 90%. Números, estrelas, cadeados e bordas permanecem opacos.

As dunas da jornada recebem cores de areia mais marcadas no claro e tons de azul/verde mais definidos no escuro. A intensidade das três camadas foi ampliada em aproximadamente 24–28%. O céu mantém a suavidade e a apresentação atenuada durante as fases foi preservada.

## Verificação

Importação Godot concluída. **1.230 verificações em três suítes, zero falhas**: grade (605), auditoria de telas (588) e paleta (37). Seis capturas renderizadas; temas claro/escuro e tela curta inspecionados visualmente para conferir a visibilidade das dunas e a leitura dos cartões. Navegação com um toque, espaço do banner, estrelas e bloqueios mantêm o comportamento anterior.

- [Tema claro](imagens/cenario-0.6.7/grid-light.png)
- [Tema escuro](imagens/cenario-0.6.7/grid-dark.png)
- [Tela curta](imagens/cenario-0.6.7/short-safe-insets.png)

[Resultado estruturado](cenario-translucido-0.6.7.json).

## APK e celular

APK compilado e inspecionado: assinatura válida, pacote `com.frontmakers.arenis`, versão 0.6.7/código 14, 150 níveis, três idiomas e ARM64. Arquivo `build/android/arenis-0.6.7-debug.apk` (254638698 bytes), com anúncios de teste.

SHA-256: `c42db8e8812d1e31cebf0eef12055fd3743e8e2afd8de7f13f7432150e9242dd`.

Instalado como atualização no Samsung SM-S918B, sem desinstalar ou limpar os dados. Versão 0.6.7/código 14 consultada e abertura do app confirmada. Os dois temas foram capturados e inspecionados no aparelho: dunas visíveis através dos cartões, conteúdo legível e banner presente. Após o teste, a preferência original de tema escuro foi restaurada e conferida. Capturas do celular ficam no diretório local ignorado `tmp/`.

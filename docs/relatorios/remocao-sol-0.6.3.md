# Remoção do sol — 0.6.3

Revisão de 09/12/2026. O círculo observado junto à seta de avançar trecho era o sol desenhado no fundo do deserto. Foram removidas sua posição e a chamada de desenho em `scripts/desert.gd`, nos temas claro e escuro. Dunas, céu e controles permanecem com o comportamento anterior.

## Validação desta revisão

Importação do projeto Godot concluída sem erros. Produzidas seis capturas renderizadas, com inspeção visual dos temas claro e escuro confirmando a ausência do círculo. Não foram criados testes para a remoção puramente visual. As 8.115 verificações da grade pertencem à revisão anterior, documentada no [relatório 0.6.2](grade-por-trechos-0.6.2.md).

- [Tema claro sem o sol](imagens/fundo-0.6.3/grid-light.png)
- [Tema escuro sem o sol](imagens/fundo-0.6.3/grid-dark.png)

## Ferramentas de compilação

A checagem inicial identificou arquivos ausentes no SDK temporário. Platform 36/revisão 2 e Build Tools 36.1.0 foram restaurados dos arquivos oficiais do Google, com tamanho e checksum conferidos contra o catálogo oficial. As versões das ferramentas foram mantidas.

## APK e celular

Compilação concluída. Assinatura, pacote `com.frontmakers.arenis`, versão 0.6.3/código 10, 150 fases, três idiomas e ARM64 conferidos. APK de desenvolvimento com anúncios de teste.

Arquivo: `build/android/arenis-0.6.3-debug.apk` — 253831893 bytes.

SHA-256: `4bdeb442450362ac0468591352aa4fea263324aca2a38f50aa78de303edb5efc`.

Atualização instalada no Samsung SM-S918B, sem desinstalar ou limpar dados. Pacote consultado: 0.6.3/código 10. App aberto com sucesso e captura do celular inspecionada, confirmando a ausência do círculo ao lado da seta.

[Resultado estruturado](remocao-sol-0.6.3.json).

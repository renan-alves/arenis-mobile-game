# Ficha da loja: textos e recursos localizados

## Escopo e decisão do usuário

Revisar a apresentação da loja e os textos em português brasileiro, inglês americano e espanhol latino-americano, com uso mínimo do navegador. O usuário escolheu explicitamente o título português **Arenis: Desafio das Cores**. Depois recusou publicação de vídeo no YouTube. A ficha deve permanecer sem vídeo de prévia, porque a Google Play exige URL do YouTube para esse campo.

## Preparação concluída

- Títulos: pt-BR `Arenis: Desafio das Cores`; en-US `Arenis: Sand Sort Puzzle`; es-419 `Arenis: Desafío de Colores`.
- Descrições curtas e completas revisadas por idioma, com redação natural, regras reais e recursos existentes. Limites de 30/80/4.000 caracteres validados.
- Mantidas oito capturas atuais por idioma, em 1080 x 1920, com a sequência: transferência, mistério, trancas, jornada, movimentos, símbolos, tema escuro e estrelas.
- Textos alternativos para as 24 capturas, com até 140 caracteres, em `docs/google-play/listing.json`.
- Prévia local atualizada em `docs/google-play/preview.html`, incluindo título dinâmico por idioma.
- Gerados três vídeos de referência de 25 segundos, em 720 x 1280 e 30 fps, com interface localizada e movimentos executados pelo jogo real. Sem música, narração ou anúncios. Arquivos no projeto, sem envio ao YouTube e sem URL cadastrada na loja.
- Captura reproduzível em `tools/capture_store_trailer.gd`, usando `ARENIS_CAPTURE_LOCALE` e `ARENIS_VIDEO_FRAMES`. Captura deve usar `--fixed-fps 30` e renderização de compatibilidade. Não altera o jogo nem seu progresso de produção.
- Pacote local para aplicação em `build/arenis-google-play-listing.zip`, com textos, ícone, recurso gráfico, capturas e descrições alternativas. A pasta build é ignorada pelo Git; fontes e recursos estão em docs/google-play.

## Validação

Textos e prévia JSON válidos; limites de caracteres aprovados; imagens verificadas em formato e dimensão; três vídeos H.264/MP4 com 750 quadros cada, duração de 25 segundos, imagem 720 x 1280 e pixel format yuv420p. Logs das capturas encerraram com TRAILER OK e sem erros. Dados de validação em `ficha-loja-recursos-validacao.json`.

## Aplicação no Console

**Pendente.** Os novos textos, o oitavo screenshot brasileiro e a revisão da sequência nos três idiomas ainda não foram aplicados nesta execução. O acesso ao YouTube foi interrompido fisicamente com Esc e o usuário recusou a publicação do vídeo nessa plataforma. Não houve envio de vídeo nem publicação das mudanças da ficha no Play Console. Não confundir preparação no repositório com mudança já disponível na loja.

Para concluir, usar uma única sessão curta no Console: abrir a edição da ficha; aplicar os três idiomas a partir de listing.json; completar as oito imagens por idioma e conferir sequência/descrições; manter vídeo em branco; avaliar o resumo e enviar somente as mudanças da ficha. Conferir eventuais alterações preexistentes antes de submeter.

Nenhum novo AAB é necessário para alterar textos e recursos da ficha. O nome interno Android, a identidade cromática e as URLs de privacidade não foram modificados.

Referências: https://support.google.com/googleplay/android-developer/answer/9866151?hl=pt-BR e https://support.google.com/googleplay/android-developer/answer/13393723?hl=pt-BR.

# AdMob: vínculo com a loja e app-ads.txt

## Alterações realizadas

- Aplicativo AdMob existente vinculado à página pública da Google Play, pacote `com.frontmakers.arenis`, desenvolvedor `frontmakers`.
- Site de suporte confirmado na ficha pública: `https://arenis.frontmakers.com/`.
- Publicado `website/app-ads.txt` com a linha fornecida pelo próprio painel AdMob: `google.com, pub-8020625630953989, DIRECT, f08c47fec0942fa0`.
- Commit do arquivo: `618a640`. Implantação GitHub Actions `52293070783` concluída com sucesso.
- Solicitada nova verificação no AdMob depois da confirmação da publicação.

## Validação

- Antes da alteração, o endereço público respondia HTTP 404.
- Depois da implantação, `https://arenis.frontmakers.com/app-ads.txt` respondeu HTTP 200, Content-Type `text/plain; charset=utf-8`, conteúdo exato e nova linha ao final.
- `robots.txt` responde HTTP 200 e permite rastreamento.
- Verificador do site aprovado: cinco páginas e 85 links locais. `git diff --check` aprovado.
- Nenhuma alteração no aplicativo Android ou nos IDs dos blocos de anúncios. Não é necessário gerar outro AAB para esta publicação do arquivo.

## Situação observada ao encerrar a investigação

- Usuário informou que resolveu a duplicidade de contas.
- Página inicial do AdMob: conta ainda não aprovada, em análise; o painel informa que geralmente leva até 24 horas, podendo demorar mais. Perfil para pagamentos completo.
- Central de políticas: nenhum problema encontrado.
- App: requer revisão, com veiculação limitada e vínculo Google Play salvo.
- Nova tentativa de verificação ainda não confirmou o app-ads.txt, embora o arquivo público já esteja correto. A lista de rastreamento ainda não apresenta dados.
- A aprovação do arquivo, a aprovação da conta e a revisão do app não foram concluídas nesta execução. Não foi constatada exibição de anúncio real no aparelho.

## Próxima conferência

Após o processamento do Google, abrir Apps > Arenis > Verificar app e solicitar nova verificação caso ainda esteja pendente. Conferir aprovação da conta e encaminhamento do app para revisão. A documentação orienta aguardar até 24 horas para rastreamento do arquivo e detecção de alterações da ficha; o painel também avisa que alterações de URLs de domínio podem levar até sete dias para aparecer na lista.

Foi observada ainda uma pendência separada na ficha pública: Segurança dos dados declara ausência de coleta e compartilhamento. Essa declaração precisa ser revisada considerando Google Mobile Ads e Play Games antes de tratar a configuração de monetização como finalizada. Nenhuma resposta desse formulário foi alterada nesta execução.

Referência: https://support.google.com/admob/answer/9363762?hl=pt-BR

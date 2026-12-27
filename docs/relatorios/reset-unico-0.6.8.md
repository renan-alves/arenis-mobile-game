# Reset único de progresso da beta — 0.6.8

Limpeza solicitada pelo responsável para todos os jogadores, com a condição de acontecer somente uma vez. Quem instalar esta atualização começa novamente no Nível 1, sem estrelas, recordes ou partidas antigas. Preferências e escolha de sincronização permanecem.

## Funcionamento

O novo arquivo local journey_progress_v2.cfg recebe meta/progress_generation=2 antes da remoção dos arquivos anteriores progress.cfg e journey_progress.cfg, inclusive suas cópias .bak e .tmp. Nas aberturas seguintes, o marcador válido no arquivo principal ou no backup impede repetir a limpeza. Resultados e tentativas novos continuam sendo gravados normalmente. Atualizações posteriores devem manter a geração 2 para conservar esses dados.

O Play Games passa a usar arenis_journey_v2 com JSON schema 3. Backups schema 2 são rejeitados e o snapshot anterior fica isolado. A restauração e os conflitos da nova geração mantêm o merge de mais estrelas e menos jogadas. Preferências, tutoriais já vistos, áudio, tema, idioma e estado de serviços não são apagados.

## Alcance

A mudança entra em vigor quando cada jogador instala esta atualização ou uma versão posterior da mesma geração. Não há banco central nem exclusão administrativa dos dados privados de todas as contas do Play Games. O snapshot antigo permanece no Google, mas a versão nova não o consulta nem o importa. Instalações que continuarem em versões antigas mantêm o funcionamento anterior.

## Validação

**8.137 verificações em 22 suítes, zero falhas**, mais seis cenários CLI. A suíte de reset tem 33 verificações: criação do marcador antes da primeira partida, remoção de arquivos e backups antigos, preservação de preferências e opção de nuvem, rejeição do backup antigo, quatro reaberturas preservando conclusão e tentativa novas, restauração num segundo aparelho simulado e recuperação do arquivo principal corrompido pelo backup da geração atual. A checagem de sessão foi adaptada ao acesso pelos cartões, preservando a verificação real de retomada.

[Resultado estruturado](reset-unico-0.6.8.json).

## APK e verificação no celular

APK inspecionado: assinatura válida, pacote `com.frontmakers.arenis`, versão 0.6.8/código 15, 150 níveis, três idiomas e ARM64. O novo nome de snapshot foi confirmado no código nativo do APK; o anterior não está presente nele. Arquivo `build/android/arenis-0.6.8-debug.apk` (255048545 bytes), com anúncios de teste.

SHA-256: `18c06e69e36db64a4476040536164fceef2491b55b2d85edc082862ddfb165b2`.

Instalado no Samsung SM-S918B. Antes havia cinco níveis concluídos; depois, zero, com somente o Nível 1 liberado. Arquivos locais anteriores e suas cópias foram removidos, e o novo marcador foi conferido. Preferências e estado de serviços foram comparados por hash antes/depois, sem alterações. A tela de conta mostrou Progresso sincronizado.

O app foi encerrado e reaberto duas vezes: o marcador permaneceu válido e os resultados antigos não voltaram. A verificação nativa manteve a campanha zerada, sem produzir conclusões de teste. A preservação de resultados novos não vazios, de tentativas e sua restauração em outro aparelho foi validada nas 33 verificações automatizadas específicas. As capturas do aparelho permanecem no diretório local ignorado `tmp/`.

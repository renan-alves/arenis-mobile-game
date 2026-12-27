# Android — build e configuração

## Versão atual

O AAB atual é `build/android/arenis-0.6.12-release.aab`, assinado para o pacote `com.frontmakers.arenis`, versão 0.6.12, código 19. Usa anúncios de teste e requer Android 7.0 ou superior (API 24). Envie-o na faixa de teste da Google Play para validar a atualização com a assinatura da loja. O último APK de desenvolvimento separado é o 0.6.11.

A versão 0.6.12 evolui a interface geométrica preservando a paleta, corrige fluxo e revelação da areia e equilibra os intersticiais. O ZIP de símbolos nativos está preparado e validado contra as seis bibliotecas do AAB; o mapeamento R8 não se aplica ao build sem ofuscação. [Relatório e arquivos](relatorios/revisao-0.6.12.md). A validação desta revisão foi feita no Godot e no pacote assinado; a instalação pela Play permanece a conferir.

A versão 0.6.10 reserva a altura adaptativa do banner antes de carregar o anúncio, amplia os ícones e controla o contraste das barras de status/navegação pelo tema efetivo do jogo. Instalada no SM-S918B, com posição da grade estável antes/depois do banner e os dois temas conferidos, inclusive após retomar. Consulte o [relatório dos controles e banner](relatorios/controles-banner-0.6.10.md).

A versão 0.6.9 apresenta o mascote sobre as dunas e revela a grade somente depois que ele desaparece completamente. A imagem padrão do Godot foi desativada, com entrega do primeiro quadro temático ao Android para evitar clarão. Instalada e conferida no Samsung SM-S918B em 10/12/2026, com progresso e preferências preservados. Consulte o [relatório da abertura](relatorios/abertura-0.6.9.md).

A versão 0.6.8 aplica o reset único da beta na primeira abertura, com preservação de preferências e do progresso novo nas aberturas seguintes. Foi instalada no Samsung SM-S918B: cinco conclusões anteriores zeradas, sincronização confirmada, preferências intactas e duas reaberturas conferidas. Consulte o [relatório do reset](relatorios/reset-unico-0.6.8.md).

A versão 0.6.7 traz cartões translúcidos e dunas mais definidas na jornada. Instalada no Samsung SM-S918B em 09/12/2026, com os dois temas conferidos em capturas do aparelho. Consulte o [relatório do cenário](relatorios/cenario-translucido-0.6.7.md).

A versão 0.6.6 remove o resumo inferior e mantém o acesso pelos cartões. Instalada no Samsung SM-S918B em 09/12/2026, com a ausência dos textos e do botão confirmada em captura do aparelho. Consulte o [relatório da grade sem resumo](relatorios/grade-sem-resumo-0.6.6.md).

A versão 0.6.4 abre níveis disponíveis com um toque. Foi instalada no Samsung SM-S918B em 09/12/2026 e a abertura direta do Nível 6 foi conferida, sem jogadas. Consulte o [relatório do toque direto](relatorios/toque-direto-0.6.4.md).

A versão 0.6.2 introduz a grade de 15 níveis por trecho. A validação de interface foi feita no Godot; a atualização de 0.6.1 para 0.6.2 e a abertura do app foram conferidas no Samsung SM-S918B em 09/12/2026. Consulte o [relatório da grade](relatorios/grade-por-trechos-0.6.2.md).

A versão 0.6.1 também foi instalada no Samsung SM-A530F, com migração da frequência, isenção de rejogada inicial, banner e persistência conferidos. Consulte a [revisão de publicidade](relatorios/revisao-publicidade-0.6.1.md). O build verifica arquivos essenciais do SDK/JDK antes de compilar, para identificar instalações incompletas logo no início.

A versão 0.6.0 foi instalada e conferida no Samsung SM-A530F, Android 9/API 28, com banner adaptativo de teste e restauração real de resultado pelo novo snapshot do Play Games. Consulte o [relatório da reestruturação](relatorios/reestruturacao-0.6.md) para as evidências e o alcance da validação; testes entre dois aparelhos e de anúncios intersticiais continuam separados.

Copie o APK para o celular, abra-o e permita a instalação por aquele aplicativo quando o Android solicitar. Se usar USB com depuração autorizada:

```powershell
& 'C:\caminho\Android\Sdk\platform-tools\adb.exe' install -r '.\build\android\arenis-debug.apk'
```

`-r` atualiza o mesmo pacote preservando seus dados quando a assinatura é a mesma. Em caso de assinatura diferente, não desinstale automaticamente: a desinstalação apagaria o salvamento local.

Esta versão inclui a ponte nativa e anúncios de teste. A exibição depende de rede, consentimento e disponibilidade do SDK. Sem anúncio, o espaço fica livre e o jogo continua. Play Games permanece indisponível no menu até que o projeto seja configurado; isso não impede jogar ou salvar no aparelho.

## Ferramentas fixadas

| Componente | Versão |
|---|---|
| Godot padrão e templates | 4.7.2 |
| Java | JDK 17 |
| SDK Platform / target | 36 |
| Build Tools | 36.1.0 |
| Minimum SDK | 24 |
| Gradle / Android Gradle Plugin | 8.11.1 / 8.6.1, do template Godot |
| Google Mobile Ads, API tradicional | 25.5.0 |
| User Messaging Platform | 4.0.0 |
| Play Games Services v2 | 22.1.0 |

Os SDKs foram conferidos na documentação e nos repositórios oficiais. O template Godot fixado usa AGP 8.6.1 e emite um aviso de compatibilidade com compileSdk 36; a compilação do plugin e do APK passou. Não foi suprimido esse aviso nem substituído o AGP do engine. Reavaliar o conjunto na homologação, antes de atualizar versões isoladamente.

Instale o JDK 17 e os templates de exportação pelo Godot. O Java global do computador pode continuar na versão 25. Instale as ferramentas de linha de comando Android e os pacotes `platform-tools`, `platforms;android-36` e `build-tools;36.1.0`. Não é necessário compilar o engine nem instalar NDK/CMake para esta ponte Java com bibliotecas Godot pré-compiladas.

O build desta entrega usou instalações portáteis em `%TEMP%\arenis-android-tools` e o Godot em `%TEMP%\arenis-godot`. São caminhos desta máquina; prefira uma instalação durável de SDK/JDK para o uso diário.

```powershell
.\tools\build-android.ps1 `
  -GodotPath 'C:\caminho\Godot_v4.7.2-stable_win64_console.exe' `
  -AndroidSdkPath 'C:\caminho\Android\Sdk' `
  -JavaSdkPath 'C:\caminho\jdk-17'
```

O script extrai `android_source.zip` dos templates quando necessário, compila o plugin Java, copia seu AAR para o addon e exporta o APK. Atualiza somente os dois caminhos Android nas configurações do editor, preservando uma cópia em `editor_settings-4.7.tres.before-arenis-android.bak`. Evita daemons Gradle que podem manter o console do Godot aberto no Windows. Os diretórios gerados não vão para o Git.

```powershell
.\tools\inspect-android.ps1 `
  -AndroidSdkPath 'C:\caminho\Android\Sdk' `
  -JavaSdkPath 'C:\caminho\jdk-17'
```

A inspeção confere assinatura, campanha, idiomas e presença de ARM64. O APK de desenvolvimento inclui ARMv7, ARM64 e x86_64, por isso é maior que o download por aparelho distribuído por um AAB. Dados e idiomas são incluídos explicitamente por `export_presets.cfg`.

## AdMob e consentimento

1. Crie uma conta AdMob e cadastre Arenis como aplicativo Android. Ainda não é preciso publicar o jogo na loja para cadastrar o app.
2. Crie uma unidade de banner e outra intersticial. Não use formatos de recompensa. O SDK intersticial pode fornecer criativos de imagem ou vídeo conforme a configuração e o inventário; o código não promete vídeo em toda impressão.
3. Em Privacidade e mensagens, configure as mensagens aplicáveis. A UMP atualiza o estado em cada abertura, apresenta o formulário quando necessário e libera pedidos somente quando `canRequestAds()` permite. O menu Conta e privacidade oferece a reabertura das opções quando o SDK informa que ela é obrigatória.
4. Copie `platform/android/services.example.properties` para `services.local.properties`. Preencha os três IDs públicos e mantenha `production=false` durante o desenvolvimento.
5. Antes da distribuição, configure público e classificação no Play Console, mensagens de privacidade e declarações de dados/SDKs a partir do comportamento final. Público geral foi a decisão de produto; a configuração do console ainda não foi realizada.

IDs de teste incorporados:

- App: `ca-app-pub-3940256099942544~3347511713`.
- Banner adaptativo: `ca-app-pub-3940256099942544/9214589741`.
- Intersticial: `ca-app-pub-3940256099942544/1033173712`.

O banner é ancorado na parte inferior e tem largura/altura calculadas pela API adaptativa, não uma altura fixa de 50 dp. Sua altura efetiva e o espaço da barra de sistema são informados ao Godot. Não existe recompensa, carregamento de anúncio no meio de um despejo ou bloqueio de progresso por falha de anúncio.

A política de intersticiais (versão 3) fica em `user://services.cfg`. Níveis 1–10 são sempre isentos, inclusive rejogadas, e não acumulam contagem. A partir do Nível 11, quatro conclusões locais elegíveis e 180 segundos desde a última exibição são exigidos juntos. Existe uma carência inicial de 180 segundos na instalação e na migração de políticas anteriores à versão 2; a migração da versão 2 preserva a referência já gravada. O intervalo usa uma referência Unix persistida, incluindo o período fora do app; o anúncio só pode aparecer na saída de um resultado real. Menus, tutoriais, falhas, reinícios e abertura não o solicitam. O banner permanece em todas as telas.

O contador satura em quatro e só é consumido no callback de exibição. Pedido sem anúncio disponível, falha ou timeout não zeram a contagem nem a referência de tempo; a navegação continua. Uma exibição zera a contagem e reinicia o intervalo. Ambos persistem entre sessões, sem fila de anúncios acumulada. A migração da política 2 preserva a contagem elegível (limitada a quatro), a referência de tempo, a escolha de sincronização, o progresso e as preferências. Em falha de gravação após exibição, o limite continua aplicado em memória. Resultado e contador usam arquivos distintos; interrupção entre commits pode deixar de contar uma conclusão, sem perder o resultado.

APKs de desenvolvimento gerados pelo script sempre usam os IDs de teste, mesmo se o arquivo local contiver IDs reais. Um AAB com anúncios reais exige `production=true` e a opção explícita `-ProductionAds` junto de `-Release`. O build rejeita IDs vazios e IDs de exemplo nesse modo.

## Play Games e Saved Games

1. No Play Console, crie o jogo e a configuração do Play Games Services. Habilite Saved Games.
2. Cadastre uma credencial Android para o pacote `com.frontmakers.arenis` e o SHA-1 do certificado que assina o aplicativo. O debug local, a chave de upload e o certificado de assinatura gerenciado pelo Google Play são certificados diferentes; configure os necessários para cada canal de teste.
3. Inclua sua conta como testadora e mantenha os projetos/configurações vinculados conforme indicado no console.
4. Preencha `games.project_id` no arquivo local e gere novamente o APK. Esse é o ID numérico do Play Games, não um client secret nem a chave privada de assinatura.
5. No app, abra Configurações → Conta e privacidade e ative Sincronizar progresso. Isso verifica a autenticação do SDK e habilita a leitura e o envio de resultados. Desativar interrompe a sincronização; não exclui dados locais/remotos nem equivale a sair da conta Google do aparelho.

Sem ID configurado, o provider do Play Games fica desativado pelo recurso booleano arenis_games_configured. Com um ID configurado, o provider oficial prepara o SDK antes da primeira Activity, para registrar seu ciclo de vida corretamente; o Google pode reconhecer automaticamente um perfil existente. A leitura e o envio de resultados continuam condicionados à opção Sincronizar progresso. A criação automática de novos perfis está suprimida; a conexão explícita pode apresentar a interface do Google.

Snapshot: `arenis_journey_v2`, JSON schema 3, máximo 1 MiB. São enviados apenas IDs/revisões de fases, versão de regras, estrelas e melhores jogadas. Não são enviados partidas ativas, histórico de desfazer, preferências ou contador de anúncios.

Os resultados são unidos por ID + revisão + regras, mantendo mais estrelas e menos jogadas. A operação é comutativa, associativa e idempotente. Conflitos retornados pelo SDK são mesclados novamente, com até cinco resoluções. Versões antigas continuam arquivadas e não liberam tabuleiros atuais; a sequência liberada deriva das conclusões atuais, sem confiar em um número remoto arbitrário. O merge local preserva as tentativas, mesmo quando um upload falha. Não há exclusão remota nem sincronização entre contas diferentes por um servidor próprio.

Dados inválidos/versões de schema desconhecidas cancelam a gravação remota. Falhas de rede deixam o salvamento local disponível; o app tenta novamente ao retomar, concluir ou usar Sincronizar agora. Uma operação parada expira em 30 segundos. Alterações feitas durante a sincronização provocam nova rodada, sem abrir snapshots concorrentes.

## Homologação pendente

- Instalar em aparelho, abrir offline, jogar, matar/reabrir o processo e conferir restauração.
- Conferir recortes da tela, barras do Android, três fileiras de tubos, temas e os três idiomas.
- Ver anúncio de teste, completar duas fases/rejogadas e conferir transição, fechamento, falta de rede e mudança das opções de privacidade.
- Com Play Games configurado, testar autenticação recusada, duas instalações/contas de teste apropriadas, conflito de recordes, troca de versão de fase e desligamento da sincronização.
- Gerar/homologar AAB assinado de lançamento. Nenhuma publicação foi feita nesta fase.

O computador não tinha driver de aceleração do emulador e a tentativa em software encerrou com código `0xC0000005`. Não há validação de execução Android nem de exibição nativa de anúncio nesta entrega. As verificações automatizadas exercitam a lógica e o fluxo Godot; a compilação confere as APIs Java.

## Fontes oficiais consultadas

- [Exportação Android e requisitos](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html) e [plugins Android v2](https://docs.godotengine.org/en/stable/tutorials/platform/android/android_plugin.html).
- [Configuração de AdMob](https://developers.google.com/admob/android/quick-start), [banner adaptativo](https://developers.google.com/admob/android/banner) e [intersticial](https://developers.google.com/admob/android/interstitial).
- [Consentimento UMP](https://developers.google.com/admob/android/privacy).
- [Autenticação Play Games v2](https://developer.android.com/games/pgs/android/android-signin) e [Saved Games/conflitos](https://developer.android.com/games/pgs/android/saved-games).

As versões de SDK foram fixadas; não usar dependências com `+` ou atualizar a versão do Godot sem repetir a compilação e a homologação.

## APK vinculado ao projeto Play Games de teste

Em 18 de novembro de 2026, o projeto numérico `471459189605` foi configurado em `platform/android/services.local.properties`, arquivo ignorado pelo Git. O usuário informou ter concluído a credencial Android no Console. O APK dedicado foi gerado em `build/android/arenis-play-games-debug.apk`, mantendo o APK anterior e anúncios de teste.

Antes de testar no aparelho:

1. Em Play Games Services → Configuração → Editar propriedades, habilite Jogos salvos e salve.
2. Em Configuração e gerenciamento → Testadores, adicione a conta Google usada no celular, incluindo sua própria conta. Testadores do Play Games e participantes de faixas de teste da Play Store são configurações distintas.
3. Se o OAuth estiver em modo Teste, adicione também a conta à lista de usuários de teste do OAuth no Google Cloud.
4. Instale o APK dedicado como atualização do mesmo pacote/assinatura. No jogo, abra Configurações → Conta e privacidade e ative Sincronizar progresso.
5. Confira autenticação e sincronização de resultados concluídos. Para avaliar a restauração, use outro aparelho com o mesmo APK e a mesma conta testadora, sem apagar os dados da instalação original.

O Google informa que a habilitação de Jogos salvos pode levar até 24 horas e que a liberação de novos testadores pode levar algumas horas. Não é necessário publicar o jogo ou o projeto Play Games para testar com contas autorizadas.

A validação de compilação e metadados não comprova autenticação, consentimento ou sincronização remota. Esses comportamentos exigem execução em aparelho. O resultado da preparação consta em `docs/relatorios/fase-05-play-games-teste.md`.

## Correção 0.5.1 — inicialização e atualização após restauração

O teste USB no Samsung SM-A530F com Android 9 mostrou sign_in / not_authenticated, e o serviço Google retornou SIGN_IN_REQUIRED com resolução pendente. Após sair para Home, retomar o app e repetir a conexão, a Activity Google de login abriu. O usuário conectou a conta; o salvamento local no segundo aparelho passou a conter 19 níveis fáceis com 56 estrelas, e o app exibiu Progresso sincronizado.

A versão 0.5.1 mantém o provider oficial habilitado somente quando há um ID de projeto válido, para preparar o SDK antes do ciclo de vida da Activity. Também atualiza as contagens e estrelas após fechar as configurações que estavam abertas durante a restauração, sem reiniciar partidas ativas. O modo de diagnóstico é determinado pelo atributo debuggable do APK Android.

A preparação do SDK e o possível reconhecimento automático do perfil são descritos na política pública atualizada em 19 de novembro de 2026. O backup de resultados continua opt-in. Use o mesmo pacote e assinatura para atualizar sem remover os dados.

## Símbolos nativos e aviso de desofuscação

O template oficial Godot usa bibliotecas nativas já compiladas. Seus símbolos precisam vir exatamente do mesmo build. Para esta versão foi usado `Godot_native_debug_symbols.4.7.2.stable.template_release.android.zip` da [distribuição oficial](https://github.com/godotengine/godot-builds/releases/tag/4.7.2-stable). As seis bibliotecas do AAB tiveram seus GNU build IDs comparados antes da preparação do ZIP; o mesmo ZIP foi conferido contra a versão 19 após a exportação.

`tools/prepare_native_symbols.py` valida a correspondência e inclui apenas as arquiteturas presentes no bundle. Ele recebe caminhos locais, não baixa arquivos nem lê credenciais:

```powershell
python tools/prepare_native_symbols.py --bundle build/android/arenis-0.6.12-release.aab --symbols C:/caminho/simbolos-oficiais.zip --output build/android/arenis-0.6.12-native-symbols.zip
```

Na criação da versão no Play Console, abra o menu de três pontos ao lado do AAB e escolha o upload de símbolos nativos. Alternativamente, abra o artefato em Testar e lançar, entre em Downloads e envie o ZIP em Recursos > Símbolos de depuração nativos. O ZIP preparado tem 645.187.089 bytes, abaixo do limite documentado de 800 MB. [Orientações do Godot](https://docs.godotengine.org/en/stable/tutorials/platform/android/resolving_crashes_on_android.html) · [Orientações do Google Play](https://support.google.com/googleplay/android-developer/answer/9848633?hl=pt-BR).

O build atual não habilita R8/ProGuard; portanto não gera `mapping.txt`. O aviso de ausência de mapeamento não corresponde a um artefato perdido. Não enviar arquivo vazio ou mapeamento de outra versão. O upload do ZIP nativo é separado e ainda precisa ser feito no Console.

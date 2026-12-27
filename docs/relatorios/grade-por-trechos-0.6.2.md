# Grade por trechos — 0.6.2

Executada em 09/12/2026, após a escolha da proposta de grade para substituir a trilha longa da tela inicial.

## Comportamento entregue

- Grade com três colunas e cinco linhas: 15 fases por trecho, dez páginas para a campanha atual. Os trechos apenas organizam a apresentação; a progressão continua única e sequencial.
- Abertura no trecho da tentativa em andamento ou do primeiro nível sem conclusão. Tocar em um cartão seleciona a fase; o botão inferior permite jogar, continuar ou rejogar, com a confirmação já existente quando outra tentativa seria substituída.
- Estrelas nos níveis concluídos e cadeados nos bloqueados, mantendo os números centralizados. Somente a seleção recebe fundo de destaque e borda fina. Seleção e navegação têm o efeito de toque existente.
- Consulta aos trechos futuros sem liberar fases. Em páginas totalmente bloqueadas, o botão inferior volta à fase atual. As setas respeitam os limites da campanha.
- Tela inicial sem rolagem. Banner inferior permanente, tema global, mascote e fundo de deserto preservados. Novos textos traduzidos em português brasileiro, inglês e espanhol latino-americano.

## Preservação

Não há migração ou redefinição de dados. Salvamento local, resultados, estrelas, tentativas, preferências e esquema da nuvem permanecem iguais. Regras, tabuleiros, mínimos certificados e política de publicidade não foram alterados. O componente mantém somente os quinze cartões da página visível.

## Verificação

**8.115 verificações em 21 suítes, zero falhas**, mais seis cenários CLI. A suíte específica da grade tem 616 verificações de limites de página, bloqueios, retorno à fase atual, seleção, rejogada, continuação e preservação de estrelas. As verificações existentes de campanha e restauração foram adaptadas à navegação paginada.

O encaixe foi verificado em 540×960 e 540×800, nos dois temas e três idiomas, incluindo margem superior segura de 28 unidades e reserva de banner de 90 unidades. Os cartões não se sobrepõem, o botão fica acima do anúncio e os textos das ações cabem. A integração existente também verifica atualização das estrelas e dos bloqueios após restauração da nuvem.

Seis capturas foram produzidas pelo renderer de compatibilidade do Godot, em uma instância oculta com perfis de progresso temporários. Foram inspecionados visualmente os temas claro/escuro, o encaixe na tela curta e a última página em espanhol. Os dados mostrados nas capturas são ilustrativos. A atualização e a inicialização no celular foram conferidas conforme a seção abaixo.

## Capturas

- [Grade clara](imagens/grade-0.6.2/grid-light.png)
- [Grade escura](imagens/grade-0.6.2/grid-dark.png)
- [Tela curta com áreas seguras](imagens/grade-0.6.2/short-safe-insets.png)
- [Última página em espanhol](imagens/grade-0.6.2/last-page-spanish.png)

[Resultado estruturado](grade-por-trechos-0.6.2.json).

## APK de teste

Compilação concluída e assinatura verificada. Pacote `com.frontmakers.arenis`, versão 0.6.2, código 9, com anúncios de teste. A inspeção confirmou as 150 fases, os três idiomas, os textos novos da grade e a arquitetura ARM64, sem diretórios de desenvolvimento no pacote. O aviso já conhecido de compatibilidade entre o AGP 8.6.1 e compileSdk 36 permanece; a exportação concluiu com código zero.

Arquivo: `build/android/arenis-grid-0.6.2-debug.apk` — 253,688,029 bytes.

SHA-256: `326cc847087e2dfb75505cf5f39c7873dc629f661f9313a00655c17eca9a26aa`.

## Instalação no celular

Em 09/12/2026, instalada no Samsung SM-S918B como atualização da versão 0.6.1/código 8, usando `adb install -r`, sem desinstalar ou limpar os dados. O ADB retornou `Success`; a consulta do pacote confirmou a versão 0.6.2/código 9. A abertura a frio retornou `Status: ok`, com processo do app ativo. Esta conferência no aparelho cobre instalação e inicialização; os cenários de navegação e encaixe descritos acima foram executados nas suítes do Godot e nas capturas renderizadas.

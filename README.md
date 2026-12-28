# Arenis: Sand Sort Challenge

Jogo Android em Godot 4.7.2 e GDScript, com identidade outline, cores suaves e uma campanha única de 150 níveis. Repositório oficial: https://github.com/renan-alves/arenis-mobile-game

## Executar

Importe `project.godot` no Godot padrão (não exige .NET) e pressione F5. A tela inicial abre uma grade de 15 níveis no trecho da fase atual. Toque em uma fase disponível para abrir diretamente.

```powershell
.\tools\play.ps1 -GodotPath 'C:\caminho\Godot_v4.7.2-stable_win64_console.exe'
```

Toque no tubo de origem e depois em um tubo vazio ou com a mesma cor no topo. Só o bloco superior é despejado, inclusive parcialmente. Um destino incompatível com areia vira a nova origem; tocar novamente na origem cancela a seleção. Desfazer também custa uma jogada. Voltar abre o menu da fase, onde fica Reiniciar.

## Lançamento 1.0.0

Campanha com 150 níveis, oito capturas por idioma, vídeo de gameplay, pedido opcional de avaliação pelo Google Play e pacote de produção com anúncios reais. O código Android final é 22. O estado do envio à loja é registrado no relatório de lançamento.

[Plano de lançamento e crescimento](docs/plano-lancamento-crescimento.md) · [Prévia da ficha](docs/google-play/preview.html)

## Revisão 0.6.13 — movimento da areia e grade

A corrente passa pela abertura do destino. Cada camada acompanha a inclinação do tubo, e um pequeno monte se forma e se nivela na chegada. A jornada voltou a usar cartões arredondados com mais espaço para as estrelas.

[Comparativo do nível 22](docs/relatorios/imagens/ajustes-0.6.13/nivel-22-comparacao.gif) · [Relatório da execução](docs/relatorios/revisao-0.6.13.md)

## Revisão 0.6.12 — contornos e transferência

Componentes geométricos com contornos abertos, cores chapadas e a paleta original preservada nos dois temas. A areia acompanha a inclinação do tubo e chega ao destino progressivamente; porções misteriosas têm padrão próprio e revelação individual. A política atual de intersticiais exige quatro conclusões elegíveis e três minutos, com os dez primeiros níveis isentos e banner permanente.

[Relatório da execução](docs/relatorios/revisao-0.6.12.md) · [Auditoria visual](docs/relatorios/auditoria-visual-0.6.12.md)

## Versão 0.6.0 — jornada

- 150 fases fixas com solução e mínimo comprovados, desbloqueadas em sequência e rejogáveis.
- Dificuldade crescente: de três tubos a onze, capacidades de três a sete unidades e até nove cores.
- Introdução de limite de jogadas no nível 16, areia escondida no 26, tempo no 48 e combinação com trancas no 61. Há fases livres entre desafios.
- Limites de jogadas e tempo alternados. Cronômetro iniciado na primeira jogada, pausado em animações, menus e segundo plano. Tentativas ilimitadas.
- Mapa de jornada como início, fundo vetorial de deserto e tubos com reflexos discretos de vidro.
- Temas claro/escuro, português brasileiro, inglês e espanhol latino-americano; símbolos opcionais, efeitos de areia e mascote animado.
- Tentativa local única com desfazer, descobertas e tempo persistidos. Sincronização opcional de conclusões, estrelas e recordes pelo Play Games.

O progresso da beta anterior foi separado por autorização do responsável: novo arquivo local `journey_progress.cfg`, novas regras 3 e snapshot `arenis_journey_v1`. Preferências e escolha de sincronização permanecem. O APK de desenvolvimento continua usando anúncios de teste.

## Revisão 0.6.1 — publicidade

Banner mantido em todas as telas. Níveis 1–10 são isentos de anúncios de tela cheia, inclusive rejogadas. Na política original, eram necessárias cinco conclusões e um intervalo de cinco minutos, somente na saída do resultado. Os limites persistem entre sessões; a sincronização continua automática também nos níveis isentos. [Relatório da revisão](docs/relatorios/revisao-publicidade-0.6.1.md).

## Revisão 0.6.2 — grade por trechos

Seleção de níveis em três colunas e cinco linhas, com páginas de 15 fases, estrelas e cadeados. Abre no trecho da fase atual, permite consultar os próximos trechos e mantém o banner visível, sem rolagem na tela inicial. [Relatório da revisão](docs/relatorios/grade-por-trechos-0.6.2.md).

## Revisão 0.6.3 — fundo

Removido o sol decorativo que aparecia junto à seta de avançar trecho, mantendo o fundo com dunas. [Relatório da correção](docs/relatorios/remocao-sol-0.6.3.md).

## Revisão 0.6.4 — toque direto

Um toque em um nível disponível já abre a fase. O botão inferior continua como atalho para a tentativa em andamento ou o próximo nível. [Relatório da revisão](docs/relatorios/toque-direto-0.6.4.md).

## Revisão 0.6.5 — grade sem botão inferior

Removido o botão inferior da seleção de níveis. A grade aproveita o espaço liberado e as fases continuam abrindo com um toque nos cartões. [Relatório da revisão](docs/relatorios/grade-sem-botao-0.6.5.md).

## Revisão 0.6.6 — grade sem resumo inferior

Removidos os textos de nível e status abaixo da grade. Os cartões ocupam toda a área disponível acima do banner. [Relatório da revisão](docs/relatorios/grade-sem-resumo-0.6.6.md).

## Revisão 0.6.7 — cenário e transparência

Cartões com fundo a 80% de opacidade, destaque a 90% e conteúdo opaco. Dunas mais definidas nos dois temas deixam o cenário visível através da grade. [Relatório da revisão](docs/relatorios/cenario-translucido-0.6.7.md).

## Revisão 0.6.10 — banner e controles

O espaço inferior do banner é reservado antes do carregamento. Ícones maiores mantêm os textos centralizados, e os ícones das barras do Android acompanham o tema do jogo. Instalado e conferido no Samsung. [Relatório da revisão](docs/relatorios/controles-banner-0.6.10.md).

## Revisão 0.6.9 — abertura do Arenis

No Android, a abertura usa o mascote centralizado sobre as mesmas dunas da jornada. Primeiro o mascote desaparece completamente; só depois a grade e os controles surgem com fade. O fundo permanece contínuo. A imagem padrão do Godot foi desativada; a abertura nativa usa o mascote do Arenis. [Relatório da abertura](docs/relatorios/abertura-0.6.9.md).

## Revisão 0.6.8 — reset único da beta

A primeira abertura desta atualização zera estrelas, recordes e partidas anteriores. Um marcador persistente impede repetir a limpeza; o progresso novo continua salvo e sincronizado normalmente. Os jogadores precisam instalar a atualização para receber o reset. Preferências e a opção de nuvem são mantidas. [Relatório do reset](docs/relatorios/reset-unico-0.6.8.md).

## Verificar

```powershell
.\tools\check.ps1 -GodotPath 'C:\caminho\Godot_v4.7.2-stable_win64_console.exe'
```

As suítes verificam regras, busca exata contra BFS independente, certificados de todos os tabuleiros, diário de ações, limites, sincronização, traduções, animações e encaixe das telas. O solver é offline e não roda durante o jogo.

```powershell
godot --headless --path . --script tools/validate_journey.gd
```

Esse comando revalida os 150 mínimos com testemunhas verificadas e grava `tmp/journey-certified.json`. Um limite de busca não comprova mínimo nem impossibilidade. Consulte [formato e autoria](docs/formato-fases.md) para acrescentar níveis.

## Android e documentação

- [Build, instalação e configuração dos serviços](docs/android.md)
- [Produto atual](docs/produto.md) e [regras atuais](docs/regras.md)
- [Identidade visual](docs/identidade-visual.md) e [brief do mascote](docs/brief-visual.md)
- [Relatório da reestruturação 0.6.0](docs/relatorios/reestruturacao-0.6.md)
- [Certificados das 150 fases](docs/relatorios/jornada-v3-provas.json)
- [Privacidade e página pública](https://arenis.frontmakers.com/)

Relatórios anteriores em `docs/relatorios/` descrevem as versões correspondentes. As campanhas por dificuldade e as regras de despejo sobre cores diferentes são históricas e não certificam a versão atual. O jogo ainda não foi lançado na Google Play.

O repositório é público. Caminhos locais, credenciais, chaves de assinatura e configurações privadas de serviços ficam fora do Git. Não envie senhas, arquivos de conta de serviço ou keystores ao repositório.

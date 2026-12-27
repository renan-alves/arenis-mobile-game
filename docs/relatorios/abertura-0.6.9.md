# Abertura do Arenis — 0.6.9

Executado em 10/12/2026. APK Android de teste, versão 0.6.9, código 16.

## Resultado

O mascote aparece centralizado sobre as mesmas dunas da seleção de níveis. Primeiro ele desaparece completamente. Somente ao atingir opacidade zero, a grade e os controles começam a aparecer. O cenário fica visível durante toda essa transição. Voltar à seleção durante a navegação não repete a abertura.

A imagem padrão do Godot foi desativada. A etapa nativa do Android usa uma adaptação vetorial transparente do mascote aprovado, com recursos de dia/noite. A cena Godot respeita a preferência local de tema. A janela inicial do sistema continua existindo, conforme o comportamento do Android.

## Implementação

- `scripts/startup_splash.gd`: mesmo `Desert` e `Mascot` usados no jogo; mascote em área de 224 × 224 unidades, centralizado.
- Conteúdo montado enquanto a cobertura está visível. Apresentação mínima de 350 ms; fade do mascote de 350 ms e entrada da interface de 280 ms, com curvas seno suaves e execução sequencial.
- A cobertura e o cenário inferior compartilham posição, dimensões e paleta. Remover a cobertura não expõe um quadro vazio.
- O plugin nativo aguarda o primeiro quadro temático renderizado antes de liberar o desenho inicial da janela. Isso removeu o clarão de três quadros identificado na primeira gravação do aparelho. O bloqueio possui liberação de segurança após três segundos.
- Recursos Android e opções de exportação mantidos no repositório; nenhum ajuste manual no template gerado é necessário.

## Verificações

- Suíte completa: **8,173 verificações em 23 suítes**, zero falhas; mais seis cenários da CLI.
- 36 verificações específicas da abertura em dois temas e duas alturas de tela: centralização, interpolação, ordem dos fades, conclusão e remoção da cobertura, carregamento de 150 fases e ausência de repetição ao navegar.
- Após o ajuste nativo, repetidos os testes de abertura (36) e fluxo Android (17), sem falhas.
- Renderização real: 24 quadros em claro/escuro. Amostras de pixels do cenário permaneceram constantes; nenhum quadro combinou mascote central visível e grade visível.
- APK inspecionado: assinatura válida, pacote correto, versão 0.6.9/código 16, 150 níveis, três idiomas e ARM64.
- `git diff --check` sem erros de espaço.

Amostras renderizadas com perfis fictícios: [abertura clara](imagens/abertura-0.6.9/light-00.png), [abertura escura](imagens/abertura-0.6.9/dark-00.png), [grade clara](imagens/abertura-0.6.9/light-11.png) e [grade escura](imagens/abertura-0.6.9/dark-11.png).

## Instalação e conferência no aparelho

Atualização instalada via USB no Samsung SM-S918B, preservando os dados. A versão instalada foi confirmada pelo Android. Duas aberturas a frio foram gravadas após a correção, incluindo uma com a mesma ação/categoria usada pelo ícone do aplicativo.

No tema escuro do aparelho, foram conferidos o mascote, a continuidade das dunas, a entrada posterior da grade e a ausência da imagem do Godot. A última gravação contém 380 quadros, sem o clarão de fundo identificado anteriormente. A apresentação nativa de boas-vindas do Play Games também apareceu; ela é controlada pelo SDK. As capturas físicas e os vídeos ficam apenas na pasta local ignorada `tmp/`, pois podem conter informações do aparelho. Os dois temas da cena personalizada foram conferidos no renderizador; a gravação física desta revisão cobriu o escuro.

Hashes dos arquivos locais de progresso novo, preferências e estado de serviços permaneceram idênticos antes e depois da atualização e das primeiras aberturas. A geração local continua 2, o snapshot continua `arenis_journey_v2` e o schema remoto continua 3. Esta revisão não executa um novo reset.

## Artefato e limites

APK: `build/android/arenis-0.6.9-debug.apk`. SHA-256:

```text
d24d4faf58d719bfac3bec6e0f5fca136dea75e97fc432e87bccbcd148e60969
```

Build de desenvolvimento com anúncios de teste. Nenhuma publicação na loja. A abertura nativa segue o tema do Android; a cena personalizada usa a preferência do jogo, inclusive quando ela é manual. A conferência neste modelo não substitui a homologação final em outras versões do Android.

## Referências

[Configurações de boot do Godot](https://docs.godotengine.org/en/stable/classes/class_projectsettings.html#class-projectsettings-property-application-boot-splash-show-image) e [controle do primeiro quadro e da splash screen Android](https://developer.android.com/develop/ui/views/launch/splash-screen/).

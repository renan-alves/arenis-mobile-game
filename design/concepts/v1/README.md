> Após esta rodada, o usuário escolheu a silhueta A. Recursos oficiais em `assets/`; este pacote permanece como histórico comparativo.

# Arenis — Estudo visual 01

Estado: **conceitos para avaliação**, sem seleção final de silhueta. Direção solicitada: outline, tons pastéis, visual clean. Todos os estudos são recursos editáveis, com corpo e olhos separados.

## Avaliar

Abra `index.html` no navegador, sem servidor e sem conexão à internet. É uma prévia visual, não uma nova implementação do jogo. É possível:

- Comparar A (triângulo suave), B (círculo) e C (quadrado suave).
- Alternar claro/escuro e testar contorno puro ou preenchimento pastel suave.
- Olhar para cada frasco, demonstrar o acompanhamento de um despejo, piscar e observar o comportamento ocioso.
- Experimentar o acompanhamento do ponteiro. Esse controle é uma exploração visual; a interação principal do mascote no jogo será por eventos da partida.

O movimento automático respeita a preferência de redução de movimento do sistema na primeira abertura. Os controles permitem testar manualmente as interações.

## Arquivos

- `concept-board.svg`: prancha completa, com mockups claro/escuro, paleta, tipografia e ícones.
- `mascot-options.svg`: comparação das três silhuetas.
- `mascots/`: seis SVGs, três formas em claro e escuro. Elementos `body`, `eyes`, `eye-left` e `eye-right` separados.
- `logos/`: três estudos de assinatura e três de ícone do app. Estudos, ainda sem pacote de exportação adaptativo Android.
- `icons/`: 12 ícones em SVG, grade 24 × 24, contorno 1,7 e terminações arredondadas.
- `tokens.json`: paleta proposta.
- `fonts/`: Manrope variável e licença SIL Open Font License 1.1. Fonte obtida do [repositório Google Fonts](https://github.com/google/fonts/tree/main/ofl/manrope). Preservar `OFL.txt` ao redistribuir a fonte.
- `previews/`: prancha em PNG, comparação em PNG, GIF da opção A, capturas da prévia e resultados das verificações.

Na assinatura, “arenis” é o desenho da marca em minúsculas e o subtítulo permanece Sand Sort Challenge. Isso não altera o nome oficial do aplicativo.

## Direção proposta

Fundo off-white, superfícies quentes, contorno verde acinzentado e áreas pequenas de sálvia, coral, água, areia e lavanda. O pastel é preenchimento; textos e contornos funcionais usam cores com maior contraste. No escuro, manter o fundo sóbrio e os contornos claros, preservando as cores da areia e seus símbolos.

Tipografia: Manrope, com pesos médios para leitura e semibold para títulos. Evitar texto importante em cinza excessivamente claro. Logo e prancha têm letras convertidas em curvas para serem exibidos sem depender da instalação da fonte; o arquivo original da fonte acompanha o estudo.

A sugestão de silhueta é A, por evocar um grão arredondado. O mascote não recebe nome próprio nesta exploração. Não há boca, membros, sobrancelhas ou acessórios. Olhar e piscadas são feitos movendo os dois pequenos olhos, sem acrescentar anéis ou pupilas detalhadas.

Na prévia, o olhar varia no máximo cerca de 5,5 unidades na horizontal e 5 na vertical, em uma base de 128. As mudanças são suavizadas e as piscadas duram aproximadamente 220 ms. O estado ocioso usa pequenas mudanças lentas; o despejo tem prioridade sobre ociosidade e acompanhamento do ponteiro.

Os textos de nível usam Nível 1 / Level 1 / Nivel 1 conforme idioma na implementação futura. As telas da prancha usam português apenas para a apresentação.

## Regenerar

Estas são ferramentas de autoria, não dependências do aplicativo Android:

```powershell
python source/build_concepts.py
godot --headless --path 'C:\git-workspace\arenis-mobile-game' --script design/concepts/v1/source/render_previews.gd
python source/build_animation.py
node source/capture_preview.mjs
```

Executar os comandos Python a partir desta pasta ou usando o caminho completo do script. `fontTools` e `Pillow` são usados somente para autoria. O script de captura usa Node 22 e Chromium com um perfil temporário novo; não acessa o perfil de navegação do usuário. Para outro caminho do Chromium, definir `CHROME_PATH`.

A pasta de quadros intermediários `previews/frames` é regenerável e não deve ser versionada.

## Próxima revisão

Escolher/refinar a silhueta e avaliar paleta, peso dos contornos e assinatura. A partir dessa revisão, finalizar os recursos e a animação no Godot, com as exportações Android correspondentes. O protótipo jogável existente ainda usa a arte provisória da fase 1.

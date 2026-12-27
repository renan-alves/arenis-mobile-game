# Primeiro AAB assinado — 0.6.11

Arquivo gerado para o primeiro envio ao Play Console, pacote `com.frontmakers.arenis`, versão 0.6.11, código 18. Usa anúncios de teste e o projeto Play Games configurado localmente.

## Entrega

`build/android/arenis-0.6.11-release.aab`, 82.748.142 bytes.

SHA-256: `3d5ad058ce881718766e05d641e27a876237711441bef9d2053ab181b37a3394`.

## Verificações

Assinatura JAR verificada pelo jarsigner. Estrutura validada com bundletool 1.18.3. Manifesto confirmado com depuração desativada, API mínima 24 e alvo 36. Campanha com 150 níveis e os três arquivos de idioma presentes no pacote de recursos instalado junto do aplicativo.

Bibliotecas ARM64 e x86_64 possuem segmentos ELF alinhados a 16 KB. A configuração do bundle solicita `PAGE_ALIGNMENT_16K`. Os filtros de exportação excluem os diretórios locais `tmp`, `build` e `website`, além dos diretórios de desenvolvimento já excluídos.

## Assinatura

Chave de upload RSA de 3072 bits criada com alias `arenis-upload`. O keystore e a senha protegida com DPAPI ficam em `.arenis/signing` no perfil privado do Windows. A pasta possui acesso restrito ao usuário. As instruções para recuperação e backup estão nessa mesma pasta, em `README.txt`.

Foi preparado um JDK 17 completo em `.arenis/toolchains` para substituir a instalação temporária incompleta durante a compilação. Senhas foram removidas dos diagnósticos salvos.

## Próxima utilização

Enviar o arquivo AAB na versão de teste interno da Google Play. Configurar Play App Signing e cadastrar no Play Games o SHA-1 do certificado usado pela loja. A execução distribuída pela Play deve ser conferida na faixa de teste.

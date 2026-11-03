# Coleção Raízes — página de venda

Página estática de Beatriz Jardim, publicada em https://raizes.beatrizjardim.com.br/.

## Publicação

Os arquivos públicos estão em `public/`. Não há etapa de build. O cPanel usa Git Version Control: Update from Remote, depois Deploy HEAD Commit. A configuração `.cpanel.yml` executa `deploy/deploy.sh`, que publica exclusivamente na pasta do subdomínio e guarda backup das versões anteriores fora da raiz pública.

`/login` encaminha para https://alunos.beatrizjardim.com.br/login, área de membros da Kiwify.

Este repositório contém apenas a página pública e suas prévias visuais. Os arquivos editáveis e os links de entrega não fazem parte dele.

## Configurações pendentes

O checkout definitivo e o Meta Pixel ainda serão fornecidos pelo responsável. A configuração fica em `public/assets/raizes-terra/launch.js`. Até isso acontecer, os botões abrem o aviso existente de prévia e a página mantém `noindex,nofollow`.

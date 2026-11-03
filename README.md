# Coleção Raízes — página de venda

Página estática de Beatriz Jardim, publicada em https://raizes.beatrizjardim.com.br/.

## Publicação

Os arquivos públicos estão em `public/`. Não há etapa de build. O cPanel usa Git Version Control: Update from Remote, depois Deploy HEAD Commit. A configuração `.cpanel.yml` executa `deploy/deploy.sh`, que publica exclusivamente na pasta do subdomínio e guarda backup das versões anteriores fora da raiz pública.

`/login` encaminha para https://alunos.beatrizjardim.com.br/login, área de membros da Kiwify.

Este repositório contém apenas a página pública e suas prévias visuais. Os arquivos editáveis e os links de entrega não fazem parte dele.

## Estado da hospedagem em 03/11/2026

DNS e certificado Let’s Encrypt configurados; HTTPS obrigatório ativado no cPanel. O repositório foi clonado pelo Git Version Control, mas a tarefa de deploy falha antes de executar o script, por erro interno no banco de histórico do cPanel (`table repositories already exists`). A publicação inicial foi feita copiando `public/`, inclusive `.htaccess`, pelo Gerenciador de Arquivos. O botão Deploy HEAD Commit depende de correção da hospedagem.

No tema Meridian, o AutoSSL fica em Segurança. O Git Version Control foi localizado no tema clássico, acessível por “Voltar para o tema clássico do cPanel”.

## Configurações pendentes

O checkout definitivo e o Meta Pixel ainda serão fornecidos pelo responsável. A configuração fica em `public/assets/raizes-terra/launch.js`. Até isso acontecer, os botões abrem o aviso existente de prévia e a página mantém `noindex,nofollow`.

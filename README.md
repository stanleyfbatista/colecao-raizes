# Coleção Raízes — página de venda

Página estática de Beatriz Jardim, publicada em https://raizes.beatrizjardim.com.br/.

## Publicação

Desde 06/11/2026, o site é servido pelo Cloudflare Pages. Os arquivos públicos estão em `public/`, sem build de framework; a publicação atual por Direct Upload está descrita abaixo.

O fluxo antigo do cPanel foi preservado apenas como referência: Git Version Control, Update from Remote e Deploy HEAD Commit. A configuração `.cpanel.yml` executa `deploy/deploy.sh`, restrito à pasta do subdomínio. Esse fluxo não publica no Cloudflare.

`/login` encaminha para https://alunos.beatrizjardim.com.br/login, área de membros da Kiwify.

Este repositório contém a página pública, suas prévias visuais e uma cópia do tema web da Kiwify em `kiwify/`. Os documentos editáveis do produto e seus links de entrega não fazem parte dele. A pasta `kiwify/` não é enviada à hospedagem pelo deploy.

## Estado da hospedagem em 03/11/2026

DNS e certificado Let’s Encrypt configurados; HTTPS obrigatório ativado no cPanel. A publicação inicial usou o Gerenciador de Arquivos após uma falha interna no histórico de deploy. Na revisão de lançamento, o Git Version Control voltou a concluir o deploy normalmente: `6fc32c1`, registrado no painel às 13:56:16 de 03/11/2026. A versão publicada foi conferida no domínio, incluindo checkout e redirecionamento de login.

No tema Meridian, o AutoSSL fica em Segurança. O Git Version Control foi localizado no tema clássico, acessível por “Voltar para o tema clássico do cPanel”.

## Checkout e medição

Os três botões de compra apontam para https://pay.kiwify.com.br/JitQJnm, oferta ativa de R$ 67. São links nativos que funcionam sem JavaScript; com JavaScript, os parâmetros de campanha são preservados. A página permite indexação e inclui canonical, Open Graph, robots.txt e sitemap.xml.

Meta Pixel permanece pendente por decisão do responsável; nenhum rastreador externo foi instalado. A configuração fica em `public/assets/raizes-terra/launch.js`.

## Ativos e desempenho

A identidade e os documentos usam imagens locais. O logo da Kiwify foi vetorizado em paths SVG a partir do arquivo oficial `https://kiwify.com.br/_astro/logo.0cuMVBav.png`, com cor adaptada à paleta da Raízes. O SVG não contém imagem raster embutida. A imagem inicial usa AVIF responsivo com fallback WebP. Manrope foi reduzida ao conjunto latino e convertida em WOFF2. Imagens abaixo da primeira dobra são carregadas sob demanda; animações respeitam movimento reduzido e pausam fora da tela.

## Validação de lançamento

Revisão em 320, 390, 768 e 1440 px: sem overflow horizontal, imagens quebradas ou erros JavaScript. Três CTAs verificados, com e sem JavaScript, e atribuição de campanha preservada. Movimento reduzido, troca automática de identidade e repetição da animação 97 → 67 conferidos. HTML público entregue com Brotli/gzip e cache separado para fontes/imagens. Nenhuma compra real foi efetuada nos testes.

## Cloudflare Pages (migração concluída em 06/11/2026)

A branch `producao-cloudflare` adapta a versão `4c54ed0` do GitHub para o projeto `beatriz-lp-raizes`. A origem é `public/`; não há build de framework. Execute `python3 deploy/build-cloudflare.py` e publique o ZIP gerado em Cloudflare Pages por Direct Upload. A pasta `kiwify/`, os arquivos ocultos e a configuração Apache `.htaccess` não entram no pacote.

A integração automática GitHub → Cloudflare não foi conectada. Um push neste repositório sozinho não publica o site. Direct Upload usa o painel Cloudflare ou Wrangler já autorizado; nunca publique a raiz inteira do repositório.

`_headers` mantém os cabeçalhos de segurança e revalidação; `404.html` impede que URLs inexistentes virem uma falsa página inicial. O Worker é acionado somente em `/login` e `/login/`, retorna o mesmo 302 da hospedagem antiga e descarta a query, encaminhando para `https://alunos.beatrizjardim.com.br/login`. Os demais arquivos são estáticos. Checkout, preços, conteúdo comercial e parâmetros de campanha não foram alterados.

O domínio de prévia é https://beatriz-lp-raizes.pages.dev/. Em 06/11/2026, na GoDaddy, somente `raizes` foi alterado de A `107.150.167.230` para CNAME `beatriz-lp-raizes.pages.dev`, mantendo o TTL de 600 segundos. O domínio está ativo, com SSL habilitado no painel Cloudflare e HTTPS validado publicamente às 17:28 UTC. O servidor de produção responde como Cloudflare. Não alterar nameservers, MX, `mail`, `alunos`, Florescer ou o domínio principal como parte desta migração.

### Verificações da migração

- Deployment de produção: `22a17bf2-67d4-45b6-94f7-40bc849f71d9`.
- 183 de 183 arquivos estáticos conferidos byte a byte, tanto na prévia quanto no domínio oficial.
- HTTP redireciona para HTTPS. `/login` e `/login/` retornam 302 para a área de membros, descartando parâmetros de consulta. A tela pública de login Kiwify abriu corretamente; não houve autenticação de aluno.
- URL inexistente, `/_worker.js`, `/_headers` e `/kiwify/` retornam 404.
- JavaScript e Worker passaram nas verificações de sintaxe, o pacote ZIP passou na verificação de integridade e `git diff --check` não apontou problemas.
- No navegador desktop, imagens carregaram, a troca de identidade funcionou e não foram observados erros de console nem overflow horizontal. A revisão responsiva de lançamento acima é histórica; não foi repetida nesta migração.
- Os três CTAs preservam parâmetros de campanha. O checkout abriu com a oferta de R$ 67 à vista; nenhuma compra, preenchimento de formulário ou aceite de termos foi realizado.
- Nameservers, MX, mail, alunos/Kiwify, Florescer e domínio principal não foram alterados. A migração de email permanece independente deste trabalho.

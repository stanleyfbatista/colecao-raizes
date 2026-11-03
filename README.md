# Coleção Raízes — página de venda

Página estática de Beatriz Jardim, publicada em https://raizes.beatrizjardim.com.br/.

## Publicação

Os arquivos públicos estão em `public/`. Não há etapa de build. O cPanel usa Git Version Control: Update from Remote, depois Deploy HEAD Commit. A configuração `.cpanel.yml` executa `deploy/deploy.sh`, que publica exclusivamente na pasta do subdomínio e guarda backup das versões anteriores fora da raiz pública.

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

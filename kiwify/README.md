# Tema web da Coleção Raízes na Kiwify

Cópia editável do tema publicado em 03/11/2026 em https://alunos.beatrizjardim.com.br/.

## Atualização

O tema é aplicado no editor de código nativo da Kiwify. Esta pasta não é publicada pelo deploy do cPanel; o script de deploy continua usando apenas `public/`. Conteúdos, alunos e permissões permanecem na Kiwify. Nenhum link de entrega dos materiais está incluído aqui.

- `theme/sections/modules.liquid`: catálogo vertical, CSS incorporado e vitrine dos complementos.
- `theme/snippets/cards-item.liquid`: cartões com links e condições nativas de acesso.
- `theme/templates/index.json`: configuração da página inicial.
- `theme/assets/catalog.css` e `theme/snippets/products.liquid`: fontes isoladas das partes já incorporadas em `modules.liquid`; atualizar ambas as cópias ao editar.
- Os demais arquivos preservam o banner, o login e a navegação personalizados anteriormente. `library.css` é o layout anterior, mantido como referência.

## Oferta e acessos

| Produto | Preço | Checkout |
| --- | --- | --- |
| Coleção Raízes | R$ 67 | https://pay.kiwify.com.br/JitQJnm |
| 60 Mensagens Prontas | R$ 27 | https://pay.kiwify.com.br/hAfPyjA |
| Raízes na Prática | R$ 47 | https://pay.kiwify.com.br/Oi9YlGK |

A vitrine abre o curso quando o acesso está disponível e não expirou; caso contrário, abre seu checkout. Grupos nativos conferidos: cada produto libera somente seu próprio curso. O checkout principal mostra ambos os order bumps. Nenhuma compra de teste foi realizada.

Florescer na Clínica: https://beatrizjardim.com.br/florescer-na-clinica/. A VSL na página de agradecimento e suas condições promocionais serão definidas na próxima etapa.

## Verificação

Renderização local em 1440, 900, 390 e 320 px, sem imagens quebradas ou transbordamento da página. Tema salvo e recarregado na Kiwify; navegação do catálogo para o módulo dos oito templates conferida. Módulos vazios são ocultados da vitrine sem excluir aulas ou publicar rascunhos. Personalização da página inicial e login para navegador; telas de aula e aplicativo instalado seguem as capacidades nativas da plataforma.

Documentação: https://docs.kiwify.com.br/members-area/key-concepts/theme-architecture

## Banners e capas — revisão de 03/11/2026

Cinco banners em rotação a cada 9 segundos, fade em CSS, pausa acessível e modo de movimento reduzido. Fotos reais de Beatriz; no celular a fotografia fica acima do texto. Sem o botão Explorar a coleção. Capas atualizadas: retrato em Comece aqui, cinco templates em perspectiva, mockup de WhatsApp nas mensagens e foto da Bia em tela de aula no Raízes na Prática. Planilhas e capa do Florescer preservadas.

As fotografias e o mockup são servidos por `public/assets/kiwify/`; publicar esses arquivos no cPanel antes de salvar o tema. A composição de aula usa um retrato, não uma captura de vídeo. O WhatsApp é uma ilustração criada com ImageGen, com mensagens fictícias administrativas.

### Compatibilidade e entrega das imagens

A Kiwify não renderiza controles `input`/`label` arbitrários no tema. Pausar/continuar usa links para âncoras locais e CSS `:target`, conferidos na área publicada. A hospedagem interrompeu conexões de imagens durante a verificação; o tema usa a cópia pública imutável do commit `757844b71157d112a9636fc30ddd2fc304d3dbc9` em `raw.githubusercontent.com/stanleyfbatista/colecao-raizes/.../public/assets/`. Os mesmos arquivos permanecem versionados e publicados no cPanel. Não há alteração de downloads ou permissões.

## Player, conversa e bordas dos banners


03/11/2026: banner limitado a 1440 px, com cantos de 24 px no desktop e 18 px no celular. A capa das 60 mensagens usa um painel de conversa desenhado em HTML/CSS, com exemplos administrativos de primeiro contato, confirmação e reagendamento; substitui o mockup de aparelho gerado anteriormente. São exemplos de uso, sem dados de pacientes.

Raízes na Prática mantém a fotografia real da Beatriz, centralizada e com a cabeça inteira, dentro de um player ilustrativo. A barra percorre a tela em um ciclo de 18 segundos e fica estática quando o usuário solicita movimento reduzido. Não se trata de uma aula reproduzida: a capa continua levando ao curso ou checkout conforme o acesso nativo.

Alterações incorporadas em `sections/banner.liquid` e `sections/modules.liquid`; fontes da vitrine em `snippets/products.liquid` e `assets/catalog.css`.

Prévia Liquid conferida em 2056, 1440, 900, 390 e 320 px: imagens carregadas, sem transbordamento horizontal da página e sem corte interno das mensagens. A largura das capas móveis foi limitada à coluna para impedir sobreposição entre cartões. Progresso animado e modo de movimento reduzido verificados no navegador.

O editor rejeitou a primeira tentativa desta revisão por tamanho de `sections/modules.liquid`. Estilos de composições aposentadas e espaços/comentários repetidos foram removidos; o arquivo passou de 29.575 para 24.474 bytes, preservando a renderização conferida.

A renderização nativa adiciona elementos intermediários às imagens/ícones; os seletores do player e cabeçalho da conversa usam descendentes/classes específicas, em vez de depender de filhos diretos.

Versão final salva na Kiwify e conferida visualmente, após recarregar `https://alunos.beatrizjardim.com.br/`: banner arredondado, três mensagens completas e fotografia centralizada no player. O editor confirmou Salvar desabilitado após a gravação.

## Alinhamento central — 03/11/2026

Preparado localmente; **ainda não aplicado na Kiwify**, pois o controle do navegador ficou indisponível.

Cabeçalho, banner, acervo e continuação usam uma largura comum de até 1.312 px. Margens: 32 px no desktop e 20 px no celular; o dock móvel acompanha as mesmas laterais. O espaço da barra de rolagem é reservado dos dois lados para impedir deslocamento entre cabeçalho e conteúdo.

A fonte é `theme/assets/content-frame.css`, incorporada ao fim do estilo em `theme/sections/banner.liquid`. Para aplicar este ajuste ao Raízes basta substituir **sections/banner.liquid**; não foi necessário mexer no cadastro, catálogo, login, permissões ou no CSS global. Backup: `backups/2026-11-04-pre-alinhamento/theme/`.

Prévia atual: `preview/catalog.html`. O tema do Florescer segue no repositório separado `florescer-na-clinica/kiwify/`, com banners e capas próprios. A validação final na Kiwify permanece pendente.

# VISUAL IDENTITY — FII Manager

> *"A precisão de um terminal de trader, com a calma de uma planilha bem feita."*

---

## Technical Stack

- **Tailwind CSS** para toda a estilização (NUNCA criar arquivos .css separados)
- **shadcn/ui** como base de componentes, customizado via className
- **Lucide Icons** (com uso cirúrgico — não soltos por todo lado)
- Todos os valores visuais definidos como **SEMANTIC TOKENS** no `tailwind.config`
- NUNCA usar valores hardcoded em código — sempre semantic tokens
- NUNCA usar cores/radius/shadows default do Tailwind — apenas tokens deste documento
- A IA implementadora é RESPONSÁVEL por criar SVGs originais e composições visuais únicas baseadas nas descrições abaixo — NÃO usar decoração genérica (blobs, dot grids, particles) como substituto
- A paleta usa UMA cor de marca forte + neutros. NÃO criar arco-íris de categorias. A identidade é uma cor só.

---

## Required Setup (instalar antes de buildar)

### Bibliotecas adicionais

| Lib | Propósito | Install |
|---|---|---|
| `framer-motion` | Animações de entrada e micro-interações | `npm i framer-motion` |
| `clsx` + `tailwind-merge` | Composição de classes condicionais | `npm i clsx tailwind-merge` |

### Assets externos

**Nenhum necessário.** Todos os conceitos visuais são implementáveis em SVG inline puro.

---

## The Soul of the App

O FII Manager é a ferramenta de um investidor que **sabe o que quer** — não um app de banco frio, nem um app de trading ansioso. É o equivalente digital de um caderno Moleskine de analista: denso em dados, mas organizado com calma. Cada tela respira **controle**: você sempre sabe onde está, onde estão seus dados, e o que cada número significa. A identidade visual evoca **tijolo sobre tijolo** — construção paciente, sólida, silenciosa.

---

## Referências e Princípios

- **Nubank (onboarding + clareza):** Fluxos em 2-3 passos, linguagem sem jargão, hierarquia clara de informação → Princípio: *"toda ação primária cabe em 1 modal central"* → Aplicação: adicionar transação = 4 campos, 1 botão. Sem sidebar escondida, sem labirinto.
- **C6 Bank (densidade amigável):** Cards com métricas empilhadas e agrupadas por contexto, tipografia grande nos números e pequena nos labels → Princípio: *"contraste de tamanho comunica hierarquia"* → Aplicação: números sempre em peso 500-600 e tamanho 2xl-3xl, labels em 10-11px uppercase tracking-wide.
- **TradingView (densidade técnica):** Tabelas com sticky header, filtros inline, sparklines, cores semânticas apenas para dado funcional → Princípio: *"cor nunca decora, cor sempre informa"* → Aplicação: verde/vermelho só aparecem em lucro/prejuízo. Nunca em ícones decorativos.
- **Notion/Linear (calma tipográfica):** Uso de mono para tickers e códigos, sistema de espaçamento generoso mas com densidade onde importa → Princípio: *"mono para o que é técnico, sans para o que é humano"* → Aplicação: HGLG11 sempre em `JetBrains Mono`. "Renda Fixa" em IBM Plex Sans.

---

## Identity Decisions

### STRUCTURE

#### Navegação

**O que:** Top bar fixa + tabs de seção. Sem sidebar.

**Por que:** Você disse que valoriza encontrar dados com facilidade. Sidebar escondida = fricção. Top bar com busca global sempre visível = resposta em 1 clique.

**Como:**
- Header fixo (altura 64px) com: logo "FII Manager" à esquerda, **busca global por ticker centralizada e sempre visível**, perfil/notif à direita.
- Logo é um pequeno ícone SVG de **3 tijolos empilhados em wireframe** ao lado do wordmark "FII Manager" em IBM Plex Sans Medium.
- Abaixo do header, **tabs de seção horizontais** com underline animado: `Carteira` | `Histórico` | `Dividendos` | `Análises`. Tab ativa = underline 2px cor de marca.
- FAB (Floating Action Button) verde-azeitona **sempre visível no canto inferior direito** com ícone `+` e label "Nova transação" em tooltip. Este é o caminho mais curto para a ação principal.

**Nunca:** sidebar colapsável, menu hambúrguer, breadcrumbs em 4 níveis.

#### Layout

**O que:** Densidade alta mas respirada. Grid 12 colunas. Cards com altura natural (não esticados artificialmente).

**Por que:** Investidor experiente quer ver muita informação sem rolar 5 telas. Mas densidade ≠ aperto. Espaçamento generoso entre seções, compacto dentro de tabelas.

**Como:**
- Container max-width 1440px, padding lateral 32px em desktop.
- Grid de 12 colunas com gap 24px.
- Cards principais: `radius-card` (16px), `shadow-card` (sutil, sombra bege), `p-6`.
- Tabelas densas: `p-3` por linha, fonte 13px, sem hover-row colorido (apenas mudança sutil de fundo `surface-hover`).
- Separação entre seções: `space-y-8` ou `space-y-12`.

**Nunca:** cards vazios gigantes, espaçamento excessivo, dashboards com 50% de área morta.

#### Hierarquia de informação

**O que:** Os 3 números mais importantes (Patrimônio total, Lucro/Prejuízo do mês, % rentabilidade) ficam no topo, em cards grandes com tipografia 3xl. Depois, métricas secundárias em grid 2x3. Depois, tabelas.

**Por que:** Usuário experiente entra no app querendo **uma resposta rápida**: "quanto eu tenho, quanto rendeu, como está". Não quer descobrir.

**Como:**
- **Topo:** 3 cards KPI grandes lado a lado (Patrimônio, Resultado, Rentabilidade %). Cada um com label em uppercase tracking-wide, número em IBM Plex Sans SemiBold 3xl, delta em mono 13px (▲ +R$ 1.234 ou ▼ -R$ 567).
- **Meio:** 2x3 grid de cards secundários (Total investido, Posições, Proventos do mês, Diversificação, etc).
- **Abaixo:** tabela de posições + gráfico de evolução.
- **Fundo:** timeline de últimas transações.

**Nunca:** todos os cards do mesmo tamanho, ordem aleatória de métricas, sem distinção visual do que é principal vs. secundário.

#### Apresentação de dados

**O que:** Tabelas densas com sticky header + filtros inline. Sparklines em ativos individuais. Cards de KPI com mini-gráficos de linha.

**Por que:** Você disse "riquezas de informações e facilidade para encontrar algum dado". Tabela densa bem feita = informação em 1 scroll.

**Como:**
- Sticky header com nome da coluna, fonte 11px uppercase tracking-wide `text-muted`.
- Hover em row: `bg-surface-hover` (cinza-quente muito sutil).
- Coluna "Variação" tem mini-sparkline de 60x16px (SVG inline) + percentual.
- Coluna "Tipo" tem chip pequeno (Tijolo/Papel/FOF/Hedge) com ícone Lucide + label curto.
- Filtros no topo da tabela: dropdown para tipo, range para % variação, input para busca por ticker.
- Sem botão "Exportar" no header da tabela — fica em menu kebab.

**Nunca:** tabela com 5 linhas por página sem scroll, paginação forçada, gráficos que escondem dados.

---

### LANGUAGE

#### Tipografia

**O que:** Sistema de 3 fontes com papéis claros.

- **IBM Plex Sans** — headlines, números, labels, body. Fontes: Regular 400, Medium 500, SemiBold 600.
- **JetBrains Mono** — tickers (HGLG11), valores monetários grandes, deltas, IDs. Fontes: Regular 400, Medium 500.
- **NÃO** Inter. **NÃO** Geist. **NÃO** Roboto.

**Por que:** Plex tem personalidade técnica-editorial (foi feita pela IBM para comunicar dados com seriedade). Mono para tickers reforça a ideia de "isso é um código de ativo, não texto solto" — uma decisão de design, não preguiça.

**Como:**
- Headline H1: IBM Plex Sans SemiBold 32px `tracking-tight` (-0.02em)
- Headline H2: IBM Plex Sans SemiBold 24px `tracking-tight`
- KPI número: IBM Plex Sans SemiBold 30px (ou mono para valores monetários)
- Body: IBM Plex Sans Regular 14px `leading-relaxed` (1.625)
- Label uppercase: IBM Plex Sans Medium 11px `tracking-wider` (0.08em) uppercase `text-muted`
- Ticker: JetBrains Mono Medium 13px
- Valor monetário grande: JetBrains Mono Medium 24-30px
- Delta/variação: JetBrains Mono Regular 12px com seta (▲/▼)

**Nunca:** tudo na mesma fonte, Inter como padrão preguiçoso, mono para body text.

#### Cores como sistema (ONE COLOR RULE)

**O que:** UMA cor de marca forte (verde-azeitona) + escala neutra quente + 3 cores funcionais (lucro, prejuízo, alerta).

**Por que:** Você não quer parecer dashboard genérico de IA (que adora arco-íris de categorias). Identidade forte = 1 cor + neutros.

**Como:**
- Verde-azeitona `#3D5A3D` aparece em: logo, botão primário, FAB, tab ativa, link, ícone ativo, badge "novo", gráfico de linha principal, sparkline de variação positiva.
- Neutros quentes (off-white/bege) para TUDO o mais. Texto, cards, bordas, backgrounds.
- Verde-floresta `#1B5E3A` APENAS em: número positivo de lucro, badge "alta", variação +%.
- Vermelho-tijolo `#A03030` APENAS em: número negativo de prejuízo, badge "baixa", variação -%.
- Dourado-fosco `#8A7A60` APENAS em: proventos/dividendos (a "chuva de ouro"), badges neutras.
- Cinza-médio `#6B6358` para texto secundário, ícones inativos.

**Nunca:** 5 cores para 5 categorias de FII (Tijolo=azul, Papel=verde, etc). Todas as categorias usam a mesma cor de marca, diferenciadas por ícone + label.

#### Geometria

**O que:** Cantos arredondados médios (16px em cards, 8px em botões, 6px em inputs/chips). Linhas finas (1px) e sólidas. Sem bordas duplas ou efeitos pesados.

**Por que:** Suficientemente moderno para 2025, suficientemente sóbrio para planilha financeira séria.

**Como:**
- Cards: `radius-card` (16px)
- Botões: `radius-button` (8px)
- Inputs/chips/badges: `radius-input` (6px)
- Avatares/logo: `radius-full` (9999px)
- Bordas: 1px sólido `border-default` (`#E8E2D6`)
- Divisores em tabelas: 1px `border-subtle` (`#F0EBE0`)

**Nunca:** `rounded-md` (6px) ou `rounded-lg` (8px) default, sombras pretas duras, gradientes em bordas.

#### Profundidade

**O que:** Sombras sutis e quentes (não pretas puras). Sombra principal é bege-acinzentada em vez de preto puro. Sem glassmorphism.

**Por que:** Você quer "calma de planilha". Glassmorfismo e sombras dramáticas = barulho visual. Sombra bege = presença física discreta.

**Como:**
- `shadow-card`: `0 1px 2px rgba(58, 50, 40, 0.04), 0 4px 12px rgba(58, 50, 40, 0.04)` (sombra bege-acinzentada bem sutil)
- `shadow-hover`: `0 4px 8px rgba(58, 50, 40, 0.06), 0 12px 24px rgba(58, 50, 40, 0.06)` (em hover de cards clicáveis)
- `shadow-float`: `0 8px 16px rgba(58, 50, 40, 0.08), 0 24px 48px rgba(58, 50, 40, 0.08)` (modais, dropdowns, FAB)
- Sem backdrop-blur. Sem opacidade em backgrounds (apenas em badges de cor de marca com `accent-subtle`).

**Nunca:** `shadow-md` (preto padrão do Tailwind), `shadow-2xl` dramática, glow neon em hover.

#### Iconografia

**O que:** Lucide Icons em 2 pesos: outline (16px) para contexto, e "filled" com fundo circular (24px) para ações primárias.

**Por que:** Outline 16px para listas e tabelas = informação sem peso. Filled 24px com fundo = ação clara. Diferenciação de papéis sem clichê.

**Como:**
- Outline 16px `text-muted` em: listas, side info, breadcrumbs, tabs inativas, labels.
- Outline 20px `text-secondary` em: botões secundários, ícones de coluna de tabela.
- Filled 24px com fundo `accent-subtle` (verde-azeitona 12% opacidade) em: FAB, ações primárias, ícones de KPI.
- Ícones específicos do domínio:
  - Tijolo: `Building2` (Lucide) ou SVG customizado de tijolo
  - Papel: `FileText`
  - FOF: `Layers`
  - Hedge: `Shield`
  - Provento: `Coins` ou SVG de gota d'água dourada
  - Compra: seta para baixo em círculo verde
  - Venda: seta para cima em círculo vermelho

**Nunca:** emojis, ícones 3D, ícones coloridos decorativos, ícones soltos em card que não pedem.

---

### VISUAL RICHNESS ← MANDATORY

#### Ambient Texture

**O que:** Padrão sutil de "planta baixa" (blueprint) em SVG, no fundo do app inteiro.

**Temática:** FIIs são investimentos em imóveis. A planta baixa conecta visualmente a interface ao conceito de "construção, espaço, propriedade".

**Tratamento:**
- SVG repetível (background-image ou pseudo-elemento) com linhas finas formando retângulos sobrepostos, evocando cômodos de uma planta arquitetônica.
- Cor: `border-default` (`#E8E2D6`) com 40% opacidade adicional = tom final `#F4EFE5` quase imperceptível.
- Tamanho do tile: 240x240px.
- Fixo no scroll (não move).
- Visível apenas em áreas vazias (não em cima de cards), através de z-index -10 e áreas de respiro.

**Nunca:** gradientes coloridos de fundo, blobs azuis/roxos, patterns geométricos "tech" (círculos, triângulos), noise/grain. O padrão é temático e silencioso.

#### Visual Concepts by Component

##### 1. Card "Patrimônio Total" (KPI principal)

**Representa:** Sua torre de tijolos construída tijolo a tijolo. Cada R$ 1.000 = 1 tijolo. Patrimônio = quantos tijolos você empilhou.

**Metáfora visual:** Pilha sutil de tijolos em wireframe na lateral direita do card.

**Cena detalhada:**
- Lado direito do card (ocupando ~30% da largura), uma pilha vertical de pequenos retângulos (tijolos) em SVG.
- Cada tijolo: 32x14px, borda 1px `accent-primary` (verde-azeitona), fundo transparente, raio 2px.
- Tijolos empilhados com gap de 2px. Altura total da pilha: ~120px (~8 tijolos visíveis).
- À esquerda de cada tijolo, em texto micro (9px `text-muted`), o valor correspondente: "1k", "2k", "3k"...
- Alguns tijolos (3-4 no topo da pilha) têm preenchimento `accent-subtle` (verde-azeitona 20% opacidade) para indicar "estes são reais, estes você construiu".
- O restante (abaixo) fica em outline apenas — "espaço para crescer".
- A pilha nunca "transborda" do card. Se o patrimônio é muito alto, os tijolos preenchidos se multiplicam (até preencher 100% da pilha), com um pequeno "+N" no topo indicando quantos a mais.

**Viabilidade:** PURE CODE (SVG inline).

**Alternativa simplificada:** Se a pilha ficar complexa em mobile, substituir por uma fileira horizontal de tijolos pequenos (1 linha) com a mesma semântica.

---

##### 2. Card "Distribuição por Tipo de FII"

**Representa:** Os "andares" do seu portfólio. Cada tipo de FII (Tijolo/Papel/FOF/Hedge) é um andar do "prédio" da sua carteira. Andar maior = maior exposição.

**Metáfora visual:** Pequeno prédio em SVG, dividido em andares de tamanhos proporcionais.

**Cena detalhada:**
- SVG no centro-esquerda do card, ~140x160px.
- Prédio visto de frente: retângulo externo com borda 1.5px `text-primary` (`#1A1814`), 100% filled `surface-card`.
- Dividido horizontalmente em 4 andares (cada andar = um tipo de FII).
- Altura de cada andar = proporcional ao % da carteira. Se Tijolo=60%, o andar de Tijolo ocupa 60% da altura.
- Cada andar tem:
  - **Janelas** (2-3 fileiras de 4 quadradinhos 6x6px com 2px gap) na cor `text-muted` (`#A39A8E`).
  - **Label à direita** com ícone (Building2, FileText, Layers, Shield) + nome do tipo + %.
  - **Tijolo de destaque** na cor de marca (1 quadrado 8x8px `accent-primary`) em uma das janelas do andar mais relevante.
- Telhado: triângulo simples com mesma borda, sem preenchimento.
- À direita do prédio, lista vertical com cada tipo: ícone, label, %, valor em R$.

**Viabilidade:** PURE CODE (SVG inline + HTML para labels).

**Alternativa simplificada:** Se o prédio parecer "engraçado" demais, substituir por um **trevo de 4 folhas** (cada folha = um tipo de FII, área proporcional ao %), mas o prédio conecta mais com o tema.

---

##### 3. Card "Top Performers" (Melhores do Mês)

**Representa:** Ranking, podium, os "campeões" do mês.

**Metáfora visual:** Pódio de 3 colunas (1º, 2º, 3º lugar) com troféus/coroas minimalistas.

**Cena detalhada:**
- 3 colunas verticais de larguras iguais, alturas diferentes:
  - 1º lugar: coluna 80px altura, com **coroa minimalista** (SVG: 5 pontas triangulares em arco, 24x16px, cor `accent-primary`).
  - 2º lugar: coluna 60px altura, com **estrela simples** (SVG path de estrela de 5 pontas, 20x20px, cor `text-secondary`).
  - 3º lugar: coluna 40px altura, com **medalha de bronze** (SVG: círculo 16px com 1px `border-default` e "3" no centro em mono 10px).
- Abaixo de cada coluna, em texto 11px `text-muted` uppercase, a posição ("1º", "2º", "3º").
- Ao lado de cada coluna, o ticker do FII (mono 13px Medium) e a variação % (mono 12px `status-success`).
- Background do card: nenhuma textura, limpo.
- Base do pódio: linha horizontal 1px `border-default` unindo as 3 colunas.

**Viabilidade:** PURE CODE (SVG inline para coroa/estrela/medalha, HTML para textos).

**Alternativa simplificada:** Barras horizontais de ranking (sem o pódio) se a estética de pódio parecer infantil.

---

##### 4. Card "Histórico de Transações" (Timeline)

**Representa:** Fluxo do tempo, sequência de decisões de compra e venda. Cada nó = uma decisão.

**Metáfora visual:** Timeline vertical com nós circulares (compra = cheio cor de marca, venda = vazado).

**Cena detalhada:**
- Lista vertical de transações.
- À esquerda de cada item: linha vertical 1px `border-default` ligando todos os nós.
- Sobre a linha, em cada item: **nó circular 12px diâmetro**:
  - **Compra:** preenchido `accent-primary` (verde-azeitona) com borda 2px `surface-card` (recorte na linha).
  - **Venda:** apenas borda 2px `status-error` (vermelho-tijolo), fundo `surface-card`, vazado.
  - **Provento recebido:** losango (diamante) 12px `accent-tertiary` (dourado-fosco).
- À direita do nó:
  - **Linha 1:** ticker (mono 13px Medium) + tipo (chip pequeno).
  - **Linha 2:** data (IBM Plex Sans 12px `text-muted`) + quantidade (mono 12px `text-secondary`).
  - **Linha 3:** preço unitário (mono 12px) + total (mono 13px Medium `text-primary`).
- Filtros no topo do card: dropdown de ano (2024, 2025, 2026), input de busca por ticker, tabs "Todas | Compras | Vendas | Proventos".
- Sem background no card (timeline "flutua" sobre `surface-card` limpo).

**Viabilidade:** PURE CODE (CSS para linha vertical, HTML/CSS para nós).

**Alternativa simplificada:** Lista tabular simples (sem linha do tempo) se a densidade for prioridade absoluta.

---

##### 5. Card "Proventos / Dividendos" (Receita Passiva)

**Representa:** Chuva de renda passiva caindo sobre sua carteira. Cada gota = um dividendo recebido.

**Metáfora visual:** Pequenas formas de gota/moeda caindo do topo do card em ângulo.

**Cena detalhada:**
- Topo do card: 5-7 formas de "gota-moeda" caindo em ângulo (15-20° da vertical), alturas e opacidades variadas.
- Cada gota: SVG gota d'água (path: círculo + ponta) 10-16px, cor `accent-tertiary` (dourado-fosco `#8A7A60`).
- Gotas em alturas diferentes (umas já "caíram" mais que outras), com motion sutil de queda infinita (animação framer-motion: `y: [0, 4, 0]` em 3-5s loop, com stagger).
- Embaixo das gotas: o valor total recebido no mês (mono 28px Medium `text-primary`) e "esse mês" em label uppercase 11px `text-muted`.
- À direita: comparação com mês anterior (▲ +12% ou ▼ -3%) em mono 12px.
- Background do card: limpo, com as gotas sendo o único elemento visual "vivo".
- Sugestão de micro-interação: ao passar o mouse, as gotas "aceleram" brevemente.

**Viabilidade:** PURE CODE (SVG + framer-motion).

**Alternativa simplificada:** Ícone estático de `Coins` em destaque no canto se a animação parecer distrativa para um investidor focado.

---

##### 6. Card "Evolução Patrimonial" (Gráfico)

**Representa:** A curva do seu patrimônio ao longo do tempo. A história do seu crescimento.

**Metáfora visual:** Gráfico de linha/área, com a área sob a curva em `accent-subtle`, e a linha em `accent-primary`.

**Cena detalhada:**
- SVG de linha 100% largura do card, altura 180px.
- Linha: 2px `accent-primary`, suavizada (curve).
- Área sob a linha: preenchimento `accent-subtle` (verde-azeitona 12% opacidade), com gradient vertical para 0% no eixo X.
- Eixo X: labels de meses (Jan, Fev, Mar...) em IBM Plex Sans 10px `text-muted`.
- Eixo Y: omitido (não compete com a linha).
- Ponto atual: círculo 6px `accent-primary` com borda 2px `surface-card` e tooltip no hover.
- Grid horizontal: 3 linhas tracejadas muito sutis (`#F0EBE0` 1px dashed) para referência.
- Controles no canto superior direito do card: tabs `1M | 3M | 6M | 1A | Tudo`. Tab ativa = fundo `accent-subtle` + texto `accent-primary`.
- Sem botões de "exportar" ou "configurar" — minimalismo.

**Viabilidade:** PURE CODE (SVG inline, animação com framer-motion no resize de tabs).

**Alternativa simplificada:** Se SVG ficar muito verboso, usar uma lib leve como `recharts` mas mantendo o estilo.

---

##### 7. Estado Vazio ("Adicione sua primeira compra")

**Representa:** O início. O primeiro tijolo. A primeira semente.

**Metáfora visual:** Uma planta/semente brotando de um vaso minimalista, com o texto "Plante seu primeiro tijolo".

**Cena detalhada:**
- Centro do estado vazio: SVG de um vaso (trapézio invertido 60x40px, borda 1.5px `text-primary`, sem preenchimento) com uma **planta brotando**:
  - 1 caule vertical 2px `accent-primary`, 50px altura.
  - 2 folhas (paths ovais, uma à esquerda uma à direita, ~24x12px cada, `accent-subtle` preenchimento, borda 1px `accent-primary`).
  - 1 botão (círculo 8px `accent-primary`) no topo do caule — o "novo crescimento".
- Acima do vaso: nada (deixa o vaso "respirar").
- Abaixo do SVG: headline H3 "Plante seu primeiro tijolo" (IBM Plex Sans SemiBold 18px `text-primary`).
- Sub: "Adicione sua primeira compra de FII e comece a acompanhar a construção da sua renda passiva." (IBM Plex Sans Regular 14px `text-secondary`).
- Botão: `+ Adicionar primeira compra` em `accent-primary` com texto branco.
- Ao lado: link secundário "Importar transações de planilha" em `accent-primary` underline.
- Background: o padrão de planta-baixa do ambient texture é mais visível aqui (sem cards por cima, dando destaque).

**Viabilidade:** PURE CODE (SVG inline).

**Alternativa simplificada:** Se parecer "fofo demais", trocar por uma **pilha vazia de tijolos** (3 outlines, sem preenchimento, com seta apontando para a primeira posição).

---

##### 8. Modal "Adicionar Transação" (Ação Primária)

**Representa:** O gesto de construir. Adicionar tijolo por tijolo.

**Metáfora visual:** O modal é um **pequeno "bloco"** flutuante sobre a interface, com sombra forte. Dentro dele, campos limpos em layout vertical.

**Cena detalhada:**
- Modal central, largura 480px, fundo `surface-card`, `radius-card` (16px), `shadow-float`.
- Header do modal: título "Nova transação" (IBM Plex Sans SemiBold 18px) + botão `X` de fechar.
- Subtítulo: "Compra ou venda de FIIs. Os dados são salvos na sua carteira local." (12px `text-muted`).
- 4 campos em sequência:
  1. **Tipo de operação:** Toggle segmentado "Compra | Venda" (fundo do selecionado `accent-subtle`, texto `accent-primary`, não selecionado `text-secondary`).
  2. **Ticker:** Input grande (IBM Plex Sans 16px Medium) com placeholder "HGLG11" + dropdown de autocomplete com FIIs populares (HGLG11, MXRF11, XPML11, etc).
  3. **Quantidade:** Input numérico (mono 16px) com label "cotas".
  4. **Preço unitário:** Input numérico (mono 16px) com label "R$ por cota".
- 1 campo opcional colapsável: "Data da transação" (default = hoje, pode editar).
- Footer do modal:
  - À esquerda: preview em tempo real "Total: R$ 1.234,56" (mono 14px Medium).
  - À direita: botão secundário "Cancelar" + botão primário "Salvar transação" (preenchido `accent-primary` texto branco).
- O modal tem **micro-animação de entrada**: fade + scale de 0.96 para 1.0, 200ms ease-out (framer-motion).
- Foco: ao abrir, foco vai direto para o campo "Ticker". Tab navega linearmente.

**Viabilidade:** PURE CODE.

**Nunca:** modal gigante, wizard de 5 passos, campos de data/hora, dropdowns aninhados.

---

## Design Tokens

### Colors — Backgrounds

| Token | Value | Uso |
|---|---|---|
| `surface-page` | `#FAF7F2` | Fundo principal (off-white quente, "papel cru") |
| `surface-card` | `#FFFFFF` | Cards, modal, inputs |
| `surface-elevated` | `#FFFFFF` | Elementos elevados (com sombra) |
| `surface-hover` | `#F5F1E8` | Hover sutil em rows de tabela, list items |

### Colors — Text

| Token | Value | Uso |
|---|---|---|
| `text-primary` | `#1A1814` | Headings, números, texto principal (preto-tinta, não preto puro) |
| `text-secondary` | `#6B6358` | Texto de apoio, labels |
| `text-muted` | `#A39A8E` | Hints, placeholders, labels uppercase |
| `text-inverse` | `#FFFFFF` | Texto sobre fundo de marca |

### Colors — Accent (ONE COLOR ONLY)

| Token | Value | Uso |
|---|---|---|
| `accent-primary` | `#3D5A3D` | Verde-azeitona: logo, botões primários, FAB, tab ativa, link, ícone ativo, gráfico principal, sparklines positivas |
| `accent-hover` | `#2F4A2F` | Hover do `accent-primary` (mais escuro) |
| `accent-subtle` | `rgba(61, 90, 61, 0.12)` | Background translúcido: badge backgrounds, hover tints, áreas de gráficos, tab ativa fill, ícone-foreground |

### Colors — Status (APENAS para feedback funcional, NUNCA decorativas)

| Token | Value | Uso |
|---|---|---|
| `status-success` | `#1B5E3A` | Verde-floresta: lucro, variação +, badges de alta |
| `status-error` | `#A03030` | Vermelho-tijolo: prejuízo, variação -, badges de baixa |
| `status-warning` | `#8A6E1F` | Amarelo-âmbar: alertas, atenção (usar raramente) |
| `status-tertiary` | `#8A7A60` | Dourado-fosco: proventos, dividendos (categoria especial, não status) |

### Colors — Borders

| Token | Value | Uso |
|---|---|---|
| `border-default` | `#E8E2D6` | Borda padrão de cards, inputs |
| `border-subtle` | `#F0EBE0` | Divisores em tabelas, separadores sutis |
| `border-strong` | `#1A1814` | Borda de elementos importantes (logo, FAB hover) |

### Geometry

| Token | Value | Uso |
|---|---|---|
| `radius-card` | `16px` | Cards principais |
| `radius-button` | `8px` | Botões |
| `radius-input` | `6px` | Inputs, chips, badges |
| `radius-full` | `9999px` | Avatares, FAB circular |

### Shadows

| Token | Value | Uso |
|---|---|---|
| `shadow-card` | `0 1px 2px rgba(58, 50, 40, 0.04), 0 4px 12px rgba(58, 50, 40, 0.04)` | Cards padrão (sombra bege-acinzentada sutil) |
| `shadow-hover` | `0 4px 8px rgba(58, 50, 40, 0.06), 0 12px 24px rgba(58, 50, 40, 0.06)` | Hover em cards clicáveis |
| `shadow-float` | `0 8px 16px rgba(58, 50, 40, 0.08), 0 24px 48px rgba(58, 50, 40, 0.08)` | Modais, dropdowns, FAB |

### Spacing

| Token | Value | Uso |
|---|---|---|
| `space-xs` | `4px` | Micro espaçamento (entre ícone e label) |
| `space-sm` | `8px` | Espaçamento pequeno (dentro de chips) |
| `space-md` | `16px` | Espaçamento padrão (entre seções pequenas) |
| `space-lg` | `24px` | Espaçamento entre cards |
| `space-xl` | `32px` | Espaçamento entre seções principais |
| `space-2xl` | `48px` | Espaçamento grande (topo de página) |
| `space-3xl` | `64px` | Espaçamento hero (entre header e primeira seção) |

### Typography Scale

| Token | fontFamily | size | weight | letterSpacing | lineHeight | Uso |
|---|---|---|---|---|---|---|
| `text-display` | IBM Plex Sans | 32px | 600 | -0.02em | 1.2 | H1 (números de KPI principais) |
| `text-h1` | IBM Plex Sans | 24px | 600 | -0.02em | 1.25 | H2 (títulos de seção) |
| `text-h2` | IBM Plex Sans | 18px | 600 | -0.01em | 1.3 | H3 (títulos de card) |
| `text-body` | IBM Plex Sans | 14px | 400 | 0 | 1.625 | Texto corrido |
| `text-body-sm` | IBM Plex Sans | 13px | 400 | 0 | 1.5 | Texto denso (tabelas) |
| `text-label` | IBM Plex Sans | 11px | 500 | 0.08em | 1.4 | Labels uppercase |
| `text-caption` | IBM Plex Sans | 12px | 400 | 0 | 1.4 | Captions, hints |
| `text-mono-lg` | JetBrains Mono | 28px | 500 | 0 | 1.2 | Valores monetários grandes (KPI) |
| `text-mono` | JetBrains Mono | 13px | 500 | 0 | 1.4 | Tickers, valores em tabela |
| `text-mono-sm` | JetBrains Mono | 12px | 400 | 0 | 1.4 | Deltas, variações |

---

## Shadcn Components — Overrides

| Componente | Override (usando tokens) |
|---|---|
| `<Card>` | `bg-surface-card border border-border-default radius-card shadow-card` |
| `<Button variant="primary">` | `bg-accent-primary text-text-inverse hover:bg-accent-hover radius-button font-medium text-sm` |
| `<Button variant="secondary">` | `bg-surface-card text-text-primary border border-border-default hover:bg-surface-hover radius-button font-medium text-sm` |
| `<Button variant="ghost">` | `text-text-primary hover:bg-surface-hover radius-button font-medium text-sm` |
| `<Badge>` | `bg-accent-subtle text-accent-primary radius-input text-xs font-medium px-2 py-0.5` |
| `<Input>` | `bg-surface-card border border-border-default radius-input text-text-primary placeholder:text-text-muted focus:border-accent-primary focus:ring-2 focus:ring-accent-subtle` |
| `<Tabs>` | Tab ativa: `text-accent-primary border-b-2 border-accent-primary` · Tab inativa: `text-text-secondary hover:text-text-primary` |
| `<Table>` | `border-collapse` · Header: `bg-surface-page text-text-muted text-label uppercase` · Row hover: `bg-surface-hover` · Cell: `text-body-sm` |
| `<Tooltip>` | `bg-text-primary text-text-inverse text-xs px-2 py-1 radius-input` |

---

## Golden Rule

Ao criar qualquer tela ou componente:
1. Siga TODAS as decisões de identidade (estrutura + linguagem + riqueza visual)
2. Use shadcn/ui como base, customizado via className
3. APENAS semantic tokens — nunca valores crus
4. UMA cor de marca para tudo — a interface inteira usa base neutra (off-white quente) + verde-azeitona. Sem outras cores vibrantes
5. Componentes importantes DEVEM ter um CONCEITO VISUAL — uma ilustração/cena SVG original que conte a história do que o componente representa
6. NÃO substitua conceito por decoração genérica — blobs, dot grids e particles são textura ambiente, não identidade
7. A IA implementadora é RESPONSÁVEL por criar SVGs ORIGINAIS e composições visuais baseadas nas descrições de cena
8. **FII Manager é a ferramenta de um investidor que sabe o que quer — denso em dados, organizado com calma, construído tijolo a tijolo.**

---

## Final Test

Coloque a interface ao lado de um dashboard shadcn padrão. A diferença deve ser óbvia em TRÊS níveis:

- **STRUCTURE:** top bar + tabs (não sidebar), densidade alta mas respirada, hierarquia clara de KPIs
- **LANGUAGE:** IBM Plex Sans + JetBrains Mono (não Inter), verde-azeitona único (não arco-íris), off-white quente (não branco puro), sombras bege (não pretas)
- **RICHNESS:** cada card importante tem uma cena conceitual ÚNICA — pilha de tijolos no patrimônio, prédio na distribuição, pódio no top performers, timeline com nós no histórico, gotas de dividendos, planta brotando no estado vazio. Não é decoração genérica, é narrativa visual

Se os cards têm blobs e dot grids mas NÃO têm conceitos visuais únicos, está INCOMPLETO.
Se a interface usa 4+ cores vibrantes em vez de UMA cor de marca + neutros, está ERRADO.
Se os números estão todos no mesmo tamanho de fonte, está GENÉRICO.

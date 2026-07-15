# FII Manager — Design System (Visual DNA)

## 1. Visão geral

FII Manager é um app web para controle total de investimentos em Fundos Imobiliários (FIIs). O público-alvo é o investidor experiente, que quer densidade de dados, precisão e facilidade para encontrar informações — sem parecer um dashboard genérico de IA ou um app bancário tradicional.

Inspiração: o onboarding claro e a fluidez do Nubank / C6 Bank, aplicados a uma interface densa e analítica.

**Modo:** light mode por padrão.
**Tom:** controle, confiança, precisão, leveza.
**Stack do protótipo:** HTML + Tailwind CSS (CDN) + CSS customizado.

---

## 2. Paleta de cores

### Neutros
- **Background base:** `#fafaf9` — quase branco com fundo quente (Stone 50), evita o cinza frio de dashboards genéricos.
- **Superfície (cards):** `#ffffff` branco puro.
- **Texto principal (ink):** `#1c1917` — preto quente suave (Stone 900).
- **Texto secundário:** `#57534e` — Stone 600.
- **Texto muted / terciário:** `#78716c` — Stone 500.
- **Linhas e bordas:** `#e7e5e4` — Stone 200.

### Cor principal (accent)
- **Accent:** `#0f766e` — teal profundo (Teal 700).
- **Accent hover:** `#115e59` — Teal 800.
- **Accent light:** `#ccfbf1` — Teal 100, para focus rings.
- **Accent soft:** `#f0fdfa` — Teal 50, para backgrounds de destaque.

### Estados de resultado
- **Lucro (profit):** `#059669` — Emerald 600.
- **Lucro suave:** `#d1fae5` — Emerald 100.
- **Prejuízo (loss):** `#e11d48` — Rose 600.
- **Prejuízo suave:** `#ffe4e6` — Rose 100.

### Princípios
- Uma única cor de destaque (teal). Sem gradientes, sem neon, sem roxo/azul padrão de dashboard.
- Verde e vermelho/rosa são usados APENAS para variação financeira (lucro/prejuízo), nunca como identidade principal.
- Sombras são quentes, sutis e nunca pretas puras.

---

## 3. Tipografia

### Fontes
- **Sans-serif:** Inter — limpa, moderna, legível em densidade alta.
- **Monoespaçada:** JetBrains Mono — para todos os números, tickers, datas, preços e porcentagens.

### Escala
- **Título de página:** 24–30px, peso 600, tracking tight.
- **Subtítulo / body grande:** 15–16px, peso 400, cor secundária.
- **Números KPIs:** 24–30px, JetBrains Mono, peso 600.
- **Tabela de dados:** 13–14px, JetBrains Mono para valores.
- **Rótulos (labels, headers):** 11–12px, uppercase, tracking 0.08em, cor muted.
- **Microcopy / footer:** 11–12px, cor muted.

### Princípios
- Todo valor monetário, quantidade, data e ticker usa fonte monoespaçada.
- Títulos são sempre sans, nunca mono.
- Contraste mínimo WCAG AA em todos os textos.

---

## 4. Formas e componentes

### Raios de canto
- **Cards e containers:** 16px.
- **Botões:** 10px.
- **Inputs e selects:** 10px.
- **Badges e pills:** 999px (full-rounded).
- **Avatares / mini-ícones de ativo:** 8–10px para quadrados, 50% para círculos.

### Cards
- Fundo branco, borda 1px `#e7e5e4`, sombra sutil.
- Sem glassmorphism. Leitura de dados é prioridade.
- Paddings internos: 20–24px.

### Botões
- **Primary:** fundo accent, texto branco, borda accent, cantos 10px.
- **Secondary:** fundo branco, texto ink, borda line.
- **Ghost:** fundo transparente, texto muted, hover com fundo base.
- Estados `:hover` com translateY(-1px) e troca de cor.
- Estados `:active` com translateY(0).

### Badges
- Profit: fundo verde suave, texto verde.
- Loss: fundo rosa suave, texto rosa.
- Neutral: fundo base, texto muted.
- Sempre fonte monoespaçada e peso 600.

### Tabelas
- Headers em 11px uppercase, cor muted.
- Linhas alternadas sutis via hover.
- Fonte monoespaçada para todos os valores.
- Scroll horizontal em telas pequenas, nunca quebrar layout.
- Totais em linha própria no `tfoot`, com fundo levemente diferente.

### Inputs
- Labels acima do campo, nunca placeholder como label.
- Focus ring 3px na cor accent-light.
- Preço com prefixo "R$" absoluto à esquerda.

---

## 5. Layout e densidade

### Grid
- Container máximo: 1600px.
- Padding horizontal: 16px mobile, 24px tablet, 32px desktop.
- Gap entre cards: 16px.
- Grid responsivo: 1 coluna mobile, 2 colunas tablet, 3–4 colunas desktop.

### Dashboard
- Header sticky com blur, altura 64px.
- KPIs em linha superior (1 coluna mobile, 2 tablet, 4 desktop).
- Distribuição em 2/3 + 1/3 desktop, empilhado mobile.
- Tabela principal ocupa toda a largura, com scroll horizontal em telas pequenas.

### Histórico
- Filtros em cards acima da tabela (ano, ativo, tipo).
- Tabela com paginação simples.

### Nova transação
- Formulário centralizado, max-width 672px.
- Campos em 2 colunas desktop, 1 coluna mobile.
- Card de resumo calculado abaixo dos campos.
- Botões alinhados à direita.

---

## 6. Ícones

Usar ícones SVG inline, estilo line, stroke-width 2, 16px padrão.
Preferir:
- Plus / minus para transações.
- Search para busca.
- Filter para filtros.
- Chevron para navegação e paginação.
- Menu (hamburger) para mobile.

**Não usar emojis** na interface.

---

## 7. Animação e movimento

- Animação de entrada suave: `fadeIn` 0.4s com ease `[0.16, 1, 0.3, 1]`.
- Delay em cascata leve nos cards (0.04s entre cada grupo).
- Hover em linhas de tabela: mudança de cor de fundo.
- Hover em botões: levantar 1px.
- Botões ativos: pressionar para baixo.
- Scrollbar customizada sutil para tabelas.

**Respeitar `prefers-reduced-motion`**: animações desabilitadas se o usuário preferir movimento reduzido.

---

## 8. Tom de voz e microcopy

- Direto, funcional, sem jargões excessivos.
- Exemplo: "Total investido", "Valor atual", "Lucro / Prejuízo total".
- Footer: "Dados de exemplo. Não constitui recomendação de investimento."
- Empty states devem explicar claramente como adicionar dados.

---

## 9. Responsividade

- Mobile first.
- Tabelas com `overflow-x-auto` e scrollbar customizado.
- Layouts de grid empilham em uma coluna abaixo de 768px.
- Header mostra menu hamburger em mobile.
- KPIs ficam 2 colunas em tablet e 1 coluna em mobile.

---

## 10. O que evitar

- Dashboards genéricos com roxo/azul gradiente.
- Templates de Bootstrap / Material padrão.
- Ícones emojis.
- Cores saturadas demais.
- Cards com sombras pesadas pretas.
- Tabelas sem scroll em telas pequenas.
- Placeholder como label de input.
- Mais de uma cor de destaque por página.
- Animações desnecessárias ou pesadas.

---

## 11. Arquivos do protótipo

- `index.html` — Dashboard completo.
- `historico.html` — Histórico de transações com filtros.
- `nova-transacao.html` — Formulário de compra/venda.
- `css/styles.css` — Design system e utilitários customizados.

---

## 12. Próximos passos sugeridos

1. Coletar feedback visual sobre densidade e paleta.
2. Decidir fluxo de autenticação com Firebase.
3. Definir estrutura de dados (Firestore collections / Realtime DB).
4. Criar tela de onboarding vazio (primeira experiência).
5. Adicionar dark mode se desejado futuramente.

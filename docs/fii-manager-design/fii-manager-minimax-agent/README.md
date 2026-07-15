# FII Manager — Protótipos HTML+Tailwind

> *"A precisão de um terminal de trader, com a calma de uma planilha bem feita."*

Protótipos de validação rápida do design system do FII Manager. Cada arquivo HTML é standalone — abra no navegador para visualizar.

---

## 📁 Arquivos

| # | Arquivo | Tela | O que demonstra |
|---|---------|------|-----------------|
| 0 | [`DESIGN.md`](./DESIGN.md) | **DNA visual completo** | O guia definitivo. Leia primeiro. |
| 1 | [`01-carteira.html`](./01-carteira.html) | **Carteira (Dashboard)** | KPIs com pilha de tijolos, prédio de distribuição, pódio de top performers, chuva de dividendos, gráfico de evolução, tabela de posições, timeline de transações |
| 2 | [`02-historico.html`](./02-historico.html) | **Histórico de Transações** | Filtros avançados (ano + ticker + tipo + período), timeline agrupada por mês com nós diferenciados para compra/venda/provento |
| 3 | [`03-analises.html`](./03-analises.html) | **Análises** | Comparativo Carteira vs IFIX vs CDI, gráfico de barras de proventos mensais, distribuição por setor, concentração de risco |
| 4 | [`04-modal-nova-transacao.html`](./04-modal-nova-transacao.html) | **Modal: Nova Transação** | Fluxo principal do app — 4 campos, autocomplete, cálculo de total em tempo real, foco no input |
| 5 | [`05-estado-vazio.html`](./05-estado-vazio.html) | **Estado Vazio (Onboarding)** | Primeira impressão. Planta brotando, "Plante seu primeiro tijolo", sugestões de FIIs populares |

---

## 🎨 Conceitos visuais únicos (a alma do app)

Cada card importante tem uma **cena conceitual original** — não blob, não dot grid, não partícula:

| Conceito | Onde aparece | O que representa |
|----------|--------------|------------------|
| 🧱 **Pilha de tijolos** | Card Patrimônio Total | Construção tijolo a tijolo |
| 🏢 **Prédio em andares** | Card Distribuição por Tipo | Os "andares" da carteira (tijolo/papel/FOF/hedge) |
| 🏆 **Pódio com coroa/estrela/medalha** | Card Top Performers | Ranking dos campeões do mês |
| ⏱️ **Timeline com nós** | Card Histórico | Fluxo de decisões no tempo |
| 💧 **Gotas douradas caindo** | Card Proventos | Chuva de renda passiva |
| 🌱 **Planta brotando do vaso** | Estado Vazio | O início, o primeiro tijolo |

---

## 🛠️ Stack técnica

- **HTML + Tailwind CSS** (via CDN, modo JIT)
- **Google Fonts:** IBM Plex Sans + JetBrains Mono
- **SVG inline puro** para todos os conceitos visuais (zero dependência externa)
- **Animações CSS** para micro-interações (gota caindo, planta swaying, modal entry)

Para evoluir para produção, basta:
1. Substituir CDN do Tailwind por build local
2. Adicionar `framer-motion` para animações complexas
3. Trocar inputs estáticos por componentes React/Vue/Svelte
4. Configurar `tailwind.config` com os tokens do DESIGN.md

---

## 🚀 Como visualizar

```bash
# Abra qualquer arquivo HTML no navegador
open 01-carteira.html

# Ou sirva localmente (recomendado, evita CORS)
npx serve .
```

Acesse `http://localhost:3000` e navegue pelos arquivos.

---

## 📐 Estrutura de cada tela

Todas seguem o mesmo padrão:
1. **Top bar fixa** com logo, busca global e perfil
2. **Tabs de seção** (Carteira / Histórico / Dividendos / Análises)
3. **Conteúdo principal** com hierarquia clara (KPIs no topo → métricas secundárias → tabelas/gráficos → timeline)
4. **FAB** "Nova transação" sempre visível
5. **Ambient texture** (planta-baixa SVG sutil) no fundo

---

## ✅ Validação visual

Comparado a um dashboard shadcn padrão, este design tem personalidade em **3 camadas**:

- **Estrutura:** top bar + tabs (não sidebar), densidade alta mas respirada
- **Linguagem:** IBM Plex Sans + JetBrains Mono, verde-azeitona único, off-white quente, sombras bege
- **Riqueza:** 6 conceitos visuais únicos (tijolos, prédio, pódio, timeline, gotas, planta)

A paleta usa **UMA cor** (verde-azeitona `#3D5A3D`) + neutros quentes. Sem arco-íris de categorias. Sem decoração genérica.

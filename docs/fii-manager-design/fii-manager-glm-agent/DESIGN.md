# FII Manager — DNA Visual

> O documento que carrega a alma do projeto. Não é só cor e fonte — é a
> personalidade visual que faz o FII Manager parecer uma _private banking_ e não
> mais um app de investimentos genérico.

---

## 1. Personalidade

**Premium & confiante.** O FII Manager é para o investidor experiente que já
passou da fase de "app colorido com onboarding didático". Ele quer controle
total do patrimônio imobiliário, com a sofisticação de uma gestora e a precisão
de um terminal de dados — mas sem o visual agressivo de mesa de trading.

A interface deve transmitir:

- **Confiança silenciosa** — não precisa gritar para parecer sério
- **Dados como cidadãos de primeira classe** — cada número é tabular, legível, hierarquizado
- **Alma imobiliária** — o dourado terracota evoca tijolo, patrimônio, concreto
- **Leveza editorial** — tipografia serifada dá o toque de revista de finanças

---

## 2. Anti-referências (o que NÃO somos)

- ❌ Azul institucional de banco tradicional
- ❌ App de investimentos comum com gradientes roxos
- ❌ Dashboard corporativo genérico, tabelas poluídas
- ❌ Visual de trader hardcore (vermelho/preto agressivo)
- ❌ Templates recoloridos — cada componente tem personalidade própria

---

## 3. Paleta — "Porcelain · Ink · Gold"

A paleta é quente e editorial. Nada de cinzas frios. A porcelana substitui o
branco puro; a tinta é grafite quente, não preto puro; o dourado terracota é a
"alma" que conecta ao imobiliário.

### Base

| Token             | Hex       | Uso                                   |
| ----------------- | --------- | ------------------------------------- |
| `porcelain`       | `#FAF7F0` | Fundo principal — off-white quente    |
| `porcelain-deep`  | `#F2ECE0` | Superfícies secundárias, hover, table footer |
| `surface`         | `#FFFFFF` | Cards elevados (branco puro, contraste cirúrgico) |
| `line`            | `#E7DFD0` | Bordas, divisores — bege translúcido  |
| `ink`             | `#1C1917` | Texto principal, sidebar ativa — grafite quente |
| `ink-soft`        | `#57534E` | Texto secundário                      |
| `ink-muted`       | `#8B847D` | Labels, captions, placeholders         |

### Acento (alma)

| Token         | Hex       | Uso                                   |
| ------------- | --------- | ------------------------------------- |
| `gold`        | `#A9702A` | Cor-assinatura — links, FAV, números em destaque |
| `gold-soft`   | `#D9B574` | Variação clara — barras, chips        |
| `gold-tint`   | `#F5E9D0` | Fundos suaves dourados                |

### Semântica

| Token            | Hex       | Uso            |
| ---------------- | --------- | -------------- |
| `emerald-deep`  | `#16724F` | Lucro, ganho, positivo |
| `emerald-tint`  | `#DCF2E6` | Fundo de lucro |
| `terra`         | `#A23B2E` | Prejuízo, perda, venda, negativo |
| `terra-tint`    | `#F6E0DC` | Fundo de perda |

> **Regra de ouro:** o `gold` é a voz da marca. Use com parcimônia para que se
> mantenha premium — nunca como cor de fundo de blocos grandes. Para fundos
> quentes, use `gold-tint`.

---

## 4. Tipografia

Três famílias, cada uma com um papel dramatúrgico definido.

### Fraunces — a alma (serif editorial)

- **Uso:** títulos de tela (`h1`), hero numbers, nomes de seção, texto editorial
- **Pesos:** 400 (regular), 500 (medium), 600 (semibold)
- **Caráter:** moderna, levemente _optical-sized_, evoca revista de finanças
- **Classes:** `font-display`

### Manrope — a voz (sans humanista)

- **Uso:** toda a UI — labels, botões, texto corrido, navegação
- **Pesos:** 400, 500, 600, 700, 800
- **Caráter:** limpa, amigável, excelente legibilidade em telas
- **Classes:** base do `body`

### JetBrains Mono — a precisão (monoespaçada tabular)

- **Uso:** TODOS os números financeiros — preços, quantidades, percentuais, datas
- **Pesos:** 400, 500, 600
- **Caráter:** tabular-nums garante alinhamento perfeito de colunas
- **Classes:** `font-mono` + sempre `.tnum` (`font-variant-numeric: tabular-nums`)

> **Regra:** números NUNCA em Manrope. Todo valor monetário, qtd, % e data vai
> em `font-mono tnum`. Isso é o que dá a precisão visual de terminal de dados.

---

## 5. Arquitetura de tela

### Layout

- **Sidebar fixa 260px** (desktop) — navegação primária, logo, card de contexto
- **Top bar sticky** — título da tela + ação primária (botão "Nova transação")
- **Main com padding generoso** (`px-6 lg:px-10 py-8`) — respiro editorial
- **Grid de 12 colunas implícito** — cards em `grid lg:grid-cols-4` ou `5`

### Densidade

Público experiente = maior densidade aceitável. Mas a densidade vem do **alinhamento
de colunas tabulares**, não de poluir a tela. Cards têm respiro; tabelas respiram
com `py-4` nas células.

### Elevação

- **Nível 0:** fundo `porcelain` (página)
- **Nível 1:** cards `surface` + `border border-line` (sem shadow — premium é seco)
- **Nível 2:** hover/foco leve (`hover:bg-porcelain/50`) — sem sombras pesadas
- **Destaque:** cards de lucro usam `bg-emerald-tint` (cor tinta, não elevation)

> Estética "editorial seca" — sem `shadow-xl`, sem `backdrop-blur` exagerado. A
> hierarquia vem da cor e da tipografia, não de sombras.

---

## 6. Componentes-assinatura

### Hero number (patrimônio)

Número gigante em `font-display`, com os centavos em menor e cor `ink-muted`.
Acompanhado de chip de variação em `emerald-tint`. É o "momento wow" da tela.

### KPI cards

Grid de 4, cards com `rounded-2xl border border-line p-5`. Label em uppercase
tracking-widest + número em `font-mono text-2xl tnum`. Cards de lucro usam fundo
`emerald-tint` para diferenciar visualmente sem sombras.

### Tabela financeira

- Header: `bg-porcelain`, texto `uppercase text-xs tracking-wider text-ink-muted`
- Linhas: `divide-y divide-line`, hover `bg-porcelain/50`
- Ticker: avatar `h-8 w-8 rounded-lg` com inicial + nome em `font-mono font-semibold`
- Números: sempre `font-mono tnum text-right`
- L/P: verde `emerald-deep` / vermelho `terra` + sem sinal de R$ para não poluir
- Totais: `bg-porcelain-deep font-semibold border-t-2 border-ink`

### Chips de status

- Compra: `bg-emerald-tint text-emerald-deep` + `▲`
- Venda: `bg-terra-tint text-terra` + `▼`
- Filtro ativo: `bg-gold-tint text-gold` com `×` para remover

### Botão primário

`bg-ink text-porcelain rounded-xl px-4 py-2.5 font-semibold` — botão preto
grafite, não dourado. O dourado aparece no `+` antes do texto, como acento.

### Sidebar

Ativo: `bg-ink text-porcelain` com bullet dourado. Inativo: `text-ink-soft
hover:bg-porcelain-deep`. Footer com card preto de contexto (gestão premium).

---

## 7. Microinterações

- **Hover em cards/linhas:** transição suave de fundo (300ms)
- **Hover em links de navegação:** bullet dourado aparece (opacity 0→1)
- **Foco em inputs:** borda vai para `gold/60` — nunca azul de browser
- **Radio de tipo (compra/venda):** borda grossa muda de cor + fundo tinta
- **Cards do índice:** `hover:border-gold/60` + sombra dourada difusa sutil

> Animações são **curtas e funcionais** (200–300ms). Nada de bounce, nada de
> loaders giratórios — premium é discreto.

---

## 8. Princípios de dados

1. **Alinhamento tabular é lei** — toda coluna de número alinha à direita com `.tnum`
2. **Sinais de L/P são semânticos** — `+` verde, `−` vermelho (travessão, não hífen)
3. **Dinheiro sem R$ em colunas densas** — o cabeçalho já diz "Preço médio"; repetir R$ polui
4. **Percentual sempre com 1 ou 2 casas** — nunca arredondar para inteiro
5. **Datas em `dd/mm/aaaa`** — formato brasileiro, em `font-mono tnum`

---

## 9. Tom de voz da UI

- **Direto e técnico**, sem didatismo ("Preço médio", não "Seu preço médio")
- **Sem exclamações** — premium não grita
- **Português brasileiro** — "Carteira", "Lucro/Prejuízo", "Próximos proventos"
- **Siglas em maiúsculas** — FII, L/P, YTD

---

## 10. Checklist de adesão (use ao gerar novas telas)

- [ ] Fundo `porcelain`, nunca branco puro na página
- [ ] Tipografia: `font-display` para títulos, `font-mono tnum` para números
- [ ] Bordas em `line`, não em cinza neutro
- [ ] Acento dourado usado com parcimônia (links, chips, detalhe)
- [ ] Botões primários em `ink` (grafite), não em `gold`
- [ ] Lucro em `emerald-deep`, perda em `terra` — sem outras cores semânticas
- [ ] Tabelas com header `uppercase tracking-wider`, números à direita tabulares
- [ ] Sem `shadow-xl` pesada — hierarquia via cor e tipografia
- [ ] Sidebar ativa com bullet dourado
- [ ] Sem emojis na UI (salvo solicitação explícita)

---

_DNA documentado por Tiago Luchtenberg & Andrey Knabbenn — UI Academy × Intuitive Pixel._
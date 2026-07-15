# FII/Log — protótipos de validação

Quatro páginas em HTML + Tailwind para validar a direção de design de um
app pessoal de gestão de fundos imobiliários.

## Como abrir

Abra `index.html` no navegador. A partir dele você acessa as quatro telas:

- `dashboard.html` — Painel com o **bearing** (assinatura visual)
- `holdings.html` — Tabela densa de posições abertas
- `transaction.html` — Formulário de nova ordem
- `history.html` — Extrato com filtros por ano e ativo

Não há build, não há dependência local: o Tailwind vem via CDN e as
fontes via Google Fonts.

## A direção de design

**"Bússola de bordo"** — a estética parte do mundo do próprio sujeito:
cartas náuticas, instrumentos, cadernos de bordo. A metáfora é honesta
porque o investidor de FII pensa em trajetória, rumo, e o produto precisa
ser denso em dados sem virar planilha claustrofóbica.

- **Paleta** (5 hexes, em `assets/tokens.css`):
  - `#E7DFC7` papel de carta (não é o cream genérico)
  - `#1F1B16` grafite quente
  - `#0E3A3A` azul-petróleo / verde-tinta de carta
  - `#1F4D3A` verde-musgo
  - `#B6431F` laranja-tijolo queimado (só para prejuízo / ações de risco)

- **Tipografia**: Fraunces (display, opsz alto) · Inter (corpo) ·
  JetBrains Mono (todos os números e tickers, com tabular-nums).

- **Geometria**: raio zero, hairline de 1px, módulos "encaixados".

- **Risco assumido e justificado**: a textura de meridianos de fundo
  (linhas a 1px e 8% de opacidade) e a palavra "rumo" / "bearing" como
  rótulo honrado. Custa pouco, conta uma história, e diferencia este
  app de qualquer dashboard fintech genérico.

## O que NÃO é este protótipo

Não é um app de day-trade, não é uma calculadora de imposto de renda,
não é uma página de marketing. É um caderno de bordo pessoal — feito
para o investidor que já sabe o que é FII e quer ver números limpos.

## Acessibilidade

- Foco visível em todos os elementos interativos
- `prefers-reduced-motion: reduce` desativa a animação da bússola
- Layout responsivo a partir de 880px
- Hierarquia semântica: `<nav>`, `<main>`, `<table>` com `scope`,
  `aria-current` na navegação, `aria-label` em grupos

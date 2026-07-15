# Initial Concept

Crie um app para eu gerenciar meus investimentos em fundos imobiliários.

O app deve permitir eu adicionar a compra e venda de novos fiis, deve ter a opção de mostrar as informações: ativo, data, preço médio, quantidade, preço atual, valor investido, valor atual, Lucro / Prejuízo, % Lucro / Prejuízo, % Carteira, total investido, total atual, total Lucro / Prejuízo, % total Lucro / Prejuízo.

Deve ter informações de dashboard completo para saber com detalhes sobre meus investimentos em fundos imobiliários e um histórico de cada transação realizada com filtro por ano e ticket do ativo.

---

# Visão do Produto: Gerenciador de Fundos Imobiliários (FIIs)

## Visão Geral
Uma ferramenta Web poderosa focada em Investidores Avançados. O objetivo é fornecer uma interface que ofereça agilidade na inserção de dados e uma visão profunda através de painéis detalhados e métricas avançadas, garantindo precisão no cálculo de lucro/prejuízo e valorização da carteira.

## Público-Alvo
- **Investidores Avançados:** Pessoas que já possuem conhecimento no mercado de FIIs e buscam uma ferramenta analítica e ágil para acompanhar o desempenho da carteira com precisão.

## Plataforma
- **Web App:** Acesso facilitado via navegador, com design otimizado para visualização de grandes volumes de dados (tabelas, gráficos e dashboards completos).

## Integração de Dados
- **Integração com API (Automática):** O sistema se conectará a APIs financeiras externas via Cloud Functions para buscar as cotações, garantindo precisão nos cálculos sem esforço manual.

## Funcionalidades Principais
1. **Controle de Transações:** Adição de novas compras e vendas de cotas de FIIs.
2. **Dashboard de Acompanhamento:** Visão completa e consolidada das seguintes métricas (por ativo e de forma global):
    - Ativo (Ticker)
    - Data da transação
    - Preço Médio e Preço Atual
    - Quantidade de cotas
    - Valor Investido e Valor Atual
    - Lucro / Prejuízo (Valor absoluto e %)
    - % de participação do ativo na Carteira
    - Total Investido e Total Atual (Global)
    - Total Lucro / Prejuízo (Global - Valor absoluto e %)
3. **Histórico de Transações:** Listagem detalhada de todas as operações realizadas, com filtros eficientes por ano e por ticker do ativo.
4. **Atualização Automática de Cotações:** Integração com APIs financeiras para garantir a exibição dos preços atuais dos FIIs de forma automática.

## Funcionalidades Extras (Roadmap Futuro)
- **Gráficos Interativos:** Evolução do patrimônio e rendimentos mensais.
- **Controle de Proventos:** Registro e projeção de rendimentos mensais (dividendos) recebidos.
- **Alertas de Preço e Proventos:** Avisos caso o preço de um fundo atinja um alvo de compra ou venda configurado pelo usuário e informações sobre datas-com e dias de pagamento.
- **Relatório de IR:** Dados processados e prontos para a declaração anual de imposto de renda.
- **Importação B3:** Ferramenta para importar notas de corretagem e posições diretamente da área do investidor na B3.
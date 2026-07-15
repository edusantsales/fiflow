# Diretrizes do Produto: Gerenciador de Fundos Imobiliários

Este documento define os princípios de design, experiência do usuário e comunicação para manter a consistência em todo o aplicativo, garantindo uma interface focada no investidor avançado.

## 1. Princípios de Interface e Experiência (UI/UX)

### 1.1. Densidade de Dados e Conforto Visual
- **Alta Densidade de Dados:** O sistema deve priorizar a exibição de uma grande quantidade de informações na tela, otimizando o espaço disponível. O foco principal é em tabelas de dados robustas (Data Grids) para que o investidor experiente não perca tempo buscando informações.
- **Visualização Otimizada:** Embora a tela tenha alta densidade, as informações devem ser estruturadas de forma lógica (ex: colunas bem definidas, alinhamento numérico tabular) garantindo que a análise dos dados seja rápida, precisa e confortável para leitura prolongada.
- **Aproveitamento Máximo do Espaço:** Exibir o histórico de transações e a consolidação de métricas (PM, Lucro/Prejuízo, %) simultaneamente, com o mínimo de cliques.

### 1.2. Foco Analítico
- A interação deve ser otimizada para o navegador, permitindo análises ricas através de tooltips, filtros rápidos e menus de aprofundamento.
- Tabelas robustas, permitindo ordenação, visualização ampla e filtros avançados (ex: por ano e ticket) com o mínimo de cliques.

## 2. Tom de Voz e Comunicação
- **Amigável e Didático:** A comunicação deve ser técnica e profissional, porém acessível. O sistema deve auxiliar o usuário utilizando 'tooltips' ou legendas para reforçar o significado de indicadores complexos.
- **Instruções Claras:** Mensagens de sistema, erros e fluxos de inserção de dados devem sempre orientar o usuário de forma amigável, ajudando-o a resolver eventuais problemas rapidamente, sem jargões de software.

## 3. Identidade Visual e Estilo
- **Tema Padrão:** **Light Mode (Clean)**. Fundo branco e cinza claro para passar a credibilidade de um sistema financeiro moderno, garantindo alto contraste para leitura de dados financeiros.
- **Estilo Geral:** **Moderno / SaaS**. Utilização de cards com bordas suaves, tipografia limpa (sans-serif tabular para números) e componentes interativos bem definidos.
- **Tipografia de Dados:** O sistema deve usar fontes limpas e sem serifa. Textos numéricos em tabelas devem utilizar números com espaçamento tabular para perfeito alinhamento de decimais.

## 4. Paleta de Cores e Semântica (Acessibilidade em Foco)

### 4.1. Cores de Rentabilidade
- **Lucro / Positivo:** **Azul**.
- **Prejuízo / Negativo:** **Laranja**.
- *Nota:* O uso de azul e laranja garante que as métricas sejam perfeitamente lidas por usuários com daltonismo, sendo esta uma escolha de acessibilidade prioritária.

### 4.2. Cores Neutras
- **Cores Neutras:** Textos em grafite. Fundos de tabelas em branco com cabeçalhos destacados.
- A paleta principal deve focar em tons de azul corporativo, mantendo a sobriedade.

## 5. Comportamento e Interação
- **Ações Rápidas:** A adição de novas operações de compra/venda de cotas deve ocorrer em **modais laterais**, mantendo o usuário no contexto do dashboard.
- **Gráficos e Alertas:** Gráficos interativos limpos (sem muita poluição) e alertas de proventos com destaque visual discreto.
- **Integração de Dados:** A interface deve refletir as cotações atualizadas automaticamente, sem necessidade de refresh manual.
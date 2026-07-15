# Track Specification: MVP Core

## Objetivo
Estabelecer a infraestrutura básica do projeto utilizando Flutter Web e Firebase, construindo o fluxo completo do usuário (login) e as funcionalidades essenciais de gestão de carteira de FIIs.

## Escopo
- Configuração do projeto Flutter Web e Firebase (Auth, Firestore, Hosting).
- **Autenticação:** Login via E-mail/Senha (Firebase Auth).
- **Firestore:** Estruturação das coleções de Transações atreladas ao UID do usuário.
- **Transações:** CRUD completo para as operações de compra e venda de Fundos Imobiliários, com validação básica (Ticket, Data, Quantidade, Preço Unitário).
- **Dashboard:** Layout principal com Header (Cards de resumo) e Tabela consolidada com os cálculos automáticos de patrimônio e rentabilidade.
- **Histórico:** Listagem filtrável das transações por ano e ticker.

## User Stories
- **Registrar Compra/Venda:** O usuário deve conseguir inserir transações informando o ticket (ex: HGLG11), data, preço e quantidade.
- **Visualização de Lucro/Prejuízo:** Cálculos automáticos de rentabilidade com base no PM e cotação (inicialmente simulada ou via API simples).
- **Filtros:** Histórico de transações filtrável por ticket e ano.

## Dashboard Requirements
- Cards com totais (Investido, Atual, Lucro).
- Tabela de ativos consolidada.

## Business Rules
- Cálculo automático de Preço Médio.
- Opção de saldo inicial manual.
- Bloqueio de venda a descoberto (venda > saldo).

## Exclusions (Escopo de Tracks Futuras)
- **Gráficos avançados** (evolução de patrimônio, distribuição, ranking de rentabilidade).
- **Login Social (Google)** — será adicionado em track futura.
- **Relatórios complexos para IR.**
- **Múltiplas carteiras por usuário.**
- **Controle de Proventos** (dividendos, datas-com).
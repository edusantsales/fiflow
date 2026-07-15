# Implementation Plan: MVP Core

## Phase 1: Setup do Ambiente e Infraestrutura
- [ ] Task: Configurar repositório Flutter Web e linter (dart.md)
- [ ] Task: Configurar Firebase CLI e inicializar projeto (Auth, Firestore, Hosting)
- [ ] Task: Conductor - User Manual Verification 'Setup do Ambiente e Infraestrutura' (Protocol in workflow.md)

## Phase 2: Autenticação
- [ ] Task: Write Tests: Testes unitários para login (Auth Service)
- [ ] Task: Implementar UI e lógica de Login/Cadastro com Firebase Auth (E-mail/Senha)
- [ ] Task: Conductor - User Manual Verification 'Autenticação' (Protocol in workflow.md)

## Phase 3: Modelo de Dados e Lógica Core
- [ ] Task: Definir modelos para `Transaction` e `Asset`
- [ ] Task: Write Tests: Testes para modelos de dados de transações (Firestore Service)
- [ ] Task: Implementar lógica de cálculo de Preço Médio (Service)
- [ ] Task: Implementar validação de saldo para vendas (bloqueio de venda a descoberto)
- [ ] Task: Conductor - User Manual Verification 'Modelo de Dados e Lógica Core' (Protocol in workflow.md)

## Phase 4: Interface de Registro e Histórico
- [ ] Task: Criar formulário de inserção de compra/venda (modal lateral)
- [ ] Task: Implementar lista de Histórico de Transações com filtros (ano e ticker)
- [ ] Task: Conductor - User Manual Verification 'Interface de Registro e Histórico' (Protocol in workflow.md)

## Phase 5: Dashboard e Consolidação
- [ ] Task: Write Tests: Testes para cálculo de Posição Consolidada (Preço médio, Total Investido, Lucro/Prejuízo, % Carteira)
- [ ] Task: Criar Cards de Resumo no topo do Dashboard (Total Investido, Patrimônio Atual, Lucro Total)
- [ ] Task: Criar interface da Tabela Consolidada exibindo as posições calculadas
- [ ] Task: Integrar Tabela e Cards com Stream do Firestore para atualizações em tempo real
- [ ] Task: Conductor - User Manual Verification 'Dashboard e Consolidação' (Protocol in workflow.md)
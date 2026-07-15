# Tech Stack: Gerenciador de Fundos Imobiliários

Esta é a pilha de tecnologias definida para o aplicativo gerenciador de Fundos Imobiliários (FIIs), escolhida para garantir agilidade, performance na Web e facilidade de manutenção.

## Visão Geral
A aplicação será construída utilizando o ecossistema **Flutter** em conjunto com a plataforma serverless do **Firebase**. Essa combinação permite um desenvolvimento ágil e escalável de interfaces ricas, dispensando a necessidade de gerenciar a infraestrutura de backend.

## 1. Linguagem Principal
- **Dart:** Linguagem moderna, fortemente tipada e otimizada para o desenvolvimento rápido de interfaces de usuário com Flutter. Oferece compilação altamente otimizada para Web e forte tipagem estática, ajudando a garantir a segurança na manipulação de dados monetários.

## 2. Frontend (Interface do Usuário)
- **Flutter Web:** Framework ideal para construir o Web App com componentes ricos. Permite a criação de interfaces dinâmicas, alta densidade de dados (tabelas e dashboards) usando um único código base que pode facilmente virar aplicativo mobile no futuro.

## 3. Backend e Infraestrutura
- **Firebase:** Plataforma completa (Backend-as-a-Service) que fornecerá a infraestrutura necessária sem a necessidade de gerenciar servidores. Será utilizado para:
  - **Autenticação de usuários** (Firebase Auth)
  - **Hospedagem da aplicação web** (Firebase Hosting)
  - **Execução de lógicas de servidor** (Cloud Functions) para integração com APIs de cotações financeiras, garantindo que as cotações sejam buscadas e atualizadas de forma automática e segura.

## 4. Banco de Dados
- **Cloud Firestore:** Banco de dados NoSQL em nuvem, totalmente integrado ao ecossistema Firebase. Sua estrutura orientada a documentos é flexível para armazenar os ativos e o histórico de transações, e sua capacidade de sincronização em tempo real é ideal para atualizar o dashboard financeiro instantaneamente conforme novas movimentações ocorrem.
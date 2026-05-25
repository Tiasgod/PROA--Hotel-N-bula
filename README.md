# Hotel Nebula
### Modelagem e Implementação de Banco de Dados Relacional

---

## Visão Geral

O projeto **Hotel Nebula** foi desenvolvido com foco na construção de uma estrutura de banco de dados robusta, organizada e preparada para cenários reais de operação hoteleira.

A proposta central consiste em transformar processos dispersos em uma arquitetura relacional consistente, capaz de centralizar informações de hóspedes, reservas, hospedagens, pagamentos, funcionários, serviços e avaliações.

O sistema foi modelado seguindo princípios de integridade relacional, normalização de dados e otimização de consultas, proporcionando uma base sólida para futuras expansões tecnológicas.

---

## Arquitetura do Banco de Dados

A modelagem foi construída utilizando conceitos clássicos de bancos de dados relacionais, priorizando:

- integridade referencial
- consistência transacional
- redução de redundância
- controle operacional
- desempenho em consultas
- escalabilidade estrutural

A estrutura contempla relacionamentos entre múltiplas entidades críticas do domínio hoteleiro, garantindo rastreabilidade e organização das informações operacionais.

---

## Recursos Implementados

### Modelagem Conceitual e Lógica

- identificação das entidades principais
- definição de relacionamentos
- levantamento de regras de negócio
- transformação do modelo conceitual em modelo relacional

### Implementação Física

- criação do banco de dados
- definição de tabelas
- chaves primárias e estrangeiras
- constraints de validação
- controle de integridade
- índices para performance

### Controle Operacional

- gerenciamento de reservas
- controle de hospedagens
- registro de pagamentos
- acompanhamento de serviços adicionais
- avaliações de hóspedes
- monitoramento operacional

### Extração de Dados

O projeto inclui consultas SQL para geração de relatórios e apoio à tomada de decisão, permitindo análises relacionadas a:

- disponibilidade de quartos
- faturamento mensal
- consumo de serviços
- histórico de reservas
- desempenho operacional
- avaliações de clientes

---

## Qualidade Técnica

A estrutura foi desenvolvida considerando práticas utilizadas em ambientes corporativos de banco de dados:

| Recurso | Aplicação |
|---|---|
| Constraints | Validação de integridade |
| Foreign Keys | Controle relacional |
| Indexação | Otimização de consultas |
| Normalização | Redução de redundância |
| ENUMs | Padronização de status |
| Procedures | Automatização futura |
| Triggers | Controle operacional |

---
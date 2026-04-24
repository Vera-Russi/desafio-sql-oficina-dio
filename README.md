# 🛠️ Sistema de Gerenciamento de Oficina Mecânica (Projeto Lógico)

Este repositório contém a resolução do desafio de projeto para a criação de um esquema lógico de banco de dados para o contexto de uma **Oficina Mecânica**. O objetivo é gerenciar o fluxo desde o cadastro de clientes até a execução e cobrança de Ordens de Serviço (OS).

---

## 📌 Contexto do Projeto

O desafio consistiu em projetar um sistema capaz de controlar:
- **Clientes e Veículos:** Identificação de proprietários e seus respectivos automóveis.
- **Equipes de Mecânicos:** Organização dos profissionais em equipes para execução de serviços.
- **Ordem de Serviço (OS):** O núcleo do sistema, que controla o status, datas de emissão e conclusão, valor total e a equipe responsável.
- **Serviços e Peças:** Detalhamento de cada item que compõe o custo final de uma manutenção.

---

## 📂 Estrutura do Repositório

O projeto foi organizado para facilitar a execução no **VS Code**:

* `/sql/1_schema.sql`: Definição de tabelas, chaves primárias, estrangeiras e restrições.
* `/sql/2_data_insertion.sql`: Scripts para popular o banco com dados de teste.
* `/sql/3_queries.sql`: Consultas SQL que utilizam lógica complexa para responder perguntas de negócio.

---

## 📐 Esquema Lógico

O modelo relacional foi desenhado para garantir a integridade dos dados:
1.  **Relacionamento 1:N** entre `Cliente` e `Veiculo`.
2.  **Relacionamento 1:N** entre `Equipe` e `Mecanico`.
3.  **Relacionamento 1:N** entre `Veiculo/Equipe` e `Ordem_Servico`.
4.  **Relacionamento N:M** entre `Ordem_Servico` e `Peca/Serviço`, resolvido através de tabelas associativas para permitir múltiplos itens em uma única OS.

---

## 🔍 Perguntas de Negócio & Queries

As consultas implementadas no arquivo `3_queries.sql` foram elaboradas para demonstrar o uso de cláusulas avançadas e responder às seguintes perguntas:

1.  **Listagem Simples:** "Exibir todos os mecânicos cadastrados e suas especialidades."
2.  **Filtro Específico (WHERE):** "Quais veículos são da marca 'Honda'?"
3.  **Atributos Derivados:** "Calcular o valor final da OS considerando um acréscimo de 5% de taxa administrativa."
4.  **Ordenação (ORDER BY):** "Listar todos os clientes em ordem alfabética."
5.  **Filtro por Grupo (HAVING):** "Quais equipes possuem mais de 2 mecânicos alocados?"
6.  **Visão Complexa (JOINS):** "Exibir o nome do cliente, modelo do veículo e status de todas as ordens de serviço emitidas."

---

## 🚀 Como Executar

1.  Clone este repositório.
2.  Abra a pasta no **VS Code**.
3.  Utilize um cliente MySQL (como o MySQL Workbench ou extensões do VS Code) para executar os scripts na ordem:
    1.  `1_schema.sql`
    2.  `2_data_insertion.sql`
    3.  `3_queries.sql`

---

> **Status do Projeto:** Concluído ✅
> **Ferramentas Utilizadas:** MySQL, VS Code, Git.
<div align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&height=190&color=0:00A896,100:0077B6&text=Cidade%20Inteligente&fontSize=48&fontColor=ffffff&fontAlignY=36&desc=Monitoramento%20de%20Enchentes%20e%20Alagamentos&descSize=17&descAlignY=58" width="100%" />

  <img src="https://readme-typing-svg.herokuapp.com/?font=Fira+Code&weight=500&size=18&pause=1000&color=00A896&center=true&vCenter=true&width=700&lines=Banco+de+Dados+%7C+MySQL;Tecnologia+a+servi%C3%A7o+da+preven%C3%A7%C3%A3o;N%C3%A3o+temos+planeta+B" />

  <br />

  ![MySQL](https://img.shields.io/badge/MySQL-8.0.40-4479A1?logo=mysql&logoColor=white)
  ![Banco de Dados](https://img.shields.io/badge/Banco_de_Dados-SENAI--SP-00A896)
  ![Projeto](https://img.shields.io/badge/Projeto-Acad%C3%AAmico-0077B6)
</div>

## 🌧️ Sobre o projeto

O **Cidade Inteligente** é um projeto integrador desenvolvido na Unidade Curricular de Banco de Dados do SENAI-SP, com foco no monitoramento de enchentes e alagamentos em áreas urbanas.

A proposta consiste no desenvolvimento de um banco de dados relacional em MySQL capaz de centralizar informações sobre regiões monitoradas, sensores hidrológicos, medições do nível da água e volume de chuva, além de controlar alertas e o acionamento de equipes de resposta.

A solução busca fornecer informações mais organizadas e confiáveis para auxiliar a prefeitura na identificação de áreas de risco e na tomada de decisões preventivas e emergenciais.

## 🎯 Objetivo

Desenvolver uma estrutura de banco de dados que permita:

- Cadastrar regiões administrativas e seus respectivos limites de segurança.
- Gerenciar sensores instalados em pontos críticos da cidade.
- Armazenar o histórico de medições de água e chuva.
- Identificar situações de atenção e perigo.
- Registrar alertas e equipes responsáveis pelo atendimento.
- Garantir a integridade, segurança e eficiência das informações.

## 🧩 Estrutura do banco de dados

O banco utilizado é denominado `cidade_inteligente_enchentes` e possui seis tabelas relacionadas:

| Tabela | Finalidade |
| :--- | :--- |
| `regioes` | Armazena bairros, zonas e limites de segurança. |
| `sensores` | Registra os equipamentos instalados nas regiões. |
| `medicoes` | Armazena os níveis de água e os volumes de chuva. |
| `alertas` | Registra ocorrências identificadas pelo sistema. |
| `equipes_resposta` | Mantém os dados das equipes operacionais. |
| `alertas_equipes` | Relaciona os alertas às equipes acionadas. |

A modelagem utiliza chaves primárias e estrangeiras para garantir os relacionamentos e a integridade referencial. O relacionamento N:N entre alertas e equipes é resolvido por meio da tabela associativa `alertas_equipes`.

## ⚙️ Funcionamento e recursos técnicos

O projeto contempla os seguintes recursos:

**Modelagem e integridade**

- Diagrama Entidade-Relacionamento (DER).
- Normalização até a Terceira Forma Normal (3FN).
- Chaves primárias, estrangeiras e restrições `CHECK`.
- Seis regras de negócio para garantir a consistência dos registros.

**Automação e processamento**

- Triggers para geração automática de alertas e bloqueio de medições de sensores indisponíveis.
- Stored Procedures para consultas históricas e encerramento de alertas.
- Transações com `START TRANSACTION`, `COMMIT` e `ROLLBACK`.
- Utilização do mecanismo InnoDB e das propriedades ACID.

**Segurança e desempenho**

- Controle de acesso com DCL (`CREATE USER`, `GRANT` e `REVOKE`).
- Aplicação do princípio do menor privilégio.
- Índice composto para otimização das consultas históricas.
- Análise do plano de execução utilizando `EXPLAIN`.

## 🚨 Níveis de alerta

Cada região possui limites próprios, considerando suas características e condições de monitoramento.

| Classificação | Condição |
| :--- | :--- |
| **Atenção** | O nível da água atingiu o limite de atenção da região. |
| **Perigo** | O nível da água ultrapassou o limite de perigo, exigindo ação imediata. |

As ocorrências são registradas para permitir o acompanhamento dos alertas e das equipes responsáveis pelo atendimento.

## 💻 Tecnologias utilizadas

- **MySQL 8.0.40:** gerenciamento do banco de dados relacional.
- **MySQL Workbench:** modelagem, implementação e execução dos comandos SQL.
- **SQL:** criação das tabelas, consultas, procedimentos, transações e controle de permissões.

## ▶️ Como executar

1. Instale o MySQL Server 8.0 ou compatível e o MySQL Workbench.
2. Abra o MySQL Workbench e conecte-se ao servidor.
3. Abra o arquivo `cidade_inteligente_enchentes.sql`.
4. Execute o script para criar o banco de dados e carregar as informações.
5. Confira a estrutura e os registros utilizando:

```sql
USE cidade_inteligente_enchentes;

SHOW TABLES;

SELECT * FROM regioes;
SELECT * FROM sensores;
SELECT * FROM medicoes;
SELECT * FROM alertas;
```

Para consultar o histórico de uma região, também é possível utilizar a procedure:

```sql
CALL sp_historico_regiao('Centro Histórico');
```

## 👥 Equipe

Projeto desenvolvido em grupo por:

- Gabriel de Araujo Torres
- Gabriel Martins Mandelli
- Gabriel Pereira Dias
- Pedro Henrique Prandwiski Borges

## 👨‍💻 Contribuição individual

Minha participação envolveu o desenvolvimento e a validação das rotinas de controle transacional, incluindo Stored Procedures e propriedades ACID com `COMMIT` e `ROLLBACK`.

Também trabalhei com controle de permissões DCL, utilizando `GRANT` e `REVOKE`, além da criação de índice composto e análise de desempenho por meio do `EXPLAIN` no MySQL Workbench.

Na apresentação do projeto, fiquei responsável por explicar os requisitos, as regras de negócio, os níveis de alerta e a segurança dos dados.

## 🏫 Contexto acadêmico

**Instituição:** SENAI-SP – Escola SENAI A. Jacob Lafer  
**Unidade Curricular:** Banco de Dados  
**Docente:** Paulo Cesar de Camargo  
**Local:** Santo André – SP  
**Ano:** 2026

---

<div align="center">
  <strong>🌎 Não temos planeta B. Tecnologia e informação também fazem parte da prevenção.</strong>
</div>

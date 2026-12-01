<div align="center">
    <img src="https://capsule-render.vercel.app/api?type=waving&height=260&color=0:063B4C,100:00A896&text=🌧️+CIDADE+INTELIGENTE&fontColor=FFFFFF&fontSize=42&fontAlignY=38&desc=🌊+Monitoramento+de+Enchentes+e+Alagamentos&descAlignY=58&descSize=17&animation=fadeIn" width="100%" />
</div>
<div align="center">
    <img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&size=24&duration=8000&pause=1500&startDelay=0&color=00A896&center=true&vCenter=true&width=850&lines=%F0%9F%8C%A7%EF%B8%8F+Sobre+o+Projeto" />
</div>
<div align="center">
    <p>Projeto integrador desenvolvido na unidade curricular de <strong>Banco de Dados</strong> do SENAI-SP, com foco no monitoramento de enchentes e alagamentos em áreas urbanas.</p>
    <p>A proposta utiliza um banco de dados relacional em <strong>MySQL</strong> para organizar informações de regiões monitoradas, sensores, medições do nível da água e volume de chuva, alertas e equipes de resposta.</p>
    <p>O objetivo é centralizar os registros e oferecer informações organizadas para apoiar a identificação de áreas de risco e a tomada de decisões preventivas e emergenciais.</p>
</div>

---

<div align="center">
    <img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&size=24&duration=8000&pause=1500&startDelay=0&color=00A896&center=true&vCenter=true&width=750&lines=%F0%9F%8E%AF+Objetivo+do+Projeto" />
</div>
<div align="center">
    <p>Desenvolver uma estrutura de banco de dados capaz de cadastrar regiões e sensores, armazenar medições históricas, identificar níveis de atenção e perigo e registrar os alertas e as equipes responsáveis pelo atendimento.</p>
    <p>A modelagem também busca garantir <strong>integridade referencial, consistência, segurança e organização dos dados</strong>.</p>
</div>

---

<div align="center">
    <img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&size=24&duration=8000&pause=1500&startDelay=0&color=00A896&center=true&vCenter=true&width=850&lines=%F0%9F%A7%A9+Estrutura+do+Banco+de+Dados" />
</div>
<div align="center">
    <p>O banco de dados utilizado é <code>cidade_inteligente_enchentes</code>, organizado em seis tabelas relacionadas.</p>
</div>
<div align="center">

| Tabela | Finalidade |
|:---:|:---|
| `regioes` | Armazena os bairros, zonas e limites de segurança definidos para cada região. |
| `sensores` | Registra os sensores, seus modelos, locais de instalação e status operacional. |
| `medicoes` | Guarda o histórico do nível da água e do volume de chuva. |
| `alertas` | Registra ocorrências de atenção ou perigo identificadas a partir das medições. |
| `equipes_resposta` | Mantém os dados das equipes e dos órgãos responsáveis pelo atendimento. |
| `alertas_equipes` | Relaciona os alertas às equipes acionadas e registra as ações executadas. |

</div>

---

<div align="center">
    <img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&size=24&duration=8000&pause=1500&startDelay=0&color=00A896&center=true&vCenter=true&width=850&lines=%F0%9F%94%97+Relacionamentos+da+Modelagem" />
</div>
<div align="center">

| Relacionamento | Cardinalidade | Descrição |
|:---:|:---:|:---|
| Regiões → Sensores | 1:N | Uma região pode possuir vários sensores. |
| Sensores → Medições | 1:N | Um sensor pode registrar diversas medições ao longo do tempo. |
| Medições → Alertas | 1:0..1 | Uma medição pode não gerar alerta ou estar associada a um único alerta. |
| Alertas ↔ Equipes | N:N | Um alerta pode envolver várias equipes, e uma equipe pode atender diferentes alertas. |

</div>
<div align="center">
    <p>O relacionamento N:N entre <code>alertas</code> e <code>equipes_resposta</code> é implementado pela tabela associativa <code>alertas_equipes</code>, que também armazena o horário do acionamento e a ação executada.</p>
</div>

---

<div align="center">
    <img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&size=24&duration=8000&pause=1500&startDelay=0&color=00A896&center=true&vCenter=true&width=850&lines=%F0%9F%9A%A8+Monitoramento+e+N%C3%ADveis+de+Alerta" />
</div>
<div align="center">
    <p>As regiões possuem limites próprios para classificação das medições, respeitando as características definidas na modelagem.</p>
</div>
<div align="center">

| Classificação | Condição |
|:---:|:---|
| 🟡 **Atenção** | O nível da água alcança o limite de atenção configurado para a região. |
| 🔴 **Perigo** | O nível da água ultrapassa o limite de perigo e indica a necessidade de resposta imediata. |

</div>
<div align="center">
    <p>Os registros permitem acompanhar a abertura e o encerramento dos alertas, seu status e as equipes acionadas para cada ocorrência.</p>
</div>

---

<div align="center">
    <img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&size=24&duration=8000&pause=1500&startDelay=0&color=00A896&center=true&vCenter=true&width=850&lines=%E2%9A%99%EF%B8%8F+Recursos+T%C3%A9cnicos" />
</div>
<div align="center">
    <p><strong>Modelagem e integridade</strong></p>
    <p>Diagrama Entidade-Relacionamento (DER), chaves primárias e estrangeiras, restrições de integridade e validações com <code>CHECK</code>.</p>
    <p><strong>Consultas e processamento</strong></p>
    <p>Stored Procedures para consulta do histórico por região e resolução de alertas, além de transações com <code>START TRANSACTION</code>, <code>COMMIT</code> e <code>ROLLBACK</code>.</p>
    <p><strong>Segurança e desempenho</strong></p>
    <p>Estudo de controle de permissões com DCL, princípio do menor privilégio, índice composto e análise de consultas com <code>EXPLAIN</code>.</p>
</div>
<div align="center">

| Recurso | Aplicação no projeto |
|:---:|:---|
| `sp_historico_regiao` | Consulta medições e classificações de alerta de uma região. |
| `sp_resolver_alerta` | Registra o atendimento e atualiza o status de um alerta dentro de uma transação. |
| `idx_medicoes_data_nivel` | Índice composto sobre data e nível da água para apoiar consultas históricas. |
| InnoDB | Mecanismo de armazenamento utilizado nas tabelas, com suporte a transações e integridade referencial. |

</div>

---

<div align="center">
    <img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&size=24&duration=8000&pause=1500&startDelay=0&color=00A896&center=true&vCenter=true&width=850&lines=%F0%9F%92%BB+Tecnologias+e+Ferramentas" />
</div>
<div align="center">
    <p>🗄️ <strong>MySQL 8.0.40:</strong> gerenciamento do banco de dados relacional.</p>
    <p>📊 <strong>MySQL Workbench:</strong> modelagem, execução de comandos e análise das consultas.</p>
    <p>⌨️ <strong>SQL:</strong> criação das tabelas, relacionamentos, consultas, procedimentos e transações.</p>
</div>

---

<div align="center">
    <img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&size=24&duration=8000&pause=1500&startDelay=0&color=00A896&center=true&vCenter=true&width=750&lines=%E2%96%B6%EF%B8%8F+Como+Executar" />
</div>
<div align="center">
    <p>Para criar o banco de dados e carregar a estrutura e os registros de exemplo:</p>
</div>

1. Instale o MySQL Server 8.0 ou uma versão compatível e o MySQL Workbench.
2. Abra o MySQL Workbench e conecte-se ao servidor.
3. Abra o arquivo [`cidade_inteligente_enchentes.sql`](cidade_inteligente_enchentes.sql).
4. Execute o script completo.
5. Confira as tabelas e os registros com as consultas abaixo.

```sql
USE cidade_inteligente_enchentes;

SHOW TABLES;

SELECT * FROM regioes;
SELECT * FROM sensores;
SELECT * FROM medicoes;
SELECT * FROM alertas;
SELECT * FROM equipes_resposta;
SELECT * FROM alertas_equipes;
```

Para consultar o histórico de uma região, utilize a procedure:

```sql
CALL sp_historico_regiao('Centro Histórico');
```

---

<div align="center">
    <img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&size=24&duration=8000&pause=1500&startDelay=0&color=00A896&center=true&vCenter=true&width=850&lines=%F0%9F%93%82+Documenta%C3%A7%C3%A3o+e+Apresenta%C3%A7%C3%A3o" />
</div>
<div align="center">
    <p>Os arquivos abaixo reúnem o script do banco, a documentação técnica, o registro individual e a apresentação da solução.</p>
</div>
<div align="center">

| Arquivo | Descrição |
|:---:|:---|
| [`cidade_inteligente_enchentes.sql`](cidade_inteligente_enchentes.sql) | Script SQL com a criação do banco, tabelas, relacionamentos, dados de exemplo e procedures. |
| [`apresentacao_enchentes_solucao.pdf`](apresentacao_enchentes_solucao.pdf) | Apresentação da proposta e da solução desenvolvida. |
| [`relatorio_tecnico_abnt_enchentes.docx`](relatorio_tecnico_abnt_enchentes.docx) | Relatório técnico do projeto, organizado conforme a formatação acadêmica. |
| [`Relato_Individual_Pedro_Henrique.docx`](Relato_Individual_Pedro_Henrique.docx) | Registro individual das atividades e contribuições realizadas. |

</div>

---

<div align="center">
    <img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&size=24&duration=8000&pause=1500&startDelay=0&color=00A896&center=true&vCenter=true&width=850&lines=%F0%9F%91%A5+Integrantes+da+Equipe" />
</div>
<div align="center">
    <p>👨🏻‍💻 <strong>Gabriel de Araujo Torres</strong></p>
    <p>👨🏻‍💻 <strong>Gabriel Martins Mandelli</strong></p>
    <p>👨🏻‍💻 <strong>Gabriel Pereira Dias</strong></p>
    <p>👨🏻‍💻 <strong>Pedro Henrique Prandwiski Borges</strong></p>
</div>

---

<div align="center">
    <img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&size=24&duration=8000&pause=1500&startDelay=0&color=00A896&center=true&vCenter=true&width=850&lines=%F0%9F%91%A8%E2%80%8D%F0%9F%92%BB+Contribui%C3%A7%C3%A3o+Individual" />
</div>
<div align="center">
    <p>Minha participação envolveu o desenvolvimento e a validação das rotinas de <strong>controle transacional</strong>, incluindo Stored Procedures e o uso de <code>COMMIT</code> e <code>ROLLBACK</code>.</p>
    <p>Também trabalhei com <strong>controle de permissões DCL</strong>, utilizando <code>GRANT</code> e <code>REVOKE</code>, além da criação de índice composto e da análise de desempenho por meio do <code>EXPLAIN</code> no MySQL Workbench.</p>
    <p>Na apresentação, fiquei responsável por explicar os requisitos, as regras de negócio, os níveis de alerta e a segurança dos dados.</p>
    <p>O registro detalhado dessas atividades está disponível no <a href="Relato_Individual_Pedro_Henrique.docx">relato individual</a>.</p>
</div>

---

<div align="center">
    <img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&size=24&duration=8000&pause=1500&startDelay=0&color=00A896&center=true&vCenter=true&width=750&lines=%F0%9F%8F%AB+Contexto+Acad%C3%AAmico" />
</div>
<div align="center">
    <p><strong>Instituição:</strong> SENAI – Escola SENAI A. Jacob Lafer</p>
    <p><strong>Curso:</strong> Técnico em Desenvolvimento de Sistemas</p>
    <p><strong>Unidade Curricular:</strong> Banco de Dados</p>
    <p><strong>Docente:</strong> Paulo Cesar de Camargo</p>
    <p><strong>Local:</strong> Santo André – SP</p>
    <p><strong>Ano:</strong> 2026</p>
</div>
<div align="center">
    <img src="https://capsule-render.vercel.app/api?type=waving&height=140&section=footer&color=0:00A896,100:063B4C&animation=fadeIn" width="100%" />
    <p><strong>🌎 Tecnologia e informação também fazem parte da prevenção.</strong></p>
</div>

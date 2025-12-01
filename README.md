# 🏛️ Sistema de Biblioteca Digital - SQL Project

Implementação completa do banco de dados para a Biblioteca Comunitária Digital "Saber Coletivo" utilizando MySQL.

## 📋 Sobre o Projeto

Este projeto implementa um sistema completo de gerenciamento de biblioteca digital com funcionalidades para:
- Cadastro de usuários e livros
- Controle de empréstimos e reservas
- Sistema de multas e avaliações
- Clubes de leitura
- Relatórios e consultas

## 🗃️ Estrutura do Banco

O banco segue o modelo relacional normalizado até a 3ª Forma Normal com 13 tabelas principais:

- **Tabelas Principais**: USUARIO, LIVRO, EMPRESTIMO, RESERVA
- **Tabelas de Suporte**: CATEGORIA, EDITORA, AUTOR, MULTA, AVALIACAO
- **Tabelas de Relacionamento**: LIVRO_AUTOR, PARTICIPA_CLUBE
- **Tabelas Auxiliares**: TELEFONE, CLUBE_LEITURA

## 🚀 Como Executar

### Pré-requisitos
- MySQL Server 8.0+
- MySQL Workbench ou ferramenta similar

### Passos para Execução

1. **Clone o repositório**:

git clone https://github.com/sradailton/biblioteca-sql-project.git
cd biblioteca-sql-project

2. **Execute os scripts em ordem**:

-- 1. Criação do banco e tabelas
SOURCE scripts/01_database_creation.sql

-- 2. Inserção de dados
SOURCE scripts/02_data_insertion.sql

-- 3. Consultas (opcional)
SOURCE scripts/03_select_queries.sql

-- 4. Atualizações (opcional)
SOURCE scripts/04_update_operations.sql

-- 5. Exclusões (opcional)
SOURCE scripts/05_delete_operations.sql

## 📊 Scripts Disponíveis

01_database_creation.sql (Criação do banco e todas as tabelas)

02_data_insertion.sql (Dados iniciais para teste)

03_select_queries.sql (Consultas complexas com JOIN)

04_update_operations.sql (Comandos UPDATE com condições)

05_delete_operations.sql (Comandos DELETE com restrições)

06_sample_data.sql (Dados adicionais para testes)

## 🔍 Exemplos de Consultas

### Livros Mais Bem Avaliados

SELECT titulo, AVG(nota) as nota_media
FROM LIVRO l
JOIN AVALIACAO a ON l.id_livro = a.id_livro
GROUP BY l.id_livro
ORDER BY nota_media DESC;

### Usuários com Multas Pendentes

SELECT u.nome, SUM(m.valor) as total_devido
FROM USUARIO u
JOIN MULTA m ON u.id_usuario = m.id_usuario
WHERE m.status = 'Pendente'
GROUP BY u.id_usuario;

## 🛠️ Tecnologias Utilizadas

MySQL 8.0 - Banco de dados relacional

SQL - Linguagem de consulta estruturada

MySQL Workbench - Ferramenta de desenvolvimento

## 📝 Características do Projeto

✅ Normalizado até 3FN

✅ Constraints de integridade

✅ Chaves primárias e estrangeiras

✅ Tipos de dados apropriados

✅ Dados de exemplo realistas

## 👥 Autor

[Adailton Rodrigues] - Desenvolvido para a disciplina de Banco de Dados

## 📄 Licença

Este projeto é para fins educacionais.


-- Criação do banco de dados
CREATE DATABASE IF NOT EXISTS biblioteca_digital;
USE biblioteca_digital;

-- Tabela CATEGORIA
CREATE TABLE CATEGORIA (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) UNIQUE NOT NULL,
    descricao TEXT
);

-- Tabela EDITORA
CREATE TABLE EDITORA (
    id_editora INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20)
);

-- Tabela AUTOR
CREATE TABLE AUTOR (
    id_autor INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    nacionalidade VARCHAR(50)
);

-- Tabela USUARIO
CREATE TABLE USUARIO (
    id_usuario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    tipo_usuario ENUM('Estudante', 'Professor', 'Comunidade') NOT NULL,
    data_cadastro DATE NOT NULL,
    logradouro VARCHAR(150),
    numero VARCHAR(10),
    cidade VARCHAR(50),
    estado CHAR(2),
    status ENUM('Ativo', 'Inativo', 'Suspenso') DEFAULT 'Ativo'
);

-- Tabela TELEFONE
CREATE TABLE TELEFONE (
    id_telefone INT PRIMARY KEY AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    numero VARCHAR(20) NOT NULL,
    tipo ENUM('Celular', 'Residencial', 'Comercial') NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES USUARIO(id_usuario) ON DELETE CASCADE
);

-- Tabela LIVRO
CREATE TABLE LIVRO (
    id_livro INT PRIMARY KEY AUTO_INCREMENT,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    titulo VARCHAR(200) NOT NULL,
    ano_publicacao INT,
    tipo_acervo ENUM('Físico', 'Digital', 'Ambos') NOT NULL,
    disponibilidade BOOLEAN DEFAULT TRUE,
    id_categoria INT NOT NULL,
    id_editora INT NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES CATEGORIA(id_categoria),
    FOREIGN KEY (id_editora) REFERENCES EDITORA(id_editora)
);

-- Tabela LIVRO_AUTOR
CREATE TABLE LIVRO_AUTOR (
    id_livro INT,
    id_autor INT,
    PRIMARY KEY (id_livro, id_autor),
    FOREIGN KEY (id_livro) REFERENCES LIVRO(id_livro) ON DELETE CASCADE,
    FOREIGN KEY (id_autor) REFERENCES AUTOR(id_autor) ON DELETE CASCADE
);

-- Tabela EMPRESTIMO
CREATE TABLE EMPRESTIMO (
    id_emprestimo INT PRIMARY KEY AUTO_INCREMENT,
    data_emprestimo DATE NOT NULL,
    data_devolucao_prevista DATE NOT NULL,
    data_devolucao_real DATE,
    status ENUM('Ativo', 'Devolvido', 'Atrasado') NOT NULL,
    valor_multa DECIMAL(10,2) DEFAULT 0.00,
    id_usuario INT NOT NULL,
    id_livro INT NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES USUARIO(id_usuario),
    FOREIGN KEY (id_livro) REFERENCES LIVRO(id_livro)
);

-- Tabela MULTA
CREATE TABLE MULTA (
    id_multa INT PRIMARY KEY AUTO_INCREMENT,
    valor DECIMAL(10,2) NOT NULL,
    data_geracao DATE NOT NULL,
    data_pagamento DATE,
    status ENUM('Pendente', 'Paga', 'Isenta') NOT NULL,
    id_usuario INT NOT NULL,
    id_emprestimo INT NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES USUARIO(id_usuario),
    FOREIGN KEY (id_emprestimo) REFERENCES EMPRESTIMO(id_emprestimo)
);

-- Tabela RESERVA
CREATE TABLE RESERVA (
    id_reserva INT PRIMARY KEY AUTO_INCREMENT,
    data_reserva DATE NOT NULL,
    data_expiracao DATE NOT NULL,
    status ENUM('Ativa', 'Cancelada', 'Expirada', 'Concluída') NOT NULL,
    id_usuario INT NOT NULL,
    id_livro INT NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES USUARIO(id_usuario),
    FOREIGN KEY (id_livro) REFERENCES LIVRO(id_livro)
);

-- Tabela AVALIACAO
CREATE TABLE AVALIACAO (
    id_avaliacao INT PRIMARY KEY AUTO_INCREMENT,
    nota INT CHECK (nota >= 1 AND nota <= 5),
    comentario TEXT,
    data_avaliacao DATE NOT NULL,
    id_usuario INT NOT NULL,
    id_livro INT NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES USUARIO(id_usuario),
    FOREIGN KEY (id_livro) REFERENCES LIVRO(id_livro),
    UNIQUE KEY unique_avaliacao (id_usuario, id_livro)
);

-- Tabela CLUBE_LEITURA
CREATE TABLE CLUBE_LEITURA (
    id_clube INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    dia_reuniao ENUM('Segunda', 'Terça', 'Quarta', 'Quinta', 'Sexta', 'Sábado'),
    horario TIME,
    local VARCHAR(100)
);

-- Tabela PARTICIPA_CLUBE
CREATE TABLE PARTICIPA_CLUBE (
    id_clube INT,
    id_usuario INT,
    data_entrada DATE NOT NULL,
    PRIMARY KEY (id_clube, id_usuario),
    FOREIGN KEY (id_clube) REFERENCES CLUBE_LEITURA(id_clube) ON DELETE CASCADE,
    FOREIGN KEY (id_usuario) REFERENCES USUARIO(id_usuario) ON DELETE CASCADE
);
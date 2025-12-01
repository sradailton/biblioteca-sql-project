USE biblioteca_digital;

-- Inserindo categorias
INSERT INTO CATEGORIA (nome, descricao) VALUES
('Ficção Científica', 'Livros que exploram conceitos científicos e futuristas'),
('Romance', 'Narrativas focadas em relacionamentos e desenvolvimento emocional'),
('História', 'Obras sobre eventos históricos e civilizações'),
('Autoajuda', 'Livros para desenvolvimento pessoal e profissional'),
('Tecnologia', 'Livros sobre programação, TI e inovação tecnológica');

-- Inserindo editoras
INSERT INTO EDITORA (nome, telefone) VALUES
('Editora Arqueiro', '(11) 1234-5678'),
('Companhia das Letras', '(11) 2345-6789'),
('Aleph', '(11) 3456-7890'),
('Novatec', '(11) 4567-8901'),
('HarperCollins', '(11) 5678-9012');

-- Inserindo autores
INSERT INTO AUTOR (nome, nacionalidade) VALUES
('Andy Weir', 'Americana'),
('Yuval Noah Harari', 'Israelense'),
('James Clear', 'Americana'),
('Robert C. Martin', 'Americana'),
('Clarice Lispector', 'Brasileira');

-- Inserindo usuários
INSERT INTO USUARIO (nome, email, tipo_usuario, data_cadastro, logradouro, numero, cidade, estado) VALUES
('Maria Silva', 'maria.silva@email.com', 'Estudante', '2024-01-15', 'Rua das Flores', '123', 'São Paulo', 'SP'),
('João Santos', 'joao.santos@email.com', 'Professor', '2024-02-20', 'Avenida Paulista', '456', 'São Paulo', 'SP'),
('Ana Oliveira', 'ana.oliveira@email.com', 'Comunidade', '2024-03-10', 'Rua Augusta', '789', 'São Paulo', 'SP'),
('Pedro Costa', 'pedro.costa@email.com', 'Estudante', '2024-01-25', 'Alameda Santos', '321', 'São Paulo', 'SP');

-- Inserindo telefones
INSERT INTO TELEFONE (id_usuario, numero, tipo) VALUES
(1, '(11) 99999-1111', 'Celular'),
(1, '(11) 3333-4444', 'Residencial'),
(2, '(11) 99999-2222', 'Celular'),
(3, '(11) 99999-3333', 'Celular'),
(4, '(11) 99999-4444', 'Celular');

-- Inserindo livros
INSERT INTO LIVRO (isbn, titulo, ano_publicacao, tipo_acervo, disponibilidade, id_categoria, id_editora) VALUES
('978-855-080-148-3', 'O Homem mais Rico da Babilônia', 2017, 'Ambos', TRUE, 4, 1),
('978-853-593-425-5', 'Sapiens: Uma Breve História da Humanidade', 2014, 'Digital', TRUE, 3, 2),
('978-855-100-543-9', 'Hábitos Atômicos', 2019, 'Físico', TRUE, 4, 3),
('978-857-608-267-0', 'Código Limpo', 2009, 'Digital', TRUE, 5, 4),
('978-655-838-047-9', 'A Hora da Estrela', 1977, 'Físico', TRUE, 2, 5);

-- Inserindo relação livro-autor
INSERT INTO LIVRO_AUTOR (id_livro, id_autor) VALUES
(1, 1), -- Andy Weir - O Homem mais Rico da Babilônia
(2, 2), -- Yuval Harari - Sapiens
(3, 3), -- James Clear - Hábitos Atômicos
(4, 4), -- Robert Martin - Código Limpo
(5, 5); -- Clarice Lispector - A Hora da Estrela

-- Inserindo empréstimos
INSERT INTO EMPRESTIMO (data_emprestimo, data_devolucao_prevista, data_devolucao_real, status, valor_multa, id_usuario, id_livro) VALUES
('2024-03-01', '2024-03-15', '2024-03-14', 'Devolvido', 0.00, 1, 1),
('2024-03-10', '2024-03-24', NULL, 'Ativo', 0.00, 2, 2),
('2024-02-28', '2024-03-13', NULL, 'Atrasado', 5.50, 3, 3),
('2024-03-05', '2024-03-19', '2024-03-18', 'Devolvido', 0.00, 4, 4);

-- Inserindo multas
INSERT INTO MULTA (valor, data_geracao, data_pagamento, status, id_usuario, id_emprestimo) VALUES
(5.50, '2024-03-14', NULL, 'Pendente', 3, 3),
(2.00, '2024-02-20', '2024-02-25', 'Paga', 1, 1);

-- Inserindo reservas
INSERT INTO RESERVA (data_reserva, data_expiracao, status, id_usuario, id_livro) VALUES
('2024-03-20', '2024-03-27', 'Ativa', 1, 3),
('2024-03-18', '2024-03-25', 'Concluída', 2, 1);

-- Inserindo avaliações
INSERT INTO AVALIACAO (nota, comentario, data_avaliacao, id_usuario, id_livro) VALUES
(5, 'Livro incrível! Mudou minha perspectiva sobre finanças.', '2024-03-15', 1, 1),
(4, 'Muito bom, mas um pouco denso em alguns capítulos.', '2024-03-12', 2, 2),
(5, 'Excelente para desenvolvedores que querem melhorar seu código.', '2024-03-19', 4, 4);

-- Inserindo clubes de leitura
INSERT INTO CLUBE_LEITURA (nome, descricao, dia_reuniao, horario, local) VALUES
('Clube de Ficção Científica', 'Discussão mensal sobre os melhores livros de FC', 'Sábado', '15:00:00', 'Sala de Reuniões 1'),
('Clube de Desenvolvimento Pessoal', 'Focado em autoajuda e crescimento pessoal', 'Quarta', '19:00:00', 'Sala Virtual');

-- Inserindo participações em clubes
INSERT INTO PARTICIPA_CLUBE (id_clube, id_usuario, data_entrada) VALUES
(1, 1, '2024-02-01'),
(1, 2, '2024-02-01'),
(2, 1, '2024-02-15'),
(2, 3, '2024-03-01');
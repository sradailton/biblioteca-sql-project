USE biblioteca_digital;

-- Inserindo mais dados para testes
INSERT INTO USUARIO (nome, email, tipo_usuario, data_cadastro, cidade, estado, status) VALUES
('Carla Rodrigues', 'carla.rodrigues@email.com', 'Professor', '2024-03-01', 'Rio de Janeiro', 'RJ', 'Ativo'),
('Marcos Oliveira', 'marcos.oliveira@email.com', 'Estudante', '2024-02-15', 'Belo Horizonte', 'MG', 'Ativo');

-- Mais livros
INSERT INTO LIVRO (isbn, titulo, ano_publicacao, tipo_acervo, disponibilidade, id_categoria, id_editora) VALUES
('978-854-221-227-9', '1984', 1949, 'Físico', TRUE, 1, 2),
('978-853-591-484-4', 'O Conto da Aia', 1985, 'Digital', TRUE, 1, 2);

-- Consulta complexa: Relatório completo da biblioteca
SELECT 
    'Total Usuários' AS 'Métrica',
    COUNT(*) AS 'Valor'
FROM USUARIO
WHERE status = 'Ativo'

UNION ALL

SELECT 
    'Total Livros',
    COUNT(*)
FROM LIVRO
WHERE disponibilidade = TRUE

UNION ALL

SELECT 
    'Empréstimos Ativos',
    COUNT(*)
FROM EMPRESTIMO
WHERE status = 'Ativo'

UNION ALL

SELECT 
    'Multas Pendentes',
    COUNT(*)
FROM MULTA
WHERE status = 'Pendente'

UNION ALL

SELECT 
    'Avaliações Realizadas',
    COUNT(*)
FROM AVALIACAO;
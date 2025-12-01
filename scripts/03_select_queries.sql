USE biblioteca_digital;

-- Consulta 1: Livros disponíveis para empréstimo com informações de autores
SELECT 
    l.titulo AS 'Título',
    l.isbn AS 'ISBN',
    c.nome AS 'Categoria',
    e.nome AS 'Editora',
    GROUP_CONCAT(a.nome SEPARATOR ', ') AS 'Autores'
FROM LIVRO l
JOIN CATEGORIA c ON l.id_categoria = c.id_categoria
JOIN EDITORA e ON l.id_editora = e.id_editora
JOIN LIVRO_AUTOR la ON l.id_livro = la.id_livro
JOIN AUTOR a ON la.id_autor = a.id_autor
WHERE l.disponibilidade = TRUE
GROUP BY l.id_livro
ORDER BY l.titulo;

-- Consulta 2: Empréstimos ativos e atrasados com informações dos usuários
SELECT 
    u.nome AS 'Usuário',
    u.tipo_usuario AS 'Tipo',
    l.titulo AS 'Livro',
    e.data_emprestimo AS 'Data Empréstimo',
    e.data_devolucao_prevista AS 'Data Devolução',
    e.status AS 'Status',
    e.valor_multa AS 'Multa'
FROM EMPRESTIMO e
JOIN USUARIO u ON e.id_usuario = u.id_usuario
JOIN LIVRO l ON e.id_livro = l.id_livro
WHERE e.status IN ('Ativo', 'Atrasado')
ORDER BY e.data_devolucao_prevista;

-- Consulta 3: Média de avaliações por livro
SELECT 
    l.titulo AS 'Livro',
    ROUND(AVG(a.nota), 2) AS 'Nota Média',
    COUNT(a.id_avaliacao) AS 'Total Avaliações',
    c.nome AS 'Categoria'
FROM LIVRO l
LEFT JOIN AVALIACAO a ON l.id_livro = a.id_livro
JOIN CATEGORIA c ON l.id_categoria = c.id_categoria
GROUP BY l.id_livro
HAVING COUNT(a.id_avaliacao) > 0
ORDER BY AVG(a.nota) DESC;

-- Consulta 4: Usuários com multas pendentes
SELECT 
    u.nome AS 'Usuário',
    u.email AS 'Email',
    COUNT(m.id_multa) AS 'Multas Pendentes',
    SUM(m.valor) AS 'Valor Total Devido'
FROM USUARIO u
JOIN MULTA m ON u.id_usuario = m.id_usuario
WHERE m.status = 'Pendente'
GROUP BY u.id_usuario
HAVING COUNT(m.id_multa) > 0;

-- Consulta 5: Clubes de leitura e seus membros
SELECT 
    cl.nome AS 'Clube',
    cl.dia_reuniao AS 'Dia Reunião',
    cl.horario AS 'Horário',
    COUNT(pc.id_usuario) AS 'Total Membros',
    GROUP_CONCAT(u.nome SEPARATOR ', ') AS 'Membros'
FROM CLUBE_LEITURA cl
LEFT JOIN PARTICIPA_CLUBE pc ON cl.id_clube = pc.id_clube
LEFT JOIN USUARIO u ON pc.id_usuario = u.id_usuario
GROUP BY cl.id_clube;
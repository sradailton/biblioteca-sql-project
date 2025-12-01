USE biblioteca_digital;

-- UPDATE 1: Atualizar o status de um empréstimo para devolvido e calcular multa
UPDATE EMPRESTIMO 
SET 
    data_devolucao_real = CURDATE(),
    status = 'Devolvido',
    valor_multa = CASE 
        WHEN CURDATE() > data_devolucao_prevista THEN 
            DATEDIFF(CURDATE(), data_devolucao_prevista) * 0.50
        ELSE 0.00
    END
WHERE id_emprestimo = 2;

-- UPDATE 2: Atualizar o telefone de um usuário
UPDATE TELEFONE 
SET numero = '(11) 98888-7777' 
WHERE id_usuario = 1 AND tipo = 'Celular';

-- UPDATE 3: Marcar uma multa como paga
UPDATE MULTA 
SET 
    status = 'Paga',
    data_pagamento = CURDATE()
WHERE id_multa = 1;

-- UPDATE 4: Alterar a disponibilidade de um livro após empréstimo
UPDATE LIVRO 
SET disponibilidade = FALSE 
WHERE id_livro = 2;

-- UPDATE 5: Atualizar o status de uma reserva para expirada
UPDATE RESERVA 
SET status = 'Expirada' 
WHERE data_expiracao < CURDATE() AND status = 'Ativa';
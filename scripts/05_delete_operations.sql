USE biblioteca_digital;

-- DELETE 1: Remover uma avaliação específica de um usuário
DELETE FROM AVALIACAO 
WHERE id_usuario = 1 AND id_livro = 1;

-- DELETE 2: Remover um telefone de um usuário
DELETE FROM TELEFONE 
WHERE id_usuario = 1 AND tipo = 'Residencial';

-- DELETE 3: Cancelar uma reserva expirada
DELETE FROM RESERVA 
WHERE status = 'Expirada' AND data_expiracao < '2024-01-01';

-- DELETE 4: Remover um usuário inativo (apenas se não tiver registros dependentes)
-- Primeiro verifique se existem registros dependentes
SELECT COUNT(*) FROM EMPRESTIMO WHERE id_usuario = 4 AND status != 'Devolvido';

-- Se não houver empréstimos ativos, pode remover
DELETE FROM USUARIO 
WHERE id_usuario = 4 AND status = 'Inativo';

-- DELETE 5: Remover participação em clube de leitura
DELETE FROM PARTICIPA_CLUBE 
WHERE id_usuario = 3 AND id_clube = 2;
SELECT h.nome, COUNT(r.id_reserva) AS total_reservas
FROM hospedes h
INNER JOIN reservas r
ON h.id_hospede = r.id_hospede
GROUP BY h.nome
ORDER BY total_reservas DESC;

SELECT DATE_FORMAT(data_pagamento, '%Y-%m') AS mes,
SUM(valor) AS faturamento
FROM pagamentos
GROUP BY mes;

SELECT s.nome,
SUM(hs.quantidade) AS total_consumido
FROM hospedagem_servicos hs
INNER JOIN servicos s
ON hs.id_servico = s.id_servico
GROUP BY s.nome;

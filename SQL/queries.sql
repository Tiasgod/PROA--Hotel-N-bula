-- 1. QUARTOS DISPONÍVEIS EM DETERMINADO PERÍODO

SELECT q.id_quarto,
       q.numero,
       q.tipo,
       q.preco_diaria
FROM quartos q
WHERE q.id_quarto NOT IN (
    SELECT r.id_quarto
    FROM reservas r
    WHERE (
        '2026-06-10' BETWEEN r.data_checkin AND r.data_checkout
        OR
        '2026-06-15' BETWEEN r.data_checkin AND r.data_checkout
    )
    AND r.status <> 'Cancelada'
);

-- 2. HÓSPEDES QUE MAIS REALIZARAM RESERVAS

SELECT h.nome,
       COUNT(r.id_reserva) AS total_reservas
FROM hospedes h
INNER JOIN reservas r
ON h.id_hospede = r.id_hospede
GROUP BY h.nome
ORDER BY total_reservas DESC;

-- 3. FATURAMENTO POR MÊS

SELECT DATE_FORMAT(data_pagamento, '%Y-%m') AS mes,
       SUM(valor) AS faturamento
FROM pagamentos
WHERE status = 'Pago'
GROUP BY mes
ORDER BY mes;

-- 4. SERVIÇOS EXTRAS MAIS CONSUMIDOS

SELECT s.nome,
       SUM(hs.quantidade) AS total_consumido
FROM hospedagem_servicos hs
INNER JOIN servicos s
ON hs.id_servico = s.id_servico
GROUP BY s.nome
ORDER BY total_consumido DESC;

-- 5. QUARTOS COM MELHORES AVALIAÇÕES

SELECT q.numero,
       q.tipo,
       AVG(a.nota) AS media_avaliacao
FROM quartos q
INNER JOIN avaliacoes a
ON q.id_quarto = a.id_quarto
GROUP BY q.numero, q.tipo
ORDER BY media_avaliacao DESC;

-- 6. RESERVAS CANCELADAS

SELECT id_reserva,
       id_hospede,
       id_quarto,
       data_checkin,
       data_checkout,
       status
FROM reservas
WHERE status = 'Cancelada';

-- 7. QUANTIDADE DE HOSPEDAGENS ATENDIDAS

SELECT f.nome,
       COUNT(hf.id_hospedagem) AS total_hospedagens
FROM funcionarios f
INNER JOIN hospedagem_funcionarios hf
ON f.id_funcionario = hf.id_funcionario
GROUP BY f.nome
ORDER BY total_hospedagens DESC;
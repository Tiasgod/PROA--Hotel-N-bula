SELECT q.numero,
AVG(a.nota) AS media_avaliacao
FROM quartos q
INNER JOIN avaliacoes a
ON q.id_quarto = a.id_quarto
GROUP BY q.numero
ORDER BY media_avaliacao DESC;

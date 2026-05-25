INSERT INTO hospedes (nome, email, senha, cpf)
VALUES
('Titi', 'titiobrabo@hotmail.com', 'titi123', '111.111.111-11'),
('Ani', 'anisilvestre@hotmail.com', 'ani123', '222.222.222-22');

INSERT INTO quartos (numero, tipo, capacidade, preco_diaria, andar)
VALUES
(101, 'Standard', 2, 250.00, 1),
(202, 'Luxo', 4, 550.00, 2);

INSERT INTO servicos (nome, descricao, valor)
VALUES
('Café da manhã', 'Buffet completo', 45.00),
('Lavanderia', 'Serviço de roupas', 80.00);

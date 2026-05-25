CREATE DATABASE hotel_nebula;
USE hotel_nebula;

CREATE TABLE hospedes (
    id_hospede INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    senha INT,
    cpf VARCHAR(14),
    data_nascimento DATE,
    telefone VARCHAR(20),
    nacionalidade VARCHAR(50)
);


CREATE TABLE quartos (
    id_quarto INT AUTO_INCREMENT PRIMARY KEY,
    numero INT NOT NULL,
    tipo VARCHAR(50),
    capacidade INT,
    preco_diaria FLOAT,
    status VARCHAR(30),
    andar INT
);


CREATE TABLE reservas (
    id_reserva INT AUTO_INCREMENT PRIMARY KEY,
    id_quarto INT,
    data_checkin DATE,
    data_checkout DATE,
    status VARCHAR(30),
    id_confirmacao INT,
    id_hospede INT,

    FOREIGN KEY (id_quarto) REFERENCES quartos(id_quarto),
    FOREIGN KEY (id_hospede) REFERENCES hospedes(id_hospede)
);


CREATE TABLE hospedagens (
    id_hospedagem INT AUTO_INCREMENT PRIMARY KEY,
    checkin_real DATETIME,
    checkout_real DATETIME,
    id_confirmacao INT,
    id_reserva INT,

    FOREIGN KEY (id_reserva) REFERENCES reservas(id_reserva)
);


CREATE TABLE pagamentos (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    valor FLOAT,
    metodo VARCHAR(50),
    id_confirmacao INT,
    id_hospedagem INT,

    FOREIGN KEY (id_hospedagem) REFERENCES hospedagens(id_hospedagem)
);


CREATE TABLE servicos (
    id_servicos INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    descricao VARCHAR(255),
    valor FLOAT,
    disponibilidade BOOLEAN
);


CREATE TABLE feedbacks (
    id_feedback INT AUTO_INCREMENT PRIMARY KEY,
    id_hospede INT,
    id_quarto INT,
    nota FLOAT,
    comentario VARCHAR(255),
    data_feedback DATE,

    FOREIGN KEY (id_hospede) REFERENCES hospedes(id_hospede),
    FOREIGN KEY (id_quarto) REFERENCES quartos(id_quarto)
);

CREATE TABLE funcionarios (
    id_funcionario INT AUTO_INCREMENT PRIMARY KEY,
    cargo VARCHAR(50),
    nome VARCHAR(100),
    data_admissao DATE
);
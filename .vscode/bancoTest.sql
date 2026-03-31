CREATE DATABASE IF NOT EXISTS bercario;
USE bercario;
CREATE TABLE maes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    endereco VARCHAR(200),
    telefone VARCHAR(15),
    data_nascimento DATE
);
CREATE TABLE medicos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    crm VARCHAR(9) UNIQUE NOT NULL,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(15),
    especialidade VARCHAR(100)
);

CREATE TABLE bebes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE,
    peso DECIMAL(5,2),
    altura DECIMAL(5,2),
    id_mae INT,
    id_medico INT,
    FOREIGN KEY (id_mae) REFERENCES maes(id),
    FOREIGN KEY (id_medico) REFERENCES medicos(id)
);

INSERT INTO maes (nome, endereco, telefone, data_nascimento)
VALUES ('Ana Silva', 'Rua A, 123', '11999', '1990-05-10');
INSERT INTO medicos (crm, nome, telefone, especialidade)
VALUES ('12345', 'Dr. João', '1198888', 'Obstetra');
INSERT INTO bebes (nome, data_nascimento, peso, altura, id_mae, id_medico)
VALUES ('Pedro', '2026-03-01', 3.200, 50.0, 1, 1);


CREATE DATABASE IF NOT EXISTS atividade_pets;

USE atividade_pets;

CREATE TABLE IF NOT EXISTS tutores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS pets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especie VARCHAR(100) NOT NULL,
    tutorId INT NULL,

    CONSTRAINT fk_pets_tutores
    FOREIGN KEY (tutorId)
    REFERENCES tutores(id)
    ON DELETE SET NULL
);

INSERT INTO tutores (nome, telefone)
VALUES
('João Silva', '47999999999'),
('Maria Souza', '47988888888'),
('Pedro Santos', '47977777777');

INSERT INTO pets (nome, especie, tutorId)
VALUES
('Thor', 'Cachorro', 1),
('Nina', 'Coelho', 3),
('Mel', 'Gato', 2),
('Rex', 'Cachorro', 1);

SELECT * FROM tutores;

SELECT * FROM pets;

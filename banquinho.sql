
CREATE DATABASE IF NOT EXISTS atividade_pets;

USE atividade_pets;

CREATE TABLE tutores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20) NOT NULL
);

CREATE TABLE pets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especie VARCHAR(50) NOT NULL,
    tutorId INT NOT NULL,

    FOREIGN KEY (tutorId) REFERENCES tutores(id)
);

INSERT INTO tutores (nome, telefone) VALUES
('João Silva', '47999999999'),
('Maria Oliveira', '47988888888'),
('Pedro Santos', '47977777777');

INSERT INTO pets (nome, especie, tutorId) VALUES
('Thor', 'Cachorro', 1),
('Mimi', 'Gato', 1),
('Luna', 'Gato', 2),
('Bob', 'Cachorro', 3);

SELECT * FROM tutores;
SELECT * FROM pets;

CREATE USER IF NOT exists 'atividade_pets'@'localhost'
identified by 'atividade_pets';

alter user 'atividade_pets'@'localhost' identified by 'atividade_pets';

grant select, insert, update, delete
on atividade_pets.*
to 'atividade_pets'@'localhost';




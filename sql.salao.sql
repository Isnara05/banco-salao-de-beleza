
DROP DATABASE IF EXISTS salao;

CREATE DATABASE salao;

USE salao;


CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50),
    telefone VARCHAR(20)
);


CREATE TABLE servicos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50),
    preco DECIMAL(10,2)
);


CREATE TABLE agendamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT,
    servico_id INT,
    data DATE,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id),
    FOREIGN KEY (servico_id) REFERENCES servicos(id)
);

INSERT INTO clientes (nome, telefone) VALUES
('Maria', '11999999999'),
('Ana', '11988888888'),
('carla', '11977777777');


INSERT INTO servicos (nome, preco) VALUES
('Corte', 50.00),
('Escova', 40.00),
('Manicure', 30.00);

INSERT INTO agendamentos (cliente_id, servico_id, data) VALUES
(1, 1, '2026-03-30'),
(2, 2, '2026-03-31'),
(3, 3, '2026-04-01');


SELECT * FROM clientes;
SELECT * FROM servicos;
SELECT * FROM agendamentos;


SELECT 
    clientes.nome as cliente,
    servicos.nome as servico,
    agendamentos.data
FROM agendamentos
JOIN clientes ON agendamentos.cliente_id = clientes.id
JOIN servicos ON agendamentos.servico_id = servicos.id;

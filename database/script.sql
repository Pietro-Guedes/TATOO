CREATE DATABASE IF NOT EXISTS tatoo;
USE tatoo;

CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL
);

CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(255) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR (100)
);

CREATE TABLE projetos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    estilo VARCHAR(10) NOT NULL,
    local_corpo VARCHAR(50),
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

CREATE TABLE sessoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    projeto_id INT NOT NULL,
    data_sessao DATETIME NOT NULL,
    observacao VARCHAR(100),
    FOREIGN KEY (projeto_id) REFERENCES projetos(id)
);

INSERT INTO usuarios (nome, email, senha) VALUES
("Administrador", "admin@oficina.com", "$2b$10$RLJXYpsTA/Y8WdDAV/Awxu1Bot2G6jFVpHQ06M3cph9puBeFEkB0q"),
("Carlos Tatuador", "carlos@oficina.com", "$2b$10$RLJXYpsTA/Y8WdDAV/Awxu1Bot2G6jFVpHQ06M3cph9puBeFEkB0q"),
("Fabiana Atendente", "fabiana@oficina.com", "$2b$10$RLJXYpsTA/Y8WdDAV/Awxu1Bot2G6jFVpHQ06M3cph9puBeFEkB0q");

INSERT INTO clientes (nome, cpf, telefone, email) VALUES
("Pedro Correa","b9332f3140efaf757e4d684975ef3365", "(11)95729-0221", "pedro.correa@email.com"),
("Mariano Barbosa", "be4f639df4cd927594a5e3084b540dc1", "(11)95101-6804", "mariano.barbosa@email.com"),
("Pedro Oliveira", "65eea67226931d6bc95e431330183923", "(11)97376-9638", "pedro.oliveira@email.com");

INSERT INTO projetos (cliente_id, estilo, local_corpo) VALUES 
(1, "Realista", "Perna"),
(2, "Clássico", "Braço"),
(3, "Modernidade", "Pescoço");

INSERT INTO sessoes (projeto_id, data_sessao, observacao) VALUES
(9, "2026-11-05 09:00:00", "Tatuagem de leão"),
(7, "2026-10-20 14:30:00", "Tatuagem de cachorro"),
(9, "2026-10-28 08:00:00", "Tatuagem de tribal");
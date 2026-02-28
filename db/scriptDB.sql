-- Criação da base de dados
CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

-- Tabela de usuários
CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    cargo VARCHAR(50) NOT NULL,
    foto VARCHAR(255),
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela de pacientes
CREATE TABLE pacientes (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    sexo ENUM('Masculino','Feminino') NOT NULL,
    data_nascimento DATE NOT NULL,
    telefone VARCHAR(20),
    endereco VARCHAR(255),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela de profissionais (médicos, enfermeiros, etc.)
CREATE TABLE profissionais (
    id_profissional INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50) NOT NULL,
    especialidade VARCHAR(100),
    departamento_id INT,
    foto VARCHAR(255),
    FOREIGN KEY (departamento_id) REFERENCES departamentos(id_departamento)
);

-- Tabela de departamentos
CREATE TABLE departamentos (
    id_departamento INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(255)
);

-- Tabela de consultas realizadas
CREATE TABLE consultas (
    id_consulta INT AUTO_INCREMENT PRIMARY KEY,
    paciente_id INT NOT NULL,
    medico_id INT NOT NULL,
    data_hora DATETIME NOT NULL,
    status ENUM('Realizada','Cancelada','Pendente') DEFAULT 'Pendente',
    observacoes TEXT,
    FOREIGN KEY (paciente_id) REFERENCES pacientes(id_paciente),
    FOREIGN KEY (medico_id) REFERENCES profissionais(id_profissional)
);

-- Tabela de marcação de consultas futuras
CREATE TABLE marcacoes_consulta (
    id_marcacao INT AUTO_INCREMENT PRIMARY KEY,
    paciente_id INT NOT NULL,
    medico_id INT NOT NULL,
    data_hora DATETIME NOT NULL,
    status ENUM('Agendada','Cancelada','Concluída') DEFAULT 'Agendada',
    FOREIGN KEY (paciente_id) REFERENCES pacientes(id_paciente),
    FOREIGN KEY (medico_id) REFERENCES profissionais(id_profissional)
);

-- Tabela de quartos
CREATE TABLE quartos (
    id_quarto INT AUTO_INCREMENT PRIMARY KEY,
    numero VARCHAR(10) NOT NULL,
    tipo ENUM('Normal','UTI','Isolamento') NOT NULL,
    departamento_id INT,
    FOREIGN KEY (departamento_id) REFERENCES departamentos(id_departamento)
);

-- Tabela de internamentos
CREATE TABLE internamentos (
    id_internamento INT AUTO_INCREMENT PRIMARY KEY,
    paciente_id INT NOT NULL,
    quarto_id INT NOT NULL,
    data_entrada DATETIME NOT NULL,
    data_saida DATETIME,
    motivo VARCHAR(255),
    FOREIGN KEY (paciente_id) REFERENCES pacientes(id_paciente),
    FOREIGN KEY (quarto_id) REFERENCES quartos(id_quarto)
);

-- Tabela de exames
CREATE TABLE exames (
    id_exame INT AUTO_INCREMENT PRIMARY KEY,
    paciente_id INT NOT NULL,
    tipo_exame VARCHAR(100) NOT NULL,
    resultado TEXT,
    data_exame DATETIME NOT NULL,
    FOREIGN KEY (paciente_id) REFERENCES pacientes(id_paciente)
);

-- Tabela de receitas médicas
CREATE TABLE receitas (
    id_receita INT AUTO_INCREMENT PRIMARY KEY,
    paciente_id INT NOT NULL,
    medico_id INT NOT NULL,
    descricao TEXT NOT NULL,
    data_emissao DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (paciente_id) REFERENCES pacientes(id_paciente),
    FOREIGN KEY (medico_id) REFERENCES profissionais(id_profissional)
);

-- Tabela de pagamentos
CREATE TABLE pagamentos (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    paciente_id INT NOT NULL,
    tipo_pagamento VARCHAR(50) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    data_pagamento DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (paciente_id) REFERENCES pacientes(id_paciente)
);

-- Tabela de logs de acesso
CREATE TABLE logs_acesso (
    id_log INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    acao VARCHAR(255) NOT NULL,
    data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
    ip VARCHAR(45),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id_usuario)
);

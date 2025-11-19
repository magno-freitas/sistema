-- ================================================================
-- EXEMPLOS DE SCRIPTS SQL PARA DIFERENTES TEMAS SAEP
-- Base: saep_db
-- ================================================================

-- ================================================================
-- 1. BIBLIOTECA
-- ================================================================

CREATE DATABASE IF NOT EXISTS saep_db_biblioteca;
USE saep_db_biblioteca;

CREATE TABLE usuarios (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    role VARCHAR(20) DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE generos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE,
    descricao TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE livros (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(255) NOT NULL,
    autor VARCHAR(150) NOT NULL,
    isbn VARCHAR(20),
    genero_id BIGINT,
    copias INT DEFAULT 1,
    copias_total INT DEFAULT 1,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (genero_id) REFERENCES generos(id)
);

CREATE TABLE emprestimos_devolucoes (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    livro_id BIGINT NOT NULL,
    usuario_id BIGINT NOT NULL,
    data_emprestimo TIMESTAMP,
    data_devolucao_prevista TIMESTAMP,
    data_devolucao_real TIMESTAMP,
    tipo VARCHAR(20), -- EMPRESTIMO ou DEVOLUCAO
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (livro_id) REFERENCES livros(id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Dados de exemplo
INSERT INTO usuarios (username, password, email, role) VALUES
('admin', '$2a$10$...', 'admin@biblioteca.com', 'ADMIN'),
('usuario1', '$2a$10$...', 'user1@biblioteca.com', 'USER'),
('usuario2', '$2a$10$...', 'user2@biblioteca.com', 'USER');

INSERT INTO generos (nome, descricao) VALUES
('Ficção Científica', 'Livros de ficção científica'),
('Romance', 'Livros de romance'),
('Mistério', 'Livros de mistério');

INSERT INTO livros (titulo, autor, isbn, genero_id, copias, copias_total) VALUES
('Duna', 'Frank Herbert', '978-0441172719', 1, 3, 3),
('O Cortiço', 'Aluísio Azevedo', '978-8535934273', 2, 2, 2),
('Assassinato no Expresso do Oriente', 'Agatha Christie', '978-8501086379', 3, 1, 2);

INSERT INTO emprestimos_devolucoes (livro_id, usuario_id, data_emprestimo, data_devolucao_prevista, tipo) VALUES
(1, 1, NOW(), DATE_ADD(NOW(), INTERVAL 14 DAY), 'EMPRESTIMO'),
(2, 2, NOW(), DATE_ADD(NOW(), INTERVAL 14 DAY), 'EMPRESTIMO'),
(3, 3, NOW(), DATE_ADD(NOW(), INTERVAL 14 DAY), 'EMPRESTIMO');

-- ================================================================
-- 2. CLÍNICA
-- ================================================================

CREATE DATABASE IF NOT EXISTS saep_db_clinica;
USE saep_db_clinica;

CREATE TABLE usuarios (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    role VARCHAR(20) DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE especialidades (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE,
    descricao TEXT
);

CREATE TABLE pacientes (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(150) NOT NULL,
    cpf VARCHAR(14) UNIQUE,
    telefone VARCHAR(20),
    email VARCHAR(100),
    data_nascimento DATE,
    especialidade_id BIGINT,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (especialidade_id) REFERENCES especialidades(id)
);

CREATE TABLE consultas (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    paciente_id BIGINT NOT NULL,
    especialidade_id BIGINT NOT NULL,
    data_consulta TIMESTAMP NOT NULL UNIQUE,
    tipo VARCHAR(50), -- AGENDADA ou CONCLUIDA
    diagnostico TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (paciente_id) REFERENCES pacientes(id),
    FOREIGN KEY (especialidade_id) REFERENCES especialidades(id)
);

-- Dados de exemplo
INSERT INTO usuarios (username, password, email, role) VALUES
('admin', '$2a$10$...', 'admin@clinica.com', 'ADMIN'),
('recepcao', '$2a$10$...', 'recepcao@clinica.com', 'USER'),
('medico1', '$2a$10$...', 'medico1@clinica.com', 'USER');

INSERT INTO especialidades (nome, descricao) VALUES
('Cardiologia', 'Especialidade de coração'),
('Dermatologia', 'Especialidade de pele'),
('Ortopedia', 'Especialidade de ossos');

INSERT INTO pacientes (nome, cpf, telefone, email, data_nascimento, especialidade_id) VALUES
('João Silva', '123.456.789-00', '11999999999', 'joao@email.com', '1990-05-15', 1),
('Maria Santos', '987.654.321-00', '11988888888', 'maria@email.com', '1985-10-20', 2),
('Pedro Costa', '456.789.123-00', '11977777777', 'pedro@email.com', '1992-03-10', 3);

INSERT INTO consultas (paciente_id, especialidade_id, data_consulta, tipo) VALUES
(1, 1, NOW(), 'AGENDADA'),
(2, 2, DATE_ADD(NOW(), INTERVAL 1 DAY), 'AGENDADA'),
(3, 3, DATE_ADD(NOW(), INTERVAL 2 DAY), 'AGENDADA');

-- ================================================================
-- 3. ESCOLA
-- ================================================================

CREATE DATABASE IF NOT EXISTS saep_db_escola;
USE saep_db_escola;

CREATE TABLE usuarios (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    role VARCHAR(20) DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE turmas (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL UNIQUE,
    serie INT,
    ano INT
);

CREATE TABLE disciplinas (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE,
    descricao TEXT,
    carga_horaria INT
);

CREATE TABLE alunos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(150) NOT NULL,
    matricula VARCHAR(50) UNIQUE,
    cpf VARCHAR(14),
    data_nascimento DATE,
    turma_id BIGINT NOT NULL,
    media_geral DECIMAL(5,2),
    status VARCHAR(20) DEFAULT 'ATIVO',
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (turma_id) REFERENCES turmas(id)
);

CREATE TABLE notas (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    aluno_id BIGINT NOT NULL,
    disciplina_id BIGINT NOT NULL,
    nota DECIMAL(5,2) CHECK (nota >= 0 AND nota <= 10),
    trimestre INT,
    data_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (aluno_id) REFERENCES alunos(id),
    FOREIGN KEY (disciplina_id) REFERENCES disciplinas(id)
);

-- Dados de exemplo
INSERT INTO usuarios (username, password, email, role) VALUES
('admin', '$2a$10$...', 'admin@escola.com', 'ADMIN'),
('professor1', '$2a$10$...', 'prof1@escola.com', 'USER'),
('professor2', '$2a$10$...', 'prof2@escola.com', 'USER');

INSERT INTO turmas (nome, serie, ano) VALUES
('1º A', 1, 2024),
('2º B', 2, 2024),
('3º C', 3, 2024);

INSERT INTO disciplinas (nome, descricao, carga_horaria) VALUES
('Matemática', 'Disciplina de matemática', 120),
('Português', 'Disciplina de português', 120),
('História', 'Disciplina de história', 80);

INSERT INTO alunos (nome, matricula, cpf, data_nascimento, turma_id, status) VALUES
('Ana Silva', 'MAT001', '123.456.789-00', '2010-05-10', 1, 'ATIVO'),
('Bruno Costa', 'MAT002', '987.654.321-00', '2009-08-20', 2, 'ATIVO'),
('Carlos Santos', 'MAT003', '456.789.123-00', '2008-12-15', 3, 'ATIVO');

INSERT INTO notas (aluno_id, disciplina_id, nota, trimestre) VALUES
(1, 1, 8.5, 1),
(1, 2, 9.0, 1),
(2, 1, 7.5, 1),
(2, 3, 8.0, 1),
(3, 1, 9.5, 1),
(3, 2, 8.5, 1);

-- ================================================================
-- 4. FARMÁCIA
-- ================================================================

CREATE DATABASE IF NOT EXISTS saep_db_farmacia;
USE saep_db_farmacia;

CREATE TABLE usuarios (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    role VARCHAR(20) DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tipo_medicamentos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE,
    descricao TEXT
);

CREATE TABLE medicamentos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    principio_ativo VARCHAR(255),
    fabricante VARCHAR(150),
    tipo_medicamento_id BIGINT NOT NULL,
    data_validade DATE,
    preco DECIMAL(10,2),
    quantidade INT,
    quantidade_minima INT DEFAULT 10,
    lote VARCHAR(50),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (tipo_medicamento_id) REFERENCES tipo_medicamentos(id)
);

CREATE TABLE movimentacoes_medicamentos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    medicamento_id BIGINT NOT NULL,
    tipo VARCHAR(20), -- ENTRADA ou SAIDA
    quantidade INT,
    data_movimentacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (medicamento_id) REFERENCES medicamentos(id)
);

-- Dados de exemplo
INSERT INTO usuarios (username, password, email, role) VALUES
('admin', '$2a$10$...', 'admin@farmacia.com', 'ADMIN'),
('farmaceutico1', '$2a$10$...', 'farm1@farmacia.com', 'USER'),
('operador', '$2a$10$...', 'operador@farmacia.com', 'USER');

INSERT INTO tipo_medicamentos (nome, descricao) VALUES
('Analgésico', 'Medicamentos para dor'),
('Antibiótico', 'Medicamentos antibióticos'),
('Vitamina', 'Vitaminas e suplementos');

INSERT INTO medicamentos (nome, principio_ativo, fabricante, tipo_medicamento_id, data_validade, preco, quantidade, quantidade_minima, lote) VALUES
('Dipirona 500mg', 'Dipirona', 'Farmácia XYZ', 1, '2025-12-31', 5.50, 100, 20, 'LT001'),
('Amoxicilina 500mg', 'Amoxicilina', 'Farmácia ABC', 2, '2025-06-30', 15.00, 50, 10, 'LT002'),
('Vitamina C 1000mg', 'Vitamina C', 'Farmácia 123', 3, '2026-01-31', 20.00, 200, 50, 'LT003');

INSERT INTO movimentacoes_medicamentos (medicamento_id, tipo, quantidade) VALUES
(1, 'ENTRADA', 100),
(2, 'ENTRADA', 50),
(3, 'ENTRADA', 200);

-- ================================================================
-- 5. RESTAURANTE
-- ================================================================

CREATE DATABASE IF NOT EXISTS saep_db_restaurante;
USE saep_db_restaurante;

CREATE TABLE usuarios (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    role VARCHAR(20) DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tipo_pratos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE,
    descricao TEXT
);

CREATE TABLE pratos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    descricao TEXT,
    tipo_prato_id BIGINT NOT NULL,
    preco DECIMAL(10,2),
    tempo_preparo INT, -- em minutos
    disponivel BOOLEAN DEFAULT TRUE,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (tipo_prato_id) REFERENCES tipo_pratos(id)
);

CREATE TABLE pedidos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    numero_pedido INT UNIQUE,
    numero_mesa INT,
    prato_id BIGINT NOT NULL,
    quantidade INT,
    data_pedido TIMESTAMP,
    data_entrega TIMESTAMP,
    preco_total DECIMAL(10,2),
    status VARCHAR(50), -- PENDENTE, EM_PREPARACAO, PRONTO, ENTREGUE
    observacoes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (prato_id) REFERENCES pratos(id)
);

-- Dados de exemplo
INSERT INTO usuarios (username, password, email, role) VALUES
('admin', '$2a$10$...', 'admin@restaurante.com', 'ADMIN'),
('garcom', '$2a$10$...', 'garcom@restaurante.com', 'USER'),
('cozinha', '$2a$10$...', 'cozinha@restaurante.com', 'USER');

INSERT INTO tipo_pratos (nome, descricao) VALUES
('Entrada', 'Pratos de entrada'),
('Prato Principal', 'Pratos principais'),
('Sobremesa', 'Sobremesas');

INSERT INTO pratos (nome, descricao, tipo_prato_id, preco, tempo_preparo) VALUES
('Bruschetta', 'Pão com tomate e alho', 1, 12.00, 5),
('Bife com batatas', 'Bife grelhado com batatas', 2, 45.00, 20),
('Sorvete', 'Sorvete de chocolate', 3, 15.00, 2);

INSERT INTO pedidos (numero_pedido, numero_mesa, prato_id, quantidade, data_pedido, preco_total, status) VALUES
(1, 1, 1, 2, NOW(), 24.00, 'ENTREGUE'),
(2, 2, 2, 1, NOW(), 45.00, 'EM_PREPARACAO'),
(3, 3, 3, 3, NOW(), 45.00, 'PENDENTE');

-- ================================================================
-- 6. OFICINA MECÂNICA
-- ================================================================

CREATE DATABASE IF NOT EXISTS saep_db_oficina;
USE saep_db_oficina;

CREATE TABLE usuarios (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    role VARCHAR(20) DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE clientes (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(150) NOT NULL,
    cpf VARCHAR(14) UNIQUE,
    telefone VARCHAR(20),
    email VARCHAR(100),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE veiculos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    cliente_id BIGINT NOT NULL,
    placa VARCHAR(10) UNIQUE,
    marca VARCHAR(100),
    modelo VARCHAR(100),
    ano INT,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

CREATE TABLE tipo_servicos (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE,
    descricao TEXT
);

CREATE TABLE ordens_servico (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    numero_ordem VARCHAR(50) UNIQUE,
    veiculo_id BIGINT NOT NULL,
    tipo_servico_id BIGINT NOT NULL,
    data_entrada TIMESTAMP,
    data_saida TIMESTAMP,
    descricao TEXT,
    valor DECIMAL(10,2),
    status VARCHAR(50), -- EM_ANDAMENTO, CONCLUIDO, AGUARDANDO_PECA
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (veiculo_id) REFERENCES veiculos(id),
    FOREIGN KEY (tipo_servico_id) REFERENCES tipo_servicos(id)
);

-- Dados de exemplo
INSERT INTO usuarios (username, password, email, role) VALUES
('admin', '$2a$10$...', 'admin@oficina.com', 'ADMIN'),
('mecanico1', '$2a$10$...', 'mecanico1@oficina.com', 'USER'),
('recepcao', '$2a$10$...', 'recepcao@oficina.com', 'USER');

INSERT INTO clientes (nome, cpf, telefone, email) VALUES
('João Mecânico', '123.456.789-00', '11999999999', 'joao@email.com'),
('Maria Fix', '987.654.321-00', '11988888888', 'maria@email.com'),
('Pedro Reparo', '456.789.123-00', '11977777777', 'pedro@email.com');

INSERT INTO veiculos (cliente_id, placa, marca, modelo, ano) VALUES
(1, 'ABC1234', 'Fiat', 'Uno', 2020),
(2, 'XYZ5678', 'Volkswagen', 'Golf', 2019),
(3, 'DEF9012', 'Chevrolet', 'Cruze', 2021);

INSERT INTO tipo_servicos (nome, descricao) VALUES
('Mecânica Geral', 'Serviços gerais de mecânica'),
('Pintura', 'Serviços de pintura'),
('Elétrica', 'Serviços elétricos');

INSERT INTO ordens_servico (numero_ordem, veiculo_id, tipo_servico_id, data_entrada, status, valor) VALUES
('OS001', 1, 1, NOW(), 'EM_ANDAMENTO', 500.00),
('OS002', 2, 2, NOW(), 'EM_ANDAMENTO', 1500.00),
('OS003', 3, 3, NOW(), 'EM_ANDAMENTO', 800.00);

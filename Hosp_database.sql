


SET FOREIGN_KEY_CHECKS = 0;

DROP DATABASE IF EXISTS hospital_db;
CREATE DATABASE hospital_db;
USE hospital_db;









-- 1. Tabela Medico
CREATE TABLE Medico (
  id_medico INT PRIMARY KEY,
  nome VARCHAR(255),
  tipo_crm VARCHAR(50),
  registro_pessoal VARCHAR(50)
) ENGINE=INNODB;

-- 2. Tabela Especialidade (Sem FK)
CREATE TABLE Especialidade (
  id_especialidade INT PRIMARY KEY,
  nome_especialidade VARCHAR(100)
) ENGINE=INNODB;

-- 3. Tabela Convenio
CREATE TABLE Convenio (
  id_convenio INT PRIMARY KEY,
  nome VARCHAR(100),
  cnpj VARCHAR(18),
  tempo_carencia_dias INT
) ENGINE=INNODB;

-- 4. Tabela Paciente (FK para Convenio)
CREATE TABLE Paciente (
  id_paciente INT PRIMARY KEY,
  nome VARCHAR(255),
  data_nascimento DATE,
  endereco VARCHAR(255),
  telefone VARCHAR(15),
  email VARCHAR(100),
  cpf VARCHAR(14) UNIQUE,
  rg VARCHAR(20),
  id_convenio INT,
  FOREIGN KEY (id_convenio)
    REFERENCES Convenio(id_convenio)
) ENGINE=INNODB;

-- 5. Tabela Med_Especialidade (Ponte N:N entre Medico e Especialidade)
CREATE TABLE Med_Especialidade (
  id_medico INT,
  id_especialidade INT,
  PRIMARY KEY (id_medico, id_especialidade),
  FOREIGN KEY (id_medico)
    REFERENCES Medico(id_medico),
  FOREIGN KEY (id_especialidade)
    REFERENCES Especialidade(id_especialidade)
) ENGINE=INNODB;

-- 6. Tabela Medicamento
CREATE TABLE Medicamento (
  id_medicamento INT PRIMARY KEY,
  nome_medicamento VARCHAR(150)
) ENGINE=INNODB;

-- 7. Tabela Consulta (FKs para Medico, Paciente, Especialidade)
CREATE TABLE Consulta (
  id_consulta INT PRIMARY KEY,
  data_hora DATETIME,
  id_medico INT,
  id_paciente INT,
  id_especialidade_buscada INT,
  valor_consulta DECIMAL(10, 2),
  num_carteira_convenio VARCHAR(50),
  
  FOREIGN KEY (id_medico)
    REFERENCES Medico(id_medico),
  FOREIGN KEY (id_paciente)
    REFERENCES Paciente(id_paciente),
  FOREIGN KEY (id_especialidade_buscada)
    REFERENCES Especialidade(id_especialidade)
) ENGINE=INNODB;

-- 8. Tabela Receita_item (FKs para Consulta e Medicamento)
CREATE TABLE Receita_item (
  id_receita_item INT PRIMARY KEY,
  id_consulta INT,
  id_medicamento INT,
  quantidade INT,
  instrucoes_uso TEXT,
  FOREIGN KEY (id_consulta)
    REFERENCES Consulta(id_consulta),
  FOREIGN KEY (id_medicamento)
    REFERENCES Medicamento(id_medicamento)
) ENGINE=INNODB;

-- 9. Tabela Tipo_quarto
CREATE TABLE Tipo_quarto (
  id_tipo INT PRIMARY KEY,
  descricao VARCHAR(100),
  valor_diaria DECIMAL(10, 2)
) ENGINE=INNODB;

-- 10. Tabela Quarto (FK para Tipo_quarto)
CREATE TABLE Quarto (
  id_quarto INT PRIMARY KEY,
  numero VARCHAR(10),
  id_tipo INT,
  FOREIGN KEY (id_tipo)
    REFERENCES Tipo_quarto(id_tipo)
) ENGINE=INNODB;

-- 11. Tabela Enfermeiro
CREATE TABLE Enfermeiro (
  id_enfermeiro INT PRIMARY KEY,
  nome VARCHAR(255),
  cpf VARCHAR(14) UNIQUE,
  coren VARCHAR(15) UNIQUE
) ENGINE=INNODB;

-- 12. Tabela Internacao (FKs para Paciente, Medico, Quarto)
CREATE TABLE Internacao (
  id_internacao INT PRIMARY KEY,
  data_entrada DATETIME,
  data_prev_alta DATE,
  data_alta DATE,
  procedimento TEXT,
  id_paciente INT,
  id_medico INT,
  id_quarto INT,
  
  FOREIGN KEY (id_paciente)
    REFERENCES Paciente(id_paciente),
  FOREIGN KEY (id_medico)
    REFERENCES Medico(id_medico),
  FOREIGN KEY (id_quarto)
    REFERENCES Quarto(id_quarto)
) ENGINE=INNODB;

-- 13. Tabela Internacao_enfermeiro (Ponte N:N entre Internacao e Enfermeiro)
CREATE TABLE Internacao_enfermeiro (
  id_internacao INT,
  id_enfermeiro INT,
  PRIMARY KEY (id_internacao, id_enfermeiro),
  FOREIGN KEY (id_internacao)
    REFERENCES Internacao(id_internacao),
  FOREIGN KEY (id_enfermeiro)
    REFERENCES Enfermeiro(id_enfermeiro)
) ENGINE=INNODB;

PARTE 3 - Alimentando o banco de dados

SET FOREIGN_KEY_CHECKS = 1;

USE hospital_db;

-- #############################################
-- # 1. DADOS ESSENCIAIS (Tipo_quarto, Convenio, Especialidade)
-- #############################################

-- 9. Tipo_quarto
INSERT INTO Tipo_quarto (id_tipo, descricao, valor_diaria) VALUES
(1, 'Apartamento', 450.00),
(2, 'Quarto Duplo', 300.00),
(3, 'Enfermaria', 150.00),
(4, 'Suite Master', 650.00);

-- 3. Convenio (4 convênios)
INSERT INTO Convenio (id_convenio, nome, cnpj, tempo_carencia_dias) VALUES
(1001, 'Saúde Total', '11.111.111/0001-11', 90),
(1002, 'Bem Estar Saúde', '22.222.222/0001-22', 180),
(1003, 'Vida Melhor', '33.333.333/0001-33', 30),
(1004, 'Plano Popular', '44.444.444/0001-44', 120);

-- 2. Especialidade (7 especialidades)
INSERT INTO Especialidade (id_especialidade, nome_especialidade) VALUES
(201, 'Pediatria'),
(202, 'Clínica Geral'),
(203, 'Gastrenterologia'),
(204, 'Dermatologia'),
(205, 'Cardiologia'),
(206, 'Ortopedia'),
(207, 'Neurologia');

-- 6. Medicamento
INSERT INTO Medicamento (id_medicamento, nome_medicamento) VALUES
(301, 'Amoxicilina'),
(302, 'Dipirona'),
(303, 'Omeprazol'),
(304, 'Ibuprofeno'),
(305, 'Sinvastatina'),
(306, 'Propranolol'),
(307, 'Cefalexina'),
(308, 'Paracetamol');

-- #############################################
-- # 2. DADOS DE PROFISSIONAIS E QUARTOS
-- #############################################


-- 1. Medico (10 médicos)
INSERT INTO Medico (id_medico, nome, tipo_crm, registro_pessoal) VALUES
(401, 'Dr. Ana Costa', 'CRM-SP', 'SP-123456'),
(402, 'Dr. Bruno Souza', 'CRM-RJ', 'RJ-987654'),
(403, 'Dr. Carla Lima', 'CRM-MG', 'MG-543210'),
(404, 'Dr. Daniel Alves', 'CRM-BA', 'BA-678901'),
(405, 'Dra. Elisa Nunes', 'CRM-PR', 'PR-234567'),
(406, 'Dr. Fernando Gomes', 'CRM-SP', 'SP-345678'),
(407, 'Dra. Juliana Reis', 'CRM-SC', 'SC-890123'),
(408, 'Dr. Lucas Pereira', 'CRM-PE', 'PE-456789'),
(409, 'Dra. Marcia Dantas', 'CRM-SP', 'SP-567890'),
(410, 'Dr. Roberto Barros', 'CRM-RJ', 'RJ-109876');

-- 5. Med_Especialidade (Relação N:N Médico - Especialidade)
INSERT INTO Med_Especialidade (id_medico, id_especialidade) VALUES
(401, 201), -- Pediatria
(402, 202), -- Clínica Geral
(403, 203), -- Gastrenterologia
(404, 204), -- Dermatologia
(405, 205), -- Cardiologia
(406, 206), -- Ortopedia
(407, 207), -- Neurologia
(408, 202), -- Clínica Geral
(409, 201), -- Pediatria
(410, 205), -- Cardiologia
(401, 202), -- Ana Costa: Pediatria e Clínica Geral
(407, 202); -- Juliana Reis: Neurologia e Clínica Geral

-- 11. Enfermeiro (10 profissionais)
INSERT INTO Enfermeiro (id_enfermeiro, nome, cpf, coren) VALUES
(501, 'Enf. Patricia Oliveira', '555.555.555-55', 'COREN-SP-111111'),
(502, 'Enf. Rafael Silva', '666.666.666-66', 'COREN-SP-222222'),
(503, 'Enf. Sandra Martins', '777.777.777-77', 'COREN-SP-333333'),
(504, 'Enf. Thiago Santos', '888.888.888-88', 'COREN-SP-444444'),
(505, 'Enf. Vanessa Costa', '999.999.999-99', 'COREN-SP-555555'),
(506, 'Enf. Alex Souza', '111.222.333-44', 'COREN-RJ-666666'),
(507, 'Enf. Bruna Rocha', '222.333.444-55', 'COREN-RJ-777777'),
(508, 'Enf. Carlos Mendes', '333.444.555-66', 'COREN-MG-888888'),
(509, 'Enf. Diana Lopes', '444.555.666-77', 'COREN-MG-999999'),
(510, 'Enf. Eduardo Pires', '555.666.777-88', 'COREN-SP-101010');

-- 10. Quarto (3 quartos)
INSERT INTO Quarto (id_quarto, numero, id_tipo) VALUES
(601, '101A', 1), -- Apartamento
(602, '205B', 2), -- Quarto Duplo
(603, '310', 3);  -- Enfermaria

-- #############################################
-- # 3. DADOS DE PACIENTES
-- #############################################

-- 4. Paciente (15 pacientes, 5 com convênio)
INSERT INTO Paciente (id_paciente, nome, data_nascimento, endereco, telefone, email, cpf, rg, id_convenio) VALUES
(701, 'João da Silva', '1985-05-20', 'Rua A, 123', '11990001001', 'joao.silva@email.com', '123.456.789-01', '1234567', 1001), -- Convênio
(702, 'Maria Santos', '1992-11-15', 'Av. B, 456', '11990001002', 'maria.santos@email.com', '234.567.890-12', '2345678', NULL),
(703, 'Pedro Oliveira', '2010-01-01', 'Rua C, 789', '11990001003', 'pedro.oliver@email.com', '345.678.901-23', '3456789', 1002), -- Convênio
(704, 'Ana Rodrigues', '1975-03-22', 'Alameda D, 101', '11990001004', 'ana.rodrigues@email.com', '456.789.012-34', '4567890', 1003), -- Convênio
(705, 'Carlos Ferreira', '1960-08-10', 'Travessa E, 202', '11990001005', 'carlos.ferreira@email.com', '567.890.123-45', '5678901', NULL),
(706, 'Sofia Almeida', '1998-04-05', 'Rua F, 303', '11990001006', 'sofia.almeida@email.com', '678.901.234-56', '6789012', 1004), -- Convênio
(707, 'Gabriel Rocha', '1988-12-30', 'Av. G, 404', '11990001007', 'gabriel.rocha@email.com', '789.012.345-67', '7890123', NULL),
(708, 'Laura Mendes', '2005-02-14', 'Rua H, 505', '11990001008', 'laura.mendes@email.com', '890.123.456-78', '8901234', 1001), -- Convênio
(709, 'Diego Nunes', '1970-07-25', 'Travessa I, 606', '11990001009', 'diego.nunes@email.com', '901.234.567-89', '9012345', NULL),
(710, 'Helena Costa', '2018-09-03', 'Rua J, 707', '11990001010', 'helena.costa@email.com', '012.345.678-90', '0123456', NULL),
(711, 'Ricardo Lima', '1955-06-12', 'Av. K, 808', '11990001011', 'ricardo.lima@email.com', '102.304.506-70', '1023045', NULL),
(712, 'Vitória Silva', '1999-10-10', 'Rua L, 909', '11990001012', 'vitoria.silva@email.com', '203.405.607-80', '2034056', NULL),
(713, 'Felipe Souza', '1980-01-28', 'Alameda M, 1010', '11990001013', 'felipe.souza@email.com', '304.506.708-90', '3045067', NULL),
(714, 'Giovana Pires', '2000-03-17', 'Travessa N, 1111', '11990001014', 'giovana.pires@email.com', '405.607.809-00', '4056078', NULL),
(715, 'Hugo Morais', '1994-11-29', 'Rua O, 1212', '11990001015', 'hugo.morais@email.com', '506.708.901-10', '5067089', NULL);

-- #############################################
-- # 4. DADOS DE INTERNAÇÕES
-- #############################################

-- 12. Internacao (7 internações, entre 2015 e 2022. Pelo menos 2 pacientes se internam mais de uma vez)
INSERT INTO Internacao (id_internacao, data_entrada, data_prev_alta, data_alta, procedimento, id_paciente, id_medico, id_quarto) VALUES
-- Paciente 701 (João da Silva) - 1ª Internação
(801, '2015-06-10 14:00:00', '2015-06-15', '2015-06-14', 'Cirurgia de Apendicite', 701, 406, 601), -- Quarto 601 (Apto)
-- Paciente 703 (Pedro Oliveira) - 1ª Internação
(802, '2017-01-20 08:30:00', '2017-01-25', '2017-01-25', 'Investigação de dores abdominais', 703, 403, 602), -- Quarto 602 (Duplo)
-- Paciente 705 (Carlos Ferreira) - 1ª Internação
(803, '2018-11-01 19:00:00', '2018-11-05', '2018-11-07', 'Tratamento de pneumonia grave', 705, 402, 603), -- Quarto 603 (Enfermaria)
-- Paciente 701 (João da Silva) - 2ª Internação
(804, '2019-03-05 10:00:00', '2019-03-10', '2019-03-10', 'Fratura de fêmur (Cirurgia)', 701, 406, 601), -- Quarto 601 (Apto)
-- Paciente 709 (Diego Nunes) - 1ª Internação
(805, '2020-07-15 06:00:00', '2020-07-18', '2020-07-17', 'Cardiomonitoramento', 709, 405, 602), -- Quarto 602 (Duplo)
-- Paciente 703 (Pedro Oliveira) - 2ª Internação
(806, '2021-09-01 22:45:00', '2021-09-05', '2021-09-05', 'Crise asmática severa', 703, 401, 603), -- Quarto 603 (Enfermaria)
-- Paciente 711 (Ricardo Lima) - 1ª Internação
(807, '2021-12-25 11:00:00', '2021-12-30', '2022-01-01', 'Acidente Vascular Cerebral (AVC)', 711, 407, 601); -- Quarto 601 (Apto)

-- 13. Internacao_enfermeiro (Associa cada internação a pelo menos 2 enfermeiros)
INSERT INTO Internacao_enfermeiro (id_internacao, id_enfermeiro) VALUES
(801, 501), (801, 502), -- Int 801
(802, 503), (802, 504), -- Int 802
(803, 505), (803, 506), -- Int 803
(804, 501), (804, 507), -- Int 804
(805, 508), (805, 509), -- Int 805
(806, 502), (806, 510), -- Int 806
(807, 503), (807, 501); -- Int 807

-- #############################################
-- # 5. DADOS DE CONSULTAS E RECEITUÁRIOS
-- #############################################

-- 7. Consulta (20 consultas, entre 2015 e 2022. 5 consultas com convênio)
INSERT INTO Consulta (id_consulta, data_hora, id_medico, id_paciente, id_especialidade_buscada, valor_consulta, num_carteira_convenio) VALUES
-- Paciente 701 (João da Silva - Convênio 1001, 3 consultas)
(901, '2015-02-10 10:00:00', 402, 701, 202, 120.00, 'C1001-A1234'),
(902, '2016-08-01 15:30:00', 405, 701, 205, 250.00, 'C1001-A1234'),
(903, '2020-01-05 08:00:00', 407, 701, 207, 300.00, 'C1001-A1234'),
-- Paciente 702 (Maria Santos - Particular, 2 consultas)
(904, '2015-05-20 11:30:00', 404, 702, 204, 200.00, NULL),
(905, '2021-03-15 09:00:00', 404, 702, 204, 200.00, NULL),
-- Paciente 703 (Pedro Oliveira - Convênio 1002, 3 consultas)
(906, '2017-06-01 14:00:00', 401, 703, 201, 150.00, 'C1002-P5678'),
(907, '2018-09-20 17:00:00', 403, 703, 203, 220.00, 'C1002-P5678'),
(908, '2021-04-10 10:30:00', 401, 703, 201, 150.00, 'C1002-P5678'),
-- Paciente 704 (Ana Rodrigues - Convênio 1003)
(909, '2019-11-11 13:00:00', 408, 704, 202, 120.00, 'C1003-R9012'),
-- Paciente 706 (Sofia Almeida - Convênio 1004)
(910, '2016-01-25 09:30:00', 409, 706, 201, 150.00, 'C1004-S3456'),
-- Paciente 708 (Laura Mendes - Convênio 1001)
(911, '2020-05-01 16:00:00', 410, 708, 205, 250.00, 'C1001-L7890'),
-- Paciente 710 (Helena Costa - Particular)
(912, '2017-12-01 18:00:00', 401, 710, 201, 150.00, NULL),
-- Outros Pacientes (Particular)
(913, '2015-10-30 14:30:00', 406, 705, 206, 280.00, NULL),
(914, '2018-02-08 11:00:00', 402, 707, 202, 120.00, NULL),
(915, '2019-07-20 09:45:00', 403, 709, 203, 220.00, NULL),
(916, '2020-11-25 15:00:00', 405, 711, 205, 250.00, NULL),
(917, '2021-01-22 12:00:00', 404, 712, 204, 200.00, NULL),
(918, '2016-04-04 10:00:00', 406, 713, 206, 280.00, NULL),
(919, '2017-08-18 13:30:00', 408, 714, 202, 120.00, NULL),
(920, '2020-09-09 17:00:00', 407, 715, 207, 300.00, NULL);

-- 8. Receita_item (10 consultas com receituário, 2 ou mais medicamentos)
INSERT INTO Receita_item (id_receita_item, id_consulta, id_medicamento, quantidade, instrucoes_uso) VALUES
-- Consulta 901 (2 meds)
(1001, 901, 301, 1, 'Tomar a cada 8 horas por 7 dias.'),
(1002, 901, 302, 1, 'Tomar se dor ou febre, máximo 4x ao dia.'),
-- Consulta 903 (2 meds)
(1003, 903, 305, 1, 'Uso contínuo, 1 comprimido à noite.'),
(1004, 903, 306, 1, 'Tomar 1 comprimido pela manhã.'),
-- Consulta 904 (2 meds)
(1005, 904, 304, 1, 'Aplicar pomada na área afetada 2x ao dia.'),
(1006, 904, 308, 1, 'Tomar para alívio da coceira.'),
-- Consulta 906 (2 meds)
(1007, 906, 307, 1, 'Tomar a cada 12 horas por 5 dias.'),
(1008, 906, 302, 1, 'Para dor ou febre.'),
-- Consulta 907 (3 meds)
(1009, 907, 303, 1, 'Tomar em jejum por 30 dias.'),
(1010, 907, 304, 1, 'Tomar após as refeições.'),
(1011, 907, 308, 1, 'Uso pontual.'),
-- Consulta 909 (2 meds)
(1012, 909, 302, 2, 'Tomar se necessário.'),
(1013, 909, 304, 1, 'Tomar a cada 6 horas.'),
-- Consulta 913 (2 meds)
(1014, 913, 304, 2, 'Aplicar gel na área da lesão 3x ao dia.'),
(1015, 913, 302, 1, 'Para alívio da dor.'),
-- Consulta 915 (2 meds)
(1016, 915, 303, 1, 'Tomar 1 comprimido pela manhã.'),
(1017, 915, 302, 1, 'Para dor abdominal.'),
-- Consulta 918 (2 meds)
(1018, 918, 304, 1, 'Aplicar pomada anti-inflamatória.'),
(1019, 918, 308, 1, 'Para dor leve.'),
-- Consulta 920 (2 meds)
(1020, 920, 305, 1, 'Uso contínuo.'),
(1021, 920, 306, 1, 'Uso contínuo.');

PARTE 4 - Alterando o banco de dados

ALTER TABLE Medico
ADD COLUMN em_atividade BOOLEAN DEFAULT 1;

-- 2.1. Definir todos os médicos como 'em_atividade' (garante que todos os existentes sejam 1 primeiro)
UPDATE Medico
SET em_atividade = 1;

-- 2.2. Atualizar pelo menos dois médicos como INATIVOS (0)

-- Médico 401: Dr. Ana Costa (Pediatria/Clínica Geral)
UPDATE Medico
SET em_atividade = 0
WHERE id_medico = 401;

-- Médico 406: Dr. Fernando Gomes (Ortopedia)
UPDATE Medico
SET em_atividade = 0
WHERE id_medico = 406;

-- 2.1. Definir todos os médicos como 'em_atividade' (garante que todos os existentes sejam 1 primeiro)
UPDATE Medico
SET em_atividade = 1;

-- 2.2. Atualizar pelo menos dois médicos como INATIVOS (0)

-- Médico 401: Dr. Ana Costa (Pediatria/Clínica Geral)
UPDATE Medico
SET em_atividade = 0
WHERE id_medico = 401;

-- Médico 406: Dr. Fernando Gomes (Ortopedia)
UPDATE Medico
SET em_atividade = 0
WHERE id_medico = 406;

SELECT
    COUNT(id_consulta) AS Total_Consultas,
    AVG(valor_consulta) AS Valor_Medio_Consultas,
    MIN(valor_consulta) AS Menor_Valor,
    MAX(valor_consulta) AS Maior_Valor
FROM
    Consulta
WHERE
    YEAR(data_hora) = 2020 -- Filtra consultas realizadas no ano de 2020
    AND num_carteira_convenio IS NOT NULL; -- Filtra consultas feitas sob convênio
    
    SELECT
    I.id_internacao,
    P.nome AS Paciente,
    M.nome AS Medico_Responsavel,
    I.data_entrada,
    I.data_prev_alta,
    I.data_alta,
    DATEDIFF(I.data_alta, I.data_prev_alta) AS Dias_Atraso
FROM
    Internacao I
JOIN
    Paciente P ON I.id_paciente = P.id_paciente
JOIN
    Medico M ON I.id_medico = M.id_medico
WHERE
    I.data_alta > I.data_prev_alta; -- Filtra apenas se a data de alta for maior que a prevista
    
    SELECT
    C.data_hora AS Data_Consulta,
    P.nome AS Paciente,
    M.nome AS Medico,
    ME.nome_medicamento AS Medicamento,
    RI.quantidade,
    RI.instrucoes_uso
FROM
    Consulta C
JOIN
    Paciente P ON C.id_paciente = P.id_paciente
JOIN
    Medico M ON C.id_medico = M.id_medico
JOIN
    Receita_item RI ON C.id_consulta = RI.id_consulta
JOIN
    Medicamento ME ON RI.id_medicamento = ME.id_medicamento
WHERE
    C.id_consulta = (
        SELECT id_consulta FROM Receita_item ORDER BY id_consulta ASC LIMIT 1
    );
    
    (
    SELECT
        'Maior Valor' AS Tipo_Valor,
        C.*,
        P.nome AS Paciente,
        M.nome AS Medico
    FROM
        Consulta C
    JOIN Paciente P ON C.id_paciente = P.id_paciente
    JOIN Medico M ON C.id_medico = M.id_medico
    WHERE C.num_carteira_convenio IS NULL
    ORDER BY C.valor_consulta DESC
    LIMIT 1
)
UNION ALL
(
    SELECT
        'Menor Valor' AS Tipo_Valor,
        C.*,
        P.nome AS Paciente,
        M.nome AS Medico
    FROM
        Consulta C
    JOIN Paciente P ON C.id_paciente = P.id_paciente
    JOIN Medico M ON C.id_medico = M.id_medico
    WHERE C.num_carteira_convenio IS NULL
    ORDER BY C.valor_consulta ASC
    LIMIT 1
);

PARTE 5 - Consultas

SELECT
    COUNT(id_consulta) AS Total_Consultas,
    AVG(valor_consulta) AS Valor_Medio_Consultas,
    MIN(valor_consulta) AS Menor_Valor,
    MAX(valor_consulta) AS Maior_Valor
FROM
    Consulta
WHERE
    YEAR(data_hora) = 2020 -- Filtra consultas realizadas no ano de 2020
    AND num_carteira_convenio IS NOT NULL; -- Filtra consultas feitas sob convênio

SELECT
    I.id_internacao,
    P.nome AS Paciente,
    Q.numero AS Num_Quarto,
    TQ.descricao AS Tipo_Quarto,
    I.data_entrada,
    I.data_alta,
    TQ.valor_diaria AS Valor_Diaria,
    -- Calcula o número de dias: DATEDIFF(data_final, data_inicial)
    DATEDIFF(I.data_alta, I.data_entrada) AS Dias_Internado,
    -- Calcula o custo total: Dias_Internado * Valor_Diaria
    (DATEDIFF(I.data_alta, I.data_entrada) * TQ.valor_diaria) AS Custo_Total_Internacao
FROM
    Internacao I
JOIN
    Paciente P ON I.id_paciente = P.id_paciente
JOIN
    Quarto Q ON I.id_quarto = Q.id_quarto
JOIN
    Tipo_quarto TQ ON Q.id_tipo = TQ.id_tipo;
    
    SELECT
    I.data_entrada AS Data_Internacao,
    I.procedimento,
    Q.numero AS Num_Quarto
FROM
    Internacao I
JOIN
    Quarto Q ON I.id_quarto = Q.id_quarto
JOIN
    Tipo_quarto TQ ON Q.id_tipo = TQ.id_tipo
WHERE
    TQ.descricao = 'Apartamento'
ORDER BY
    I.data_entrada;
    
    SELECT
    P.nome AS Paciente,
    C.data_hora AS Data_Consulta,
    E.nome_especialidade AS Especialidade_Buscada,
    TIMESTAMPDIFF(YEAR, P.data_nascimento, C.data_hora) AS Idade_na_Consulta
FROM
    Consulta C
JOIN
    Paciente P ON C.id_paciente = P.id_paciente
JOIN
    Especialidade E ON C.id_especialidade_buscada = E.id_especialidade
WHERE
    TIMESTAMPDIFF(YEAR, P.data_nascimento, C.data_hora) < 18 -- Paciente menor de 18 anos
    AND E.nome_especialidade <> 'Pediatria' -- Exclui consultas de Pediatria
ORDER BY
    C.data_hora;
    
    SELECT
    P.nome AS Paciente,
    M.nome AS Medico_Responsavel,
    I.data_entrada AS Data_Internacao,
    I.procedimento,
    TQ.descricao AS Tipo_Quarto
FROM
    Internacao I
JOIN
    Paciente P ON I.id_paciente = P.id_paciente
JOIN
    Medico M ON I.id_medico = M.id_medico
JOIN
    Quarto Q ON I.id_quarto = Q.id_quarto
JOIN
    Tipo_quarto TQ ON Q.id_tipo = TQ.id_tipo
WHERE
    TQ.descricao = 'Enfermaria'
    AND M.id_medico IN (
        SELECT id_medico FROM Med_Especialidade WHERE id_especialidade = (
            SELECT id_especialidade FROM Especialidade WHERE nome_especialidade = 'Gastrenterologia'
        )
    );
    
    SELECT
    M.nome AS Nome_Medico,
    M.tipo_crm,
    M.registro_pessoal AS CRM_Registro,
    IFNULL(COUNT(C.id_consulta), 0) AS Total_Consultas
FROM
    Medico M
LEFT JOIN
    Consulta C ON M.id_medico = C.id_medico
GROUP BY
    M.id_medico, M.nome, M.tipo_crm, M.registro_pessoal
ORDER BY
    Total_Consultas DESC, M.nome;
    
    SELECT
    nome,
    tipo_crm,
    registro_pessoal
FROM
    Medico
WHERE
    nome LIKE '%Gabriel%';
    
    SELECT
    E.nome AS Nome_Enfermeiro,
    E.coren,
    COUNT(IE.id_internacao) AS Numero_Internacoes_Participadas
FROM
    Enfermeiro E
JOIN
    Internacao_enfermeiro IE ON E.id_enfermeiro = IE.id_enfermeiro
GROUP BY
    E.id_enfermeiro, E.nome, E.coren
HAVING
    COUNT(IE.id_internacao) > 1
ORDER BY
    Numero_Internacoes_Participadas DESC;
    
    


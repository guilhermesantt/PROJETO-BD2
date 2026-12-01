-- Executar no banco: clinica_dw

CREATE EXTENSION IF NOT EXISTS dblink;

CREATE TABLE dim_paciente (
    paciente_id INT PRIMARY KEY,
    nome VARCHAR(100),
    cidade VARCHAR(80)
);

CREATE TABLE dim_convenio (
    convenio_id INT PRIMARY KEY,
    nome VARCHAR(100)
);

CREATE TABLE dim_tempo (
    data DATE PRIMARY KEY,
    ano INT,
    mes INT,
    nome_mes VARCHAR(20),
    trimestre INT,
    dia_semana VARCHAR(20)
);

CREATE TABLE fato_sessoes (
    sessao_id INT PRIMARY KEY,
    paciente_id INT REFERENCES dim_paciente(paciente_id),
    convenio_id INT REFERENCES dim_convenio(convenio_id),
    data DATE REFERENCES dim_tempo(data),
    valor NUMERIC(10,2),
    status VARCHAR(20)
);
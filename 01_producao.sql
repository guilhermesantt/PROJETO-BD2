-- Executar no banco: clinica_prod

CREATE TABLE convenios (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    desconto NUMERIC(5,2) DEFAULT 0
);

CREATE TABLE pacientes (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cidade VARCHAR(80),
    convenio_id INT REFERENCES convenios(id)
);

CREATE TABLE sessoes (
    id SERIAL PRIMARY KEY,
    paciente_id INT NOT NULL REFERENCES pacientes(id),
    data_sessao DATE NOT NULL,
    valor NUMERIC(10,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'agendada'
);

-- VIEW
CREATE VIEW vw_sessoes_dw AS
SELECT s.id AS sessao_id, s.data_sessao, s.valor, s.status,
       p.id AS paciente_id, p.nome AS paciente, p.cidade,
       c.id AS convenio_id, c.nome AS convenio
FROM sessoes s
JOIN pacientes p ON p.id = s.paciente_id
LEFT JOIN convenios c ON c.id = p.convenio_id;

-- PROCEDURE
CREATE PROCEDURE cadastrar_sessao(p_paciente INT, p_data DATE, p_valor NUMERIC)
LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO sessoes (paciente_id, data_sessao, valor)
    VALUES (p_paciente, p_data, p_valor);
END;
$$;

-- TRIGGER
CREATE FUNCTION fn_valida_valor() RETURNS TRIGGER AS $$
BEGIN
    IF NEW.valor < 0 THEN
        RAISE EXCEPTION 'Valor da sessão não pode ser negativo';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_valida_valor
BEFORE INSERT OR UPDATE ON sessoes
FOR EACH ROW EXECUTE FUNCTION fn_valida_valor();
-- Executar no banco: clinica_dw
-- Antes de rodar, trocar SUA_SENHA pela senha do usuário postgres

CREATE PROCEDURE carregar_dw()
LANGUAGE plpgsql AS $$
DECLARE
    conn TEXT := 'dbname=clinica_prod user=postgres password=SUA_SENHA';
BEGIN
    TRUNCATE fato_sessoes, dim_paciente, dim_convenio, dim_tempo;

    INSERT INTO dim_paciente
    SELECT * FROM dblink(conn,
        'SELECT DISTINCT paciente_id, paciente, cidade FROM vw_sessoes_dw')
        AS t(paciente_id INT, nome VARCHAR, cidade VARCHAR);

    INSERT INTO dim_convenio
    SELECT * FROM dblink(conn,
        'SELECT DISTINCT convenio_id, convenio FROM vw_sessoes_dw WHERE convenio_id IS NOT NULL')
        AS t(convenio_id INT, nome VARCHAR);

    INSERT INTO dim_tempo
    SELECT d::date, EXTRACT(YEAR FROM d), EXTRACT(MONTH FROM d),
           TO_CHAR(d,'TMMonth'), EXTRACT(QUARTER FROM d), TO_CHAR(d,'TMDay')
    FROM generate_series('2025-01-01'::date, '2026-12-31'::date, '1 day') d;

    INSERT INTO fato_sessoes
    SELECT * FROM dblink(conn,
        'SELECT sessao_id, paciente_id, convenio_id, data_sessao, valor, status FROM vw_sessoes_dw')
        AS t(sessao_id INT, paciente_id INT, convenio_id INT, data DATE, valor NUMERIC, status VARCHAR);
END;
$$;

CALL carregar_dw();
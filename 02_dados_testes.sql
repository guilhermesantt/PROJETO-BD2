-- Executar no banco: clinica_prod

INSERT INTO convenios (nome, desconto) VALUES
('Unimed', 20), ('Hapvida', 15), ('Particular', 0);

INSERT INTO pacientes (nome, cidade, convenio_id) VALUES
('Ana Souza', 'Pedras de Fogo', 1),
('Bruno Lima', 'Itambé', 2),
('Carla Dias', 'Pedras de Fogo', 3),
('Diego Alves', 'Alhandra', 1),
('Elisa Rocha', 'Itambé', 2),
('Fábio Costa', 'Pedras de Fogo', 3),
('Gabi Nunes', 'Alhandra', 1),
('Hugo Melo', 'Pedras de Fogo', 2);

INSERT INTO sessoes (paciente_id, data_sessao, valor, status)
SELECT (random()*7+1)::int,
       DATE '2026-01-01' + (random()*300)::int,
       (80 + random()*120)::numeric(10,2),
       (ARRAY['agendada','realizada','cancelada'])[1+(random()*2)::int]
FROM generate_series(1,40);
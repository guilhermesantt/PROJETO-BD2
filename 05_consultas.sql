-- Executar no banco: clinica_dw

-- Faturamento por mês e convênio
SELECT t.mes, t.nome_mes, c.nome AS convenio, SUM(f.valor) AS total
FROM fato_sessoes f
JOIN dim_tempo t ON t.data = f.data
JOIN dim_convenio c ON c.convenio_id = f.convenio_id
GROUP BY t.mes, t.nome_mes, c.nome
ORDER BY t.mes;

-- Sessões por cidade e status
SELECT p.cidade, f.status, COUNT(*) AS qtd
FROM fato_sessoes f
JOIN dim_paciente p ON p.paciente_id = f.paciente_id
GROUP BY p.cidade, f.status
ORDER BY p.cidade;

-- Faturamento por paciente (apenas sessões realizadas)
SELECT p.nome AS paciente, p.cidade, c.nome AS convenio,
       COUNT(*) AS qtd_sessoes, SUM(f.valor) AS total
FROM fato_sessoes f
JOIN dim_paciente p ON p.paciente_id = f.paciente_id
JOIN dim_convenio c ON c.convenio_id = f.convenio_id
WHERE f.status = 'realizada'
GROUP BY p.nome, p.cidade, c.nome
ORDER BY total DESC;
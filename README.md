# Projeto Final - Banco de Dados II

**Aluno(s):** **Guilherme de Santana e Alexandre Maia**
==========================================================
**Professor:** Wuldson Franco

## Tema
Modelagem dimensional de uma clínica (pacientes, convênios e sessões).

## Bancos
- `clinica_prod`: banco de produção (modelo relacional)
- `clinica_dw`: banco de homologação (dimensões e fato)

## Assuntos utilizados
- View (`vw_sessoes_dw`)
- Procedure (`cadastrar_sessao`, `carregar_dw`)
- Trigger (`trg_valida_valor`)
- dblink (comunicação entre bancos)

## Ordem de execução
1. 01_producao.sql (em clinica_prod)
2. 02_dados_teste.sql (em clinica_prod)
3. 03_homologacao.sql (em clinica_dw)
4. 04_carga_dw.sql (em clinica_dw; trocar SUA_SENHA pela senha do postgres)
5. 05_consultas.sql (em clinica_dw)

## Modelo dimensional
fato_sessoes ligada às dimensões dim_paciente, dim_convenio e dim_tempo.

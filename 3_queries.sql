USE Oficina;

-- 1. Recuperação simples: Listar todos os mecânicos e suas especialidades
SELECT Nome, Especialidade FROM Mecanico;

-- 2. Filtro (WHERE): Quais veículos são da marca 'Honda'?
SELECT * FROM Veiculo WHERE Marca = 'Honda';

-- 3. Atributo Derivado: Valor da OS com acréscimo de 5% de taxa administrativa
SELECT idOS, ValorTotal, (ValorTotal * 1.05) AS ValorComTaxa 
FROM Ordem_Servico;

-- 4. Ordenação (ORDER BY): Listar clientes por ordem alfabética
SELECT * FROM Cliente ORDER BY Nome ASC;

-- 5. Junção (JOIN): Mostrar o Nome do Cliente, Modelo do Veículo e Status da OS
SELECT C.Nome, V.Modelo, OS.Status, OS.DataEmissao
FROM Cliente C
JOIN Veiculo V ON C.idCliente = V.idCliente
JOIN Ordem_Servico OS ON V.idVeiculo = OS.idVeiculo;

-- 6. Filtro em Grupo (HAVING): Equipes que possuem mais de 1 mecânico
SELECT idEquipe, COUNT(idMecanico) as TotalMecanicos
FROM Mecanico
GROUP BY idEquipe
HAVING COUNT(idMecanico) > 1;
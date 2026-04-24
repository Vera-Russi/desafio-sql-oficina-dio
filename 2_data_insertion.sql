USE Oficina;

-- Inserindo Clientes
INSERT INTO Cliente (Nome, CPF, Endereco, Contato) VALUES 
('Carlos Alberto', '12345678901', 'Rua A, 100', '1199999999'),
('Mariana Souza', '98765432102', 'Av B, 200', '1188888888'),
('Roberto Dias', '45612378903', 'Rua C, 300', '1177777777');

-- Inserindo Veículos
INSERT INTO Veiculo (Placa, Modelo, Marca, idCliente) VALUES 
('ABC1234', 'Civic', 'Honda', 1),
('XYZ5678', 'Uno', 'Fiat', 2),
('KJH9876', 'Corolla', 'Toyota', 3);

-- Inserindo Equipes e Mecânicos
INSERT INTO Equipe (NomeEquipe) VALUES ('Mecânica Geral'), ('Elétrica');

INSERT INTO Mecanico (Nome, Especialidade, idEquipe) VALUES 
('João Silva', 'Motor', 1),
('Pedro Santos', 'Suspensão', 1),
('Lucas Lima', 'Injeção Eletrônica', 2);

-- Inserindo Peças
INSERT INTO Peca (Descricao, ValorUnitario) VALUES 
('Filtro de Óleo', 50.00),
('Pastilha de Freio', 120.00),
('Óleo 5W30', 45.00);

-- Criando OS
INSERT INTO Ordem_Servico (DataEmissao, ValorTotal, Status, idVeiculo, idEquipe) VALUES 
('2024-04-20', 250.00, 'Concluída', 1, 1),
('2024-04-22', 800.00, 'Em análise', 2, 1);
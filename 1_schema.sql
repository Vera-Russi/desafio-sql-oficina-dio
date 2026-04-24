-- Criar Banco de Dados
CREATE DATABASE IF NOT EXISTS Oficina;
USE Oficina;

-- Tabela Cliente
CREATE TABLE Cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    CPF CHAR(11) UNIQUE NOT NULL,
    Endereco VARCHAR(255),
    Contato VARCHAR(20)
);

-- Tabela Veículo
CREATE TABLE Veiculo (
    idVeiculo INT AUTO_INCREMENT PRIMARY KEY,
    Placa CHAR(7) UNIQUE NOT NULL,
    Modelo VARCHAR(50) NOT NULL,
    Marca VARCHAR(30),
    idCliente INT,
    CONSTRAINT fk_veiculo_cliente FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente)
);

-- Tabela Equipe
CREATE TABLE Equipe (
    idEquipe INT AUTO_INCREMENT PRIMARY KEY,
    NomeEquipe VARCHAR(45) NOT NULL
);

-- Tabela Mecânico
CREATE TABLE Mecanico (
    idMecanico INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Especialidade VARCHAR(45),
    idEquipe INT,
    CONSTRAINT fk_mecanico_equipe FOREIGN KEY (idEquipe) REFERENCES Equipe(idEquipe)
);

-- Tabela Ordem de Serviço (OS)
CREATE TABLE Ordem_Servico (
    idOS INT AUTO_INCREMENT PRIMARY KEY,
    DataEmissao DATE NOT NULL,
    DataConclusao DATE,
    ValorTotal DECIMAL(10,2) DEFAULT 0,
    Status ENUM('Aberta', 'Em análise', 'Autorizada', 'Concluída', 'Cancelada') DEFAULT 'Aberta',
    idVeiculo INT,
    idEquipe INT,
    CONSTRAINT fk_os_veiculo FOREIGN KEY (idVeiculo) REFERENCES Veiculo(idVeiculo),
    CONSTRAINT fk_os_equipe FOREIGN KEY (idEquipe) REFERENCES Equipe(idEquipe)
);

-- Tabela Peças
CREATE TABLE Peca (
    idPeca INT AUTO_INCREMENT PRIMARY KEY,
    Descricao VARCHAR(100) NOT NULL,
    ValorUnitario DECIMAL(10,2) NOT NULL
);

-- Relacionamento OS e Peças (Muitos para Muitos)
CREATE TABLE OS_Pecas (
    idOS INT,
    idPeca INT,
    Quantidade INT DEFAULT 1,
    PRIMARY KEY (idOS, idPeca),
    CONSTRAINT fk_osp_os FOREIGN KEY (idOS) REFERENCES Ordem_Servico(idOS),
    CONSTRAINT fk_osp_peca FOREIGN KEY (idPeca) REFERENCES Peca(idPeca)
);
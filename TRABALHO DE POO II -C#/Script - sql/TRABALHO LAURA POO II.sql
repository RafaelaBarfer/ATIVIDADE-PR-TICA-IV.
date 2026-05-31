CREATE DATABASE EstacionamentoDB;
GO

USE EstacionamentoDB;
GO

CREATE TABLE Veiculos (
    Placa VARCHAR(10) PRIMARY KEY,
    Modelo VARCHAR(50) NOT NULL,
    Cor VARCHAR(30) NOT NULL,
    TipoVeiculo INT NOT NULL
);
GO

CREATE TABLE Tickets (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    PlacaVeiculo VARCHAR(10) NOT NULL,
    Vaga INT NOT NULL,
    HorarioEntrada DATETIME NOT NULL,
    HorarioSaida DATETIME NULL,
    ValorTotal DECIMAL(10,2) NULL,
    StatusTicket VARCHAR(20) NOT NULL,
    FOREIGN KEY (PlacaVeiculo) REFERENCES Veiculos(Placa)
);
GO

CREATE TABLE Pagamentos (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    TicketId INT NOT NULL,
    TipoPagamento INT NOT NULL,
    ValorPago DECIMAL(10,2) NOT NULL,
    DataHoraPagamento DATETIME NOT NULL,
    FOREIGN KEY (TicketId) REFERENCES Tickets(Id)
);
GO
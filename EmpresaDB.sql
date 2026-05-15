CREATE DATABASE EmpresaDB;

USE EmpresaDB;

CREATE TABLE Departamentos (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL UNIQUE,
    DataCriação DATE
);

ALTER TABLE Departamentos
    ALTER COLUMN Nome VARCHAR(200);


CREATE TABLE Funcionarios (
Id INT IDENTITY(1,1) PRIMARY KEY,
Nome VARCHAR(200) NOT NULL,
Email VARCHAR(200) UNIQUE,
Salario DECIMAL(10,2),
DataAdmissao DATE,
IdDepartamento INT ,
CONSTRAINT FK_Departamento 
FOREIGN KEY (IdDepartamento) REFERENCES Departamentos(Id)
);

CREATE TABLE Projetos (
Id INT IDENTITY(1,1) PRIMARY KEY,
Nome VARCHAR(200) NOT NULL,
Orcamento DECIMAL(10,2),
DataInicio DATE,
DataFim DATE
);

CREATE TABLE FuncionariosProjetos (
IdFuncionarioProjeto INT IDENTITY(1,1) PRIMARY KEY,
Idfuncionario INT,
IdProjeto INT,

CONSTRAINT FK_Funcionarios
FOREIGN KEY (IdFuncionario) REFERENCES Funcionarios(Id),

CONSTRAINT FK_Projetos
FOREIGN KEY (IdProjeto) REFERENCES Projetos(Id)
);

INSERT INTO Departamentos (Nome, DataCriação)
    VALUES ('TI', '01/01/2020'),
            ('RH', '15/03/2021'),
             ('Financeiro', '10/07/2019');

INSERT INTO Funcionarios (Nome, Email, Salario, DataAdmissao, IdDepartamento)
    VALUES ('Carlos Silva', 'carlos@empresa.com', 5000.00, '10/05/2022', 1),
            ('Ana Souza', 'ana@empresa.com', 7000.00, '20/08/2021', 2),
             ('Pedro Lima', 'pedro@empresa.com', 4500.00, '15/01/2023', 3);

INSERT INTO Projetos (Nome, orcamento, DataInicio, DataFim)
    VALUES ('Sistema ERP',100000.00, '01/01/2023', '31/12/2023'),
            ('Recrutamento Digital', 50000.00, '01/06/2023', '01/10/2023'),
             ('Controle Financeiro', 75000.00, '01/03/2023', '30/09/2023');

INSERT INTO FuncionariosProjetos (IdFuncionario, IdProjeto)
    VALUES (1,1);

INSERT INTO FuncionariosProjetos (IdFuncionario, IdProjeto)
    VALUES (1,3);

INSERT INTO FuncionariosProjetos (IdFuncionario, IdProjeto)
    VALUES (2,2);

INSERT INTO FuncionariosProjetos (IdFuncionario, IdProjeto)
    VALUES (3,1);

INSERT INTO FuncionariosProjetos (IdFuncionario, IdProjeto)
    VALUES (3,3);


--UPDATE FuncionariosProjetos
--set Idfuncionario = 1,
   -- IdProjeto = 'Sistema ERP, Controle financeiro'
--WHERE IdFuncionarioProjeto = 1;

SELECT * FROM Funcionarios;
SELECT * FROM Projetos;
SELECT * FROM Departamentos;
SELECT * FROM FuncionariosProjetos;

SELECT 
F.Nome + ' - ' + STRING_AGG(P.Nome, ', ') AS Resultado
FROM FuncionariosProjetos FP
JOIN Funcionarios F ON FP.IdFuncionario = F.Id
JOIN Projetos P ON FP.IdProjeto = P.Id
GROUP BY F.Nome;
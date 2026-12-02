CREATE TABLE Sessao (
    ID_sessao INT PRIMARY KEY, 
    Token VARCHAR(255) UNIQUE,
    ID_Cliente INT,
    Criada_em VARCHAR(100),
    Expira_em VARCHAR(100),
    IP VARCHAR(100)
);


CREATE TABLE Cliente (
    ID_Cliente INT PRIMARY KEY,
    Nome VARCHAR(100),
    CPF INT,
    Email VARCHAR(100) UNIQUE,
    Senha VARCHAR(100),
    Telefone VARCHAR(100),
    CEP VARCHAR(100),
    Logadouro VARCHAR(100),
    Numero INT,
    Cidade VARCHAR(100),
    UF VARCHAR(100)
);



CREATE TABLE Favorito (
    ID_Favorito INT PRIMARY KEY,
    ID_Cliente INT,
    ID_Conta INT,
    Apelido VARCHAR(100),
    Criado_em VARCHAR(100)
);

CREATE TABLE Agencia (
    ID_Agencia INT PRIMARY KEY,
    Numero INT UNIQUE,
    Nome VARCHAR(100),
    Cidade VARCHAR(100)
);


CREATE TABLE Conta (
    ID_Conta INT PRIMARY KEY,
    Numero INT UNIQUE,
    ID_Cliente INT,
    ID_Agencia INT,
    Senha_Transicao VARCHAR(100),
    Saldo DECIMAL,
    Statuto BOOLEAN,
    Aberta_em VARCHAR(200)
);


CREATE TABLE Transferencia (
    ID_Transferencia INT PRIMARY KEY,
    ID_Conta_Origem INT,
    ID_Conta_Destino INT,
    Valor DECIMAL,
    Descricao VARCHAR(255),
    Realizada_em VARCHAR(100)
);


CREATE TABLE tipo_operacao (
    ID_Tipo INT PRIMARY KEY,
    Codigo VARCHAR(50) UNIQUE,
    Descricao VARCHAR(200),
    Sinal VARCHAR(100)
);


CREATE TABLE Operacao (
    ID_Operacao INT PRIMARY KEY,
    ID_Conta INT,
    ID_Tipo INT,
    ID_Transferencia INT,
    Valor DECIMAL,
    Saldo_Apos DECIMAL,
    Realizada_em VARCHAR(100)
);


INSERT INTO Sessao (ID_sessao, Token, ID_Cliente, Criada_em, Expira_em, IP)
VALUES (1, 'pirate shop', 2, '1999', '2000', '930296');

INSERT INTO Cliente (ID_Cliente, Nome, CPF, Email, Senha, Telefone, CEP, Logadouro, Numero, Cidade, UF)
VALUES (1, 'Lucas', '23452532-34', 'lucas@gmail.com', 'lucas123', '555555-5555', '21040-21', 'Avenida Brasil', 12, 'Sao Paulo', 'Sao Paulo');

INSERT INTO Favorito (ID_Favorito, ID_Cliente, ID_Conta, Apelido, Criado_em)
VALUES (456, 345, 234, 'Chines Casas Bahia', '2009');

INSERT INTO Agencia (ID_Agencia, Numero, Nome, Cidade)
VALUES (1, 32, 'Bruno', 'Itapetininga');

INSERT INTO Conta (ID_Conta, Numero, ID_Cliente, ID_Agencia, Senha_Transicao, Saldo, Statuto, Aberta_em)
VALUES (321, 789, 890, 643, '**********', 1000000, TRUE, '2008');

INSERT INTO Transferencia (ID_Transferencia, ID_Conta_Origem, ID_Conta_Destino, Valor, Descricao, Realizada_em)
VALUES (1, 2, 3, 23, 'Um produto funcional', 'Fabrica');

INSERT INTO tipo_operacao (ID_Tipo, Codigo, Descricao, Sinal)
VALUES (1, '344', 'Produto usado', 'Em estoque');

INSERT INTO Operacao (ID_Operacao, ID_Conta, ID_Tipo, ID_Transferencia, Valor, Saldo_Apos, Realizada_em)
VALUES (1, 321, 1, 1, 23, 999977, 'Fabrica');


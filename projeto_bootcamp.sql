CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;

-- Tabela Cliente com distinção PF/PJ
CREATE TABLE Clients(
    idClient INT AUTO_INCREMENT PRIMARY KEY,
    Fname VARCHAR(15),
    Lname VARCHAR(20),
    Address VARCHAR(45),
    Type_Client ENUM('PF', 'PJ') NOT NULL,
    CPF CHAR(11),
    CNPJ CHAR(14),
    CONSTRAINT unique_cpf_client UNIQUE (CPF),
    CONSTRAINT unique_cnpj_client UNIQUE (CNPJ)
);

-- Tabela Produto
CREATE TABLE Product(
    idProduct INT AUTO_INCREMENT PRIMARY KEY,
    Pname VARCHAR(30) NOT NULL,
    Category ENUM('Eletrônico','Vestuário','Brinquedos','Alimentos') DEFAULT 'Eletrônico',
    Price DECIMAL(10,2)
);

-- Tabela Pagamento
CREATE TABLE Payments(
    idPayment INT AUTO_INCREMENT PRIMARY KEY,
    idClient INT,
    TypePayment ENUM('Boleto', 'Cartão', 'Dois Cartões', 'Pix'),
    LimitAvailable DECIMAL(10,2),
    FOREIGN KEY (idClient) REFERENCES Clients(idClient)
);

-- Tabela Pedido com Entrega
CREATE TABLE Orders(
    idOrder INT AUTO_INCREMENT PRIMARY KEY,
    idOrderClient INT,
    OrderDescription VARCHAR(255),
    SendValue DECIMAL(10,2) DEFAULT 10,
    OrderStatus ENUM('Cancelado','Confirmado','Em processamento') DEFAULT 'Em processamento',
    TrackingCode VARCHAR(45),
    FOREIGN KEY (idOrderClient) REFERENCES Clients(idClient)
);

-- Tabela Fornecedor e Estoque (Simplificadas para o MVP)
CREATE TABLE Supplier(
    idSupplier INT AUTO_INCREMENT PRIMARY KEY,
    SocialName VARCHAR(255) NOT NULL,
    CNPJ CHAR(14) NOT NULL,
    CONSTRAINT unique_supplier UNIQUE (CNPJ)
);

CREATE TABLE ProductOrder(
    idPOproduct INT,
    idPOorder INT,
    poQuantity INT DEFAULT 1,
    PRIMARY KEY (idPOproduct, idPOorder),
    FOREIGN KEY (idPOproduct) REFERENCES Product(idProduct),
    FOREIGN KEY (idPOorder) REFERENCES Orders(idOrder)
);


INSERT INTO Clients (Fname, Lname, Address, Type_Client, CPF) VALUES 
('Polly', 'Dindin', 'Sobral, Ceará', 'PF', '12345678901'),
('Empresa X', 'Doces', 'Fortaleza, CE', 'PJ', NULL);

INSERT INTO Product (Pname, Category, Price) VALUES 
('Smartphone', 'Eletrônico', 1500.00),
('Chocolate Gourmet', 'Alimentos', 50.00);

INSERT INTO Orders (idOrderClient, OrderDescription, SendValue, OrderStatus, TrackingCode) VALUES 
(1, 'Compra mensal', 15.00, 'Confirmado', 'BR123456789'),
(2, 'Pedido urgencia', 20.00, 'Confirmado', 'BR987654321');

INSERT INTO ProductOrder VALUES (1,1,1), (2,2,5);



-- 1. LIMPEZA (Para garantir que comece do zero)
DROP DATABASE IF EXISTS ecommerce;
CREATE DATABASE ecommerce;
USE ecommerce;

-- 2. CRIAÇÃO DAS TABELAS
CREATE TABLE Clients(
    idClient INT AUTO_INCREMENT PRIMARY KEY,
    Fname VARCHAR(15), Lname VARCHAR(20), Address VARCHAR(45),
    Type_Client ENUM('PF', 'PJ') NOT NULL, CPF CHAR(11), CNPJ CHAR(14),
    CONSTRAINT unique_cpf UNIQUE (CPF), CONSTRAINT unique_cnpj UNIQUE (CNPJ)
);

CREATE TABLE Product(
    idProduct INT AUTO_INCREMENT PRIMARY KEY,
    Pname VARCHAR(30) NOT NULL, Price DECIMAL(10,2)
);

CREATE TABLE Orders(
    idOrder INT AUTO_INCREMENT PRIMARY KEY,
    idOrderClient INT, OrderDescription VARCHAR(255),
    SendValue DECIMAL(10,2) DEFAULT 10,
    OrderStatus ENUM('Confirmado','Cancelado') DEFAULT 'Confirmado',
    FOREIGN KEY (idOrderClient) REFERENCES Clients(idClient)
);

CREATE TABLE ProductOrder(
    idPOproduct INT, idPOorder INT, poQuantity INT DEFAULT 1,
    PRIMARY KEY (idPOproduct, idPOorder),
    FOREIGN KEY (idPOproduct) REFERENCES Product(idProduct),
    FOREIGN KEY (idPOorder) REFERENCES Orders(idOrder)
);

-- 3. INSERÇÃO NA ORDEM CORRETA (PAIS PRIMEIRO, FILHOS DEPOIS)
INSERT INTO Clients (Fname, Lname, Address, Type_Client, CPF) VALUES ('Polly', 'Dindin', 'Sobral', 'PF', '12345678901');
INSERT INTO Product (Pname, Price) VALUES ('Smartphone', 1500.00), ('Fone', 200.00);
INSERT INTO Orders (idOrderClient, OrderDescription, SendValue) VALUES (1, 'Compra 01', 15.00);

-- Agora o ProductOrder funciona pois o Produto 1 e o Pedido 1 já existem!
INSERT INTO ProductOrder (idPOproduct, idPOorder, poQuantity) VALUES (1, 1, 1);

-- 4. QUERIES PARA TESTAR
SELECT * FROM Clients;
SELECT p.Pname, po.poQuantity FROM Product p 
JOIN ProductOrder po ON p.idProduct = po.idPOproduct;
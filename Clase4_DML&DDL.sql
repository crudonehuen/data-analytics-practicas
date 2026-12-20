-- USE (nombre base de datos);

CREATE DATABASE Clase3_DDL;

USE Clase3_DDL;

-- DDL : Lenguaje de Definicion de Objetos/Datos
-- CREATE, ALTER y DROP

-- Ejemplo de Nomenclaturas :
-- Ordenes de Compra
-- PascalCase : OrdenesDeCompra
-- snakecase : ordenes_de_compra
-- camelCase : ordenesDeCompra

-- Case Sensitive : Sensible a mayusculas/minusculas

CREATE TABLE Clientes (
DNI INT /*IDENTITY (1,1) esto es el autoincremental*/ PRIMARY KEY, 
Nombre VARCHAR(50) NOT NULL,
Apellido VARCHAR(100) NOT NULL,
FechaNacimiento DATE,
Domicilio VARCHAR(100) 
);

SELECT * FROM Clientes;

-- DROP TABLE Clientes;

ALTER TABLE Clientes 
ADD Mail VARCHAR(100);

CREATE TABLE Ventas(
IdVenta INT IDENTITY (1,1) PRIMARY KEY,
Producto VARCHAR(50),
Empleado VARCHAR(50),
DNI INT,

CONSTRAINT FK_Ventas_Clientes
	FOREIGN KEY (DNI)
	REFERENCES Clientes(DNI)
);

-- DML
-- Inserciones : Insert into
SELECT * FROM Clientes;

INSERT INTO Clientes /**/ VALUES (578923175,'Emilio','Dau','10-10-1950','Cordoba 500','emidau@hotmail');
INSERT INTO Clientes (DNI,Nombre,Apellido,Domicilio) VALUES 
(890283,'Ana','Rome','Hipolito 1000'),
(79821,'Julian','Mast','Marca 200');

DELETE FROM Clientes -- WHERE DNI = 2345635
;
--TRUNCATE TABLE Clientes; (deja limpia la tabla de datos, es un delete sin where)

-- Tener cuidado con el DELETE , siempre se usa el where porque sino se elimina todo.

UPDATE Clientes SET FechaNacimiento = '01-10-2031';

UPDATE Clientes SET FechaNacimiento = '01-10-1990' WHERE DNI = 578923175;





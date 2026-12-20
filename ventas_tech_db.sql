-- 1. Limpieza total previa (DROP)
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;

-- 2. Creación de tablas (CREATE)
CREATE TABLE categorias (
    categoria_id INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE productos (
    producto_id INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    categoria_id INT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES categorias(categoria_id)
);

CREATE TABLE clientes (
    cliente_id INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE ventas (
    venta_id INT IDENTITY(1,1) PRIMARY KEY,
    fecha DATE NOT NULL,
    cliente_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES clientes(cliente_id),
    FOREIGN KEY (producto_id) REFERENCES productos(producto_id)
);

-- 3. Inserción de datos (INSERT)
INSERT INTO categorias (nombre) VALUES ('Laptops'), ('Accesorios');

INSERT INTO productos (nombre, precio, categoria_id) 
VALUES ('Notebook Pro 15', 1200.00, 1),
       ('Mouse Inalámbrico', 25.50, 2);

INSERT INTO clientes (nombre, email) 
VALUES ('Ana Pérez', 'ana@email.com');

INSERT INTO ventas (fecha, cliente_id, producto_id, cantidad) 
VALUES ('2024-03-01', 1, 1, 1);

-- 1. Crear y posicionarse en la base de datos del proyecto
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'Ventas_Tech_DB')
BEGIN
    CREATE DATABASE Ventas_Tech_DB;
END;
GO

USE Ventas_Tech_DB;
GO

-- 2. Limpieza de tablas (DROP en orden)
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;
GO

-- =============================================
-- SECCIÓN 2: CREATE TABLES
-- =============================================

CREATE TABLE categorias (
    categoria_id INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE productos (
    producto_id INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    categoria_id INT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES categorias(categoria_id)
);

CREATE TABLE clientes (
    cliente_id INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE ventas (
    venta_id INT IDENTITY(1,1) PRIMARY KEY,
    fecha DATE NOT NULL,
    cliente_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES clientes(cliente_id),
    FOREIGN KEY (producto_id) REFERENCES productos(producto_id)
);
GO

-- =============================================
-- SECCIÓN 3: INSERT DE DATOS
-- =============================================

-- 1. Categorías
INSERT INTO categorias (nombre) 
VALUES ('Laptops'), ('Accesorios'), ('Audio'), ('Monitores');

-- 2. Productos (asociados a las categorías anteriores)
INSERT INTO productos (nombre, precio, categoria_id) 
VALUES 
    ('Notebook Pro 15', 1200.00, 1),
    ('Mouse Inalámbrico', 25.50, 2),
    ('Auriculares Bluetooth', 85.00, 3),
    ('Monitor 24 Pulgadas', 190.00, 4);

-- 3. Clientes
INSERT INTO clientes (nombre, email) 
VALUES 
    ('Ana Pérez', 'ana.perez@email.com'),
    ('Carlos Gómez', 'carlos.gomez@email.com'),
    ('Lucía Fernández', 'lucia.f@email.com');

-- 4. Ventas (asociando clientes y productos existentes)
INSERT INTO ventas (fecha, cliente_id, producto_id, cantidad) 
VALUES 
    ('2024-03-01', 1, 1, 1),
    ('2024-03-02', 2, 2, 2),
    ('2024-03-03', 3, 3, 1),
    ('2024-03-04', 1, 4, 1);
GO


-- =============================================
-- SECCIÓN 4: VALIDACIÓN
-- =============================================

SELECT * FROM categorias;
SELECT * FROM productos;
SELECT * FROM clientes;
SELECT * FROM ventas;
GO

-- RetailChain | Inventario por sucursal
-- Ejecutar el archivo completo en una base de práctica.
-- Los DROP reemplazan las dos tablas de inventario y sus datos.
DROP TABLE IF EXISTS inventario_sucursal_norte;
DROP TABLE IF EXISTS inventario_sucursal_sur;
GO

CREATE TABLE inventario_sucursal_norte (
    id_producto INT,
    nombre_producto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    stock INT NOT NULL
);

CREATE TABLE inventario_sucursal_sur (
    id_producto INT,
    nombre_producto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    stock INT NOT NULL
);

-- Sucursal Norte
INSERT INTO inventario_sucursal_norte (id_producto, nombre_producto, categoria, stock)
VALUES
    (101, N'Laptop Pro 15', N'Computación', 8),
    (102, N'Mouse Inalámbrico', N'Accesorios', 30),
    (103, N'Monitor 4K 27"', N'Computación', 5),
    (104, N'Teclado Mecánico', N'Accesorios', 20),
    (105, N'Auriculares BT Pro', N'Audio', 15),
    (106, N'SSD Externo 1TB', N'Almacenamiento', 10),
    (107, N'Webcam HD 1080p', N'Accesorios', 12);

-- Sucursal Sur
INSERT INTO inventario_sucursal_sur (id_producto, nombre_producto, categoria, stock)
VALUES
    (103, N'Monitor 4K 27"', N'Computación', 3),
    (104, N'Teclado Mecánico', N'Accesorios', 18),
    (106, N'SSD Externo 1TB', N'Almacenamiento', 7),
    (108, N'Laptop Basic 14', N'Computación', 6),
    (109, N'Parlante Bluetooth', N'Audio', 22),
    (110, N'Hub USB-C 7p', N'Accesorios', 35),
    (111, N'Webcam HD 1080p', N'Accesorios', 9);

SELECT * FROM Alumno;




DROP TABLE IF EXISTS inventario;

CREATE TABLE Inventario (
id_producto INT PRIMARY KEY, -- porque es un identificador numerico entero incremental y es clave primaria,
nombre_producto VARCHAR(100) NOT NULL,
categoria VARCHAR(50),
precio_unitario DECIMAL(10,2) NOT NULL,  -- Porque almacena precios que pueden tener decimales y necesitamos precisión ,
stock_actual INT NOT NULL,
stock_minimo INT,
fecha_ingreso DATE, -- porque almacena fechas de ingreso sin necesidad de especificar horario,
activo TINYINT);


INSERT into Inventario (
    id_producto,
    nombre_producto,
    categoria,
    precio_unitario,
    stock_actual,
    stock_minimo,
    fecha_ingreso,
    activo
)
VALUES (1, 'Laptop Pro 15', 'Computación', 1200.00, 15, 3, '2024-01-10', 1),

(2, 'Mouse Inalámbrico', 'Accesorios', 28.00, 80, 10, '2024-01-10', 1),

(3, 'Monitor 4K 27"', 'Computación', 450.00, 12, 2, '2024-01-15', 1),

(4, 'Teclado Mecánico', 'Accesorios', 95.00, 40, 5, '2024-01-15', 1),

(5, 'Laptop Basic 14', 'Computación', 650.00, 20, 3, '2024-02-01', 1),

(6, 'Auriculares BT Pro', 'Audio', 120.00, 35, 5, '2024-02-01', 1),

(7, 'Hub USB-C 7 puertos', 'Accesorios', 45.00, 60, 10, '2024-02-10', 1),

(8, 'Webcam HD 1080p', 'Accesorios', 85.00, 25, 5, '2024-02-10', 1),

(9, 'SSD Externo 1TB', 'Almacenamiento', 130.00, 18, 3, '2024-03-01', 1),

(10, 'Parlante Bluetooth', 'Audio', 60.00, 45, 8, '2024-03-01', 1);

SELECT * FROM Inventario; -- comando para verificar si se actualizo correctamente la tabla

UPDATE Inventario
SET stock_actual = 12
WHERE id_producto = 1;

UPDATE Inventario
SET stock_actual = 68
WHERE id_producto = 2;

UPDATE Inventario
SET stock_actual = 15
WHERE id_producto = 5;

SELECT * FROM Inventario;

UPDATE Inventario
SET activo = 0
WHERE id_producto = 8;

SELECT * FROM Inventario; -- al validar me di cuenta de un error que voy a corregir a continuacion

UPDATE Inventario
SET stock_actual = 20
WHERE id_producto = 5;

UPDATE Inventario
SET stock_actual = 30
WHERE id_producto = 6;

-- ══════════════════════════════════════════
-- BodegaTech — Script de Inventario
-- Autor: Luciana Morales
-- Fecha: 16/12/2026
-- ══════════════════════════════════════════

-- ── SECCIÓN DDL ──────────────────────────
-- DROP TABLE
-- CREATE TABLE

-- ── SECCIÓN DML ──────────────────────────
-- INSERT INTO
-- UPDATE ventas del día
-- UPDATE producto descontinuado
-- SELECT validaciones
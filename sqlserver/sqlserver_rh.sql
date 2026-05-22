CREATE DATABASE rh_mantenimiento_db;
GO

USE rh_mantenimiento_db;
GO

CREATE TABLE puestos (
    id_puesto INT PRIMARY KEY IDENTITY(1,1),
    nombre_puesto VARCHAR(100) NOT NULL,
    salario_base DECIMAL(10,2) NOT NULL
);
GO

CREATE TABLE empleados (
    rfc VARCHAR(13) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    id_puesto INT,
    fecha_contratacion DATE,
    turno VARCHAR(30),

    FOREIGN KEY (id_puesto)
        REFERENCES puestos(id_puesto)
);
GO

CREATE TABLE turnos_asignados (
    id_turno INT PRIMARY KEY IDENTITY(1,1),
    rfc_empleado VARCHAR(13),
    fecha DATE,
    hora_entrada TIME,
    hora_salida TIME,

    FOREIGN KEY (rfc_empleado)
        REFERENCES empleados(rfc)
);
GO

CREATE TABLE proveedores (
    id_proveedor INT PRIMARY KEY IDENTITY(1,1),
    razon_social VARCHAR(150),
    contacto VARCHAR(100),
    telefono VARCHAR(20)
);
GO

CREATE TABLE insumos_cine (
    id_insumo INT PRIMARY KEY IDENTITY(1,1),
    descripcion VARCHAR(150),
    id_proveedor INT,
    stock INT,
    costo_unitario DECIMAL(10,2),

    FOREIGN KEY (id_proveedor)
        REFERENCES proveedores(id_proveedor)
);
GO

CREATE TABLE pedidos_insumos (
    id_pedido INT PRIMARY KEY IDENTITY(1,1),
    id_proveedor INT,
    fecha_pedido DATE,
    total_pagado DECIMAL(10,2),

    FOREIGN KEY (id_proveedor)
        REFERENCES proveedores(id_proveedor)
);
GO

CREATE TABLE mantenimiento_salas (
    id_mantenimiento INT PRIMARY KEY IDENTITY(1,1),
    id_sala INT,
    descripcion_falla VARCHAR(200),
    costo DECIMAL(10,2),
    fecha_resolucion DATE
);
GO

-------------Consultas (80) -----------------------
SELECT * FROM empleados;

SELECT nombre, turno
FROM empleados;

SELECT * FROM puestos
WHERE salario_base > 10000;

SELECT * FROM proveedores
WHERE telefono IS NOT NULL;

SELECT * FROM insumos_cine
WHERE stock > 100;

SELECT COUNT(*) AS total_empleados
FROM empleados;

SELECT AVG(salario_base) AS promedio_salario
FROM puestos;

SELECT MAX(costo_unitario) AS costo_maximo
FROM insumos_cine;

SELECT MIN(costo_unitario) AS costo_minimo
FROM insumos_cine;

SELECT SUM(total_pagado) AS total_pedidos
FROM pedidos_insumos;

SELECT * FROM empleados
ORDER BY nombre ASC;

SELECT * FROM puestos
ORDER BY salario_base DESC;

SELECT TOP 10 * FROM mantenimiento_salas;

SELECT DISTINCT turno
FROM empleados;

SELECT * FROM proveedores
WHERE razon_social LIKE 'A%';

SELECT COUNT(*) AS total_proveedores
FROM proveedores;

SELECT AVG(stock) AS promedio_stock
FROM insumos_cine;

SELECT * FROM empleados
WHERE nombre LIKE 'M%';

SELECT * FROM mantenimiento_salas
WHERE costo > 5000;

SELECT * FROM pedidos_insumos
WHERE total_pagado BETWEEN 5000 AND 30000;

SELECT turno, COUNT(*) AS total
FROM empleados
GROUP BY turno;

SELECT id_proveedor, COUNT(*) AS total_insumos
FROM insumos_cine
GROUP BY id_proveedor;

SELECT AVG(total_pagado) AS promedio_pedidos
FROM pedidos_insumos;

SELECT id_sala, AVG(costo) AS promedio_mantenimiento
FROM mantenimiento_salas
GROUP BY id_sala;

SELECT salario_base, COUNT(*) AS total
FROM puestos
GROUP BY salario_base;

SELECT turno, COUNT(*) AS total
FROM empleados
GROUP BY turno
HAVING COUNT(*) > 10;

SELECT id_proveedor, SUM(stock) AS stock_total
FROM insumos_cine
GROUP BY id_proveedor;

SELECT id_proveedor, AVG(costo_unitario) AS promedio_costo
FROM insumos_cine
GROUP BY id_proveedor;

SELECT id_sala, MAX(costo) AS mantenimiento_mas_caro
FROM mantenimiento_salas
GROUP BY id_sala;

SELECT id_sala, MIN(costo) AS mantenimiento_mas_barato
FROM mantenimiento_salas
GROUP BY id_sala;

SELECT nombre, turno
FROM empleados
WHERE turno IN ('Matutino', 'Nocturno');

SELECT *
FROM puestos
WHERE salario_base BETWEEN 8000 AND 20000;

SELECT *
FROM insumos_cine
WHERE stock BETWEEN 50 AND 300;

SELECT *
FROM mantenimiento_salas
WHERE descripcion_falla LIKE '%dañado%';

SELECT *
FROM proveedores
WHERE razon_social LIKE '%S.A.%';

SELECT COUNT(*) AS total_mantenimientos
FROM mantenimiento_salas;

SELECT AVG(costo) AS promedio_mantenimiento
FROM mantenimiento_salas;

SELECT *
FROM pedidos_insumos
ORDER BY total_pagado DESC;

SELECT *
FROM empleados
ORDER BY fecha_contratacion DESC;

SELECT DISTINCT descripcion_falla
FROM mantenimiento_salas;

SELECT nombre,
CONCAT(nombre, ' - ', turno) AS informacion
FROM empleados;

SELECT nombre_puesto,
CASE
    WHEN salario_base > 20000 THEN 'Alto'
    WHEN salario_base > 10000 THEN 'Medio'
    ELSE 'Bajo'
END AS nivel_salario
FROM puestos;

SELECT *
FROM insumos_cine
WHERE costo_unitario > (
    SELECT AVG(costo_unitario)
    FROM insumos_cine
);

SELECT *
FROM empleados
WHERE fecha_contratacion = (
    SELECT MIN(fecha_contratacion)
    FROM empleados
);

SELECT *
FROM pedidos_insumos
WHERE total_pagado = (
    SELECT MAX(total_pagado)
    FROM pedidos_insumos
);

SELECT *
FROM mantenimiento_salas
WHERE fecha_resolucion > GETDATE()-30;

SELECT UPPER(nombre) AS nombre_mayusculas
FROM empleados;

SELECT LOWER(razon_social) AS proveedor_minusculas
FROM proveedores;

SELECT COUNT(*)
FROM pedidos_insumos
WHERE MONTH(fecha_pedido) = MONTH(GETDATE());

SELECT *
FROM empleados
WHERE id_puesto IN (
    SELECT id_puesto
    FROM puestos
    WHERE salario_base > 15000
);

SELECT *
FROM proveedores
WHERE EXISTS (
    SELECT *
    FROM insumos_cine
    WHERE insumos_cine.id_proveedor = proveedores.id_proveedor
);

SELECT nombre,
LEN(nombre) AS longitud_nombre
FROM empleados;

SELECT descripcion,
SUBSTRING(descripcion,1,4) AS inicio
FROM insumos_cine;

SELECT AVG(total_pagado)
FROM pedidos_insumos
WHERE total_pagado > (
    SELECT MIN(total_pagado)
    FROM pedidos_insumos
);

SELECT *
FROM empleados
WHERE nombre LIKE '%a%';

SELECT *
FROM pedidos_insumos
WHERE DAY(fecha_pedido) = DAY(GETDATE());

SELECT descripcion, costo_unitario
FROM insumos_cine
WHERE costo_unitario > (
    SELECT AVG(costo_unitario)
    FROM insumos_cine
);

SELECT *
FROM mantenimiento_salas
WHERE costo = (
    SELECT MAX(costo)
    FROM mantenimiento_salas
);

SELECT REVERSE(nombre) AS nombre_invertido
FROM empleados;

SELECT *
FROM puestos
WHERE salario_base = (
    SELECT MAX(salario_base)
    FROM puestos
);

SELECT empleados.nombre, puestos.nombre_puesto
FROM empleados
INNER JOIN puestos
ON empleados.id_puesto = puestos.id_puesto;

SELECT proveedores.razon_social, insumos_cine.descripcion
FROM proveedores
INNER JOIN insumos_cine
ON proveedores.id_proveedor = insumos_cine.id_proveedor;

SELECT proveedores.razon_social, pedidos_insumos.total_pagado
FROM proveedores
INNER JOIN pedidos_insumos
ON proveedores.id_proveedor = pedidos_insumos.id_proveedor;

SELECT puestos.nombre_puesto, COUNT(empleados.id_empleado)
FROM puestos
INNER JOIN empleados
ON puestos.id_puesto = empleados.id_puesto
GROUP BY puestos.nombre_puesto;

SELECT proveedores.razon_social, COUNT(insumos_cine.id_insumo)
FROM proveedores
INNER JOIN insumos_cine
ON proveedores.id_proveedor = insumos_cine.id_proveedor
GROUP BY proveedores.razon_social;

SELECT empleados.nombre, puestos.salario_base
FROM empleados
INNER JOIN puestos
ON empleados.id_puesto = puestos.id_puesto;

SELECT mantenimiento_salas.id_sala, mantenimiento_salas.descripcion_falla
FROM mantenimiento_salas
INNER JOIN pedidos_insumos
ON mantenimiento_salas.id_sala = pedidos_insumos.id_pedido;

SELECT proveedores.razon_social, insumos_cine.stock
FROM proveedores
INNER JOIN insumos_cine
ON proveedores.id_proveedor = insumos_cine.id_proveedor;

SELECT empleados.nombre, puestos.nombre_puesto
FROM empleados
LEFT JOIN puestos
ON empleados.id_puesto = puestos.id_puesto;

SELECT proveedores.razon_social, insumos_cine.descripcion
FROM proveedores
LEFT JOIN insumos_cine
ON proveedores.id_proveedor = insumos_cine.id_proveedor;

SELECT proveedores.razon_social, pedidos_insumos.total_pagado
FROM proveedores
LEFT JOIN pedidos_insumos
ON proveedores.id_proveedor = pedidos_insumos.id_proveedor;

SELECT puestos.nombre_puesto, empleados.nombre
FROM puestos
LEFT JOIN empleados
ON puestos.id_puesto = empleados.id_puesto;

SELECT empleados.nombre, puestos.nombre_puesto
FROM empleados
RIGHT JOIN puestos
ON empleados.id_puesto = puestos.id_puesto;

SELECT proveedores.razon_social, insumos_cine.descripcion
FROM proveedores
RIGHT JOIN insumos_cine
ON proveedores.id_proveedor = insumos_cine.id_proveedor;

SELECT proveedores.razon_social, pedidos_insumos.total_pagado
FROM proveedores
RIGHT JOIN pedidos_insumos
ON proveedores.id_proveedor = pedidos_insumos.id_proveedor;

SELECT puestos.nombre_puesto, empleados.nombre
FROM puestos
RIGHT JOIN empleados
ON puestos.id_puesto = empleados.id_puesto;

SELECT empleados.nombre, puestos.nombre_puesto, puestos.salario_base
FROM empleados
INNER JOIN puestos
ON empleados.id_puesto = puestos.id_puesto
ORDER BY puestos.salario_base DESC;

SELECT proveedores.razon_social, insumos_cine.descripcion, insumos_cine.stock
FROM proveedores
INNER JOIN insumos_cine
ON proveedores.id_proveedor = insumos_cine.id_proveedor
ORDER BY insumos_cine.stock DESC;

SELECT proveedores.razon_social, pedidos_insumos.total_pagado
FROM proveedores
INNER JOIN pedidos_insumos
ON proveedores.id_proveedor = pedidos_insumos.id_proveedor
WHERE pedidos_insumos.total_pagado > 10000;

SELECT empleados.nombre, puestos.nombre_puesto
FROM empleados
INNER JOIN puestos
ON empleados.id_puesto = puestos.id_puesto
WHERE puestos.salario_base > 12000;

------------ Trigger -----------------------------
CREATE TABLE log_empleados (
    id_log INT IDENTITY(1,1) PRIMARY KEY,
    accion VARCHAR(100),
    fecha DATETIME DEFAULT GETDATE()
);

GO

CREATE TRIGGER trg_insert_empleado
ON empleados
AFTER INSERT
AS
BEGIN
    INSERT INTO log_empleados (accion)
    VALUES ('Nuevo empleado insertado')
END;

GO

CREATE TRIGGER trg_delete_empleado
ON empleados
AFTER DELETE
AS
BEGIN
    INSERT INTO log_empleados (accion)
    VALUES ('Empleado eliminado')
END;

GO
CREATE TABLE sucursales (
    id_sucursal SERIAL PRIMARY KEY,
    nombre_cine VARCHAR(100),
    ciudad VARCHAR(100),
    direccion TEXT
);

CREATE TABLE ingresos_diarios (
    id_ingreso SERIAL PRIMARY KEY,
    id_sucursal INT,
    fecha DATE,
    total_taquilla DECIMAL(12,2),
    total_dulceria DECIMAL(12,2),

    FOREIGN KEY (id_sucursal)
        REFERENCES sucursales(id_sucursal)
);

CREATE TABLE membresias (
    id_membresia SERIAL PRIMARY KEY,
    id_cliente INT,
    nivel VARCHAR(50),
    fecha_adquisicion DATE,
    costo_anual DECIMAL(10,2)
);

CREATE TABLE campanas_marketing (
    id_campana SERIAL PRIMARY KEY,
    nombre VARCHAR(150),
    presupuesto DECIMAL(12,2),
    fecha_inicio DATE,
    fecha_fin DATE
);

CREATE TABLE gastos_operativos (
    id_gasto SERIAL PRIMARY KEY,
    id_sucursal INT,
    concepto VARCHAR(150),
    monto DECIMAL(12,2),
    fecha_gasto DATE,

    FOREIGN KEY (id_sucursal)
        REFERENCES sucursales(id_sucursal)
);

CREATE TABLE log_auditoria (
    id_log SERIAL PRIMARY KEY,
    usuario VARCHAR(100),
    modulo VARCHAR(100),
    accion VARCHAR(50),
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    detalles JSONB
);

------ Consultas (80) -----------------------
SELECT * FROM sucursales;

SELECT nombre_cine, ciudad
FROM sucursales;

SELECT * FROM ingresos_diarios
WHERE total_taquilla > 50000;

SELECT * FROM membresias
WHERE costo_anual > 2000;

SELECT * FROM campanas_marketing
WHERE presupuesto > 30000;

SELECT COUNT(*) AS total_sucursales
FROM sucursales;

SELECT AVG(total_taquilla) AS promedio_taquilla
FROM ingresos_diarios;

SELECT MAX(total_dulceria) AS maximo_dulceria
FROM ingresos_diarios;

SELECT MIN(total_dulceria) AS minimo_dulceria
FROM ingresos_diarios;

SELECT SUM(monto) AS total_gastos
FROM gastos_operativos;

SELECT * FROM sucursales
ORDER BY ciudad ASC;

SELECT * FROM ingresos_diarios
ORDER BY total_taquilla DESC;

SELECT * FROM membresias
LIMIT 10;

SELECT DISTINCT nivel
FROM membresias;

SELECT * FROM campanas_marketing
WHERE nombre LIKE 'A%';

SELECT COUNT(*) AS total_campanas
FROM campanas_marketing;

SELECT AVG(costo_anual) AS promedio_membresias
FROM membresias;

SELECT * FROM sucursales
WHERE nombre_cine LIKE 'C%';

SELECT * FROM gastos_operativos
WHERE monto > 10000;

SELECT * FROM log_auditoria
WHERE accion = 'INSERT';

SELECT ciudad, COUNT(*) AS total
FROM sucursales
GROUP BY ciudad;

SELECT id_sucursal, AVG(total_taquilla) AS promedio_taquilla
FROM ingresos_diarios
GROUP BY id_sucursal;

SELECT nivel, COUNT(*) AS total
FROM membresias
GROUP BY nivel;

SELECT accion, COUNT(*) AS total
FROM log_auditoria
GROUP BY accion;

SELECT id_sucursal, SUM(monto) AS total_gastos
FROM gastos_operativos
GROUP BY id_sucursal;

SELECT ciudad, COUNT(*) AS total
FROM sucursales
GROUP BY ciudad
HAVING COUNT(*) >= 1;

SELECT nivel, AVG(costo_anual) AS promedio
FROM membresias
GROUP BY nivel;

SELECT id_sucursal, MAX(total_taquilla) AS mayor_ingreso
FROM ingresos_diarios
GROUP BY id_sucursal;

SELECT id_sucursal, MIN(total_taquilla) AS menor_ingreso
FROM ingresos_diarios
GROUP BY id_sucursal;

SELECT accion, COUNT(*) AS total
FROM log_auditoria
GROUP BY accion
HAVING COUNT(*) > 10;

SELECT *
FROM membresias
WHERE nivel IN ('Oro', 'Platino');

SELECT *
FROM gastos_operativos
WHERE monto BETWEEN 5000 AND 30000;

SELECT *
FROM ingresos_diarios
WHERE total_taquilla BETWEEN 20000 AND 80000;

SELECT *
FROM campanas_marketing
WHERE presupuesto BETWEEN 10000 AND 70000;

SELECT *
FROM log_auditoria
WHERE modulo LIKE '%Ventas%';

SELECT COUNT(*) AS total_logs
FROM log_auditoria;

SELECT AVG(monto) AS promedio_gastos
FROM gastos_operativos;

SELECT *
FROM ingresos_diarios
ORDER BY fecha DESC;

SELECT *
FROM membresias
ORDER BY costo_anual DESC;

SELECT DISTINCT modulo
FROM log_auditoria;

SELECT nombre_cine,
CONCAT(nombre_cine, ' - ', ciudad) AS informacion
FROM sucursales;

SELECT nivel,
CASE
    WHEN costo_anual > 4000 THEN 'Premium'
    WHEN costo_anual > 2000 THEN 'Media'
    ELSE 'Basica'
END AS categoria
FROM membresias;

SELECT *
FROM ingresos_diarios
WHERE total_taquilla > (
    SELECT AVG(total_taquilla)
    FROM ingresos_diarios
);

SELECT *
FROM membresias
WHERE costo_anual = (
    SELECT MAX(costo_anual)
    FROM membresias
);

SELECT *
FROM gastos_operativos
WHERE monto = (
    SELECT MIN(monto)
    FROM gastos_operativos
);

SELECT *
FROM ingresos_diarios
WHERE fecha > CURRENT_DATE - INTERVAL '30 days';

SELECT UPPER(nombre_cine) AS sucursal_mayuscula
FROM sucursales;

SELECT LOWER(nombre) AS campana_minusculas
FROM campanas_marketing;

SELECT COUNT(*)
FROM ingresos_diarios
WHERE EXTRACT(MONTH FROM fecha) =
EXTRACT(MONTH FROM CURRENT_DATE);

SELECT *
FROM membresias
WHERE id_cliente IN (
    SELECT id_cliente
    FROM membresias
    WHERE costo_anual > 3000
);

SELECT *
FROM sucursales
WHERE EXISTS (
    SELECT *
    FROM ingresos_diarios
    WHERE ingresos_diarios.id_sucursal = sucursales.id_sucursal
);

SELECT nombre_cine,
LENGTH(nombre_cine) AS longitud
FROM sucursales;

SELECT nombre,
SUBSTRING(nombre,1,5) AS inicio
FROM campanas_marketing;

SELECT AVG(monto)
FROM gastos_operativos
WHERE monto > (
    SELECT MIN(monto)
    FROM gastos_operativos
);

SELECT *
FROM sucursales
WHERE ciudad LIKE '%a%';

SELECT *
FROM ingresos_diarios
WHERE EXTRACT(DAY FROM fecha) =
EXTRACT(DAY FROM CURRENT_DATE);

SELECT total_taquilla
FROM ingresos_diarios
WHERE total_taquilla > (
    SELECT AVG(total_taquilla)
    FROM ingresos_diarios
);

SELECT *
FROM gastos_operativos
WHERE monto = (
    SELECT MAX(monto)
    FROM gastos_operativos
);

SELECT REVERSE(nombre_cine)
FROM sucursales;

SELECT *
FROM campanas_marketing
WHERE presupuesto = (
    SELECT MAX(presupuesto)
    FROM campanas_marketing
);

----------------- Triggers -------------------
CREATE TABLE log_sucursales (
    id_log SERIAL PRIMARY KEY,
    accion VARCHAR(100),
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE OR REPLACE FUNCTION fn_log_sucursal()
RETURNS TRIGGER AS
$$
BEGIN

    INSERT INTO log_sucursales (accion)
    VALUES ('Nueva sucursal insertada');

    RETURN NEW;

END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_insert_sucursal
AFTER INSERT
ON sucursales
FOR EACH ROW
EXECUTE FUNCTION fn_log_sucursal();

USE taquilla_dulceria_db;

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefono VARCHAR(20),
    puntos_lealtad INT DEFAULT 0
);

CREATE TABLE peliculas (
    id_pelicula INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    duracion_min INT NOT NULL,
    clasificacion VARCHAR(10),
    genero VARCHAR(50)
);

CREATE TABLE salas (
    id_sala INT AUTO_INCREMENT PRIMARY KEY,
    numero_sala INT NOT NULL UNIQUE,
    capacidad INT NOT NULL,
    tipo_sala VARCHAR(50)
);

CREATE TABLE funciones (
    id_funcion INT AUTO_INCREMENT PRIMARY KEY,
    id_pelicula INT NOT NULL,
    id_sala INT NOT NULL,
    horario_inicio DATETIME NOT NULL,
    idioma VARCHAR(30),

    FOREIGN KEY (id_pelicula)
        REFERENCES peliculas(id_pelicula),

    FOREIGN KEY (id_sala)
        REFERENCES salas(id_sala)
);

CREATE TABLE boletos (
    id_boleto INT AUTO_INCREMENT PRIMARY KEY,
    id_funcion INT NOT NULL,
    id_cliente INT NOT NULL,
    asiento VARCHAR(10),
    precio DECIMAL(10,2),

    FOREIGN KEY (id_funcion)
        REFERENCES funciones(id_funcion),

    FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente)
);

CREATE TABLE productos_dulceria (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    categoria VARCHAR(50),
    precio DECIMAL(10,2)
);

CREATE TABLE ventas_dulceria (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    fecha_compra DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente),

    FOREIGN KEY (id_producto)
        REFERENCES productos_dulceria(id_producto)
);

----- Consultas (80) ---------------

SELECT * FROM clientes;

SELECT nombre, email
FROM clientes;

SELECT * FROM peliculas
WHERE genero = 'Acción';

SELECT * FROM salas
WHERE capacidad > 100;

SELECT * FROM boletos
WHERE precio > 100;

SELECT COUNT(*) AS total_clientes
FROM clientes;

SELECT AVG(precio) AS promedio_boletos
FROM boletos;

SELECT MAX(precio) AS boleto_mas_caro
FROM boletos;

SELECT MIN(precio) AS boleto_mas_barato
FROM boletos;

SELECT SUM(precio) AS ingresos_boletos
FROM boletos;

SELECT * FROM peliculas
ORDER BY duracion_min DESC;

SELECT * FROM clientes
ORDER BY puntos_lealtad DESC;

SELECT * FROM funciones
LIMIT 10;

SELECT DISTINCT genero
FROM peliculas;

SELECT * FROM productos_dulceria
WHERE categoria = 'Snack';

SELECT COUNT(*) AS total_ventas
FROM ventas_dulceria;

SELECT AVG(cantidad) AS promedio_productos
FROM ventas_dulceria;

SELECT * FROM boletos
WHERE asiento LIKE 'A%';

SELECT * FROM clientes
WHERE nombre LIKE 'M%';

SELECT * FROM funciones
WHERE idioma = 'Español';

SELECT genero, COUNT(*) AS total
FROM peliculas
GROUP BY genero;

SELECT idioma, COUNT(*) AS total_funciones
FROM funciones
GROUP BY idioma;

SELECT categoria, AVG(precio) AS promedio
FROM productos_dulceria
GROUP BY categoria;

SELECT id_cliente, COUNT(*) AS boletos_comprados
FROM boletos
GROUP BY id_cliente
ORDER BY boletos_comprados DESC;

SELECT id_producto, SUM(cantidad) AS total_vendido
FROM ventas_dulceria
GROUP BY id_producto;

SELECT clasificacion, COUNT(*) AS total
FROM peliculas
GROUP BY clasificacion;

SELECT tipo_sala, AVG(capacidad) AS promedio_capacidad
FROM salas
GROUP BY tipo_sala;

SELECT idioma, AVG(precio) AS promedio_precio
FROM boletos
INNER JOIN funciones
ON boletos.id_funcion = funciones.id_funcion
GROUP BY idioma;

SELECT genero, AVG(duracion_min) AS promedio_duracion
FROM peliculas
GROUP BY genero;

SELECT id_cliente, SUM(precio) AS total_gastado
FROM boletos
GROUP BY id_cliente
ORDER BY total_gastado DESC;

SELECT categoria, MAX(precio) AS producto_mas_caro
FROM productos_dulceria
GROUP BY categoria;

SELECT categoria, MIN(precio) AS producto_mas_barato
FROM productos_dulceria
GROUP BY categoria;

SELECT idioma, COUNT(*) AS total
FROM funciones
GROUP BY idioma
HAVING COUNT(*) > 10;

SELECT genero, COUNT(*) AS total
FROM peliculas
GROUP BY genero
HAVING COUNT(*) >= 2;

SELECT id_funcion, COUNT(*) AS boletos_vendidos
FROM boletos
GROUP BY id_funcion
HAVING COUNT(*) > 3;

SELECT nombre, puntos_lealtad
FROM clientes
WHERE puntos_lealtad BETWEEN 200 AND 800;

SELECT *
FROM boletos
WHERE precio BETWEEN 80 AND 150;

SELECT *
FROM peliculas
WHERE clasificacion IN ('A', 'B', 'B15');

SELECT *
FROM funciones
WHERE idioma IN ('Español', 'Subtitulada');

SELECT *
FROM productos_dulceria
WHERE categoria <> 'Snack';

SELECT genero, COUNT(*) AS total
FROM peliculas
GROUP BY genero;

SELECT idioma, COUNT(*) AS total_funciones
FROM funciones
GROUP BY idioma;

SELECT categoria, AVG(precio) AS promedio
FROM productos_dulceria
GROUP BY categoria;

SELECT id_cliente, COUNT(*) AS boletos_comprados
FROM boletos
GROUP BY id_cliente
ORDER BY boletos_comprados DESC;

SELECT id_producto, SUM(cantidad) AS total_vendido
FROM ventas_dulceria
GROUP BY id_producto;

SELECT clasificacion, COUNT(*) AS total
FROM peliculas
GROUP BY clasificacion;

SELECT tipo_sala, AVG(capacidad) AS promedio_capacidad
FROM salas
GROUP BY tipo_sala;

SELECT idioma, AVG(precio) AS promedio_precio
FROM boletos
INNER JOIN funciones
ON boletos.id_funcion = funciones.id_funcion
GROUP BY idioma;

SELECT genero, AVG(duracion_min) AS promedio_duracion
FROM peliculas
GROUP BY genero;

SELECT id_cliente, SUM(precio) AS total_gastado
FROM boletos
GROUP BY id_cliente
ORDER BY total_gastado DESC;

SELECT categoria, MAX(precio) AS producto_mas_caro
FROM productos_dulceria
GROUP BY categoria;

SELECT categoria, MIN(precio) AS producto_mas_barato
FROM productos_dulceria
GROUP BY categoria;

SELECT idioma, COUNT(*) AS total
FROM funciones
GROUP BY idioma
HAVING COUNT(*) > 10;

SELECT genero, COUNT(*) AS total
FROM peliculas
GROUP BY genero
HAVING COUNT(*) >= 2;

SELECT id_funcion, COUNT(*) AS boletos_vendidos
FROM boletos
GROUP BY id_funcion
HAVING COUNT(*) > 3;

SELECT nombre, puntos_lealtad
FROM clientes
WHERE puntos_lealtad BETWEEN 200 AND 800;

SELECT *
FROM boletos
WHERE precio BETWEEN 80 AND 150;

SELECT *
FROM peliculas
WHERE clasificacion IN ('A', 'B', 'B15');

SELECT *
FROM funciones
WHERE idioma IN ('Español', 'Subtitulada');

SELECT *
FROM productos_dulceria
WHERE categoria <> 'Snack';

SELECT nombre,
CONCAT(nombre, ' - ', email) AS informacion
FROM clientes;

SELECT titulo,
CASE
    WHEN duracion_min > 150 THEN 'Larga'
    WHEN duracion_min > 100 THEN 'Media'
    ELSE 'Corta'
END AS clasificacion_duracion
FROM peliculas;

SELECT *
FROM boletos
WHERE precio > (
    SELECT AVG(precio)
    FROM boletos
);

SELECT *
FROM clientes
WHERE puntos_lealtad = (
    SELECT MAX(puntos_lealtad)
    FROM clientes
);

SELECT *
FROM peliculas
WHERE duracion_min = (
    SELECT MIN(duracion_min)
    FROM peliculas
);

SELECT *
FROM funciones
WHERE horario_inicio > NOW();

SELECT *
FROM ventas_dulceria
WHERE fecha_compra >= CURDATE() - INTERVAL 30 DAY;

SELECT nombre,
UPPER(nombre) AS nombre_mayusculas
FROM clientes;

SELECT titulo,
LOWER(titulo) AS titulo_minusculas
FROM peliculas;

SELECT COUNT(*)
FROM funciones
WHERE MONTH(horario_inicio) = MONTH(NOW());

SELECT *
FROM boletos
WHERE id_cliente IN (
    SELECT id_cliente
    FROM clientes
    WHERE puntos_lealtad > 500
);

SELECT *
FROM peliculas
WHERE EXISTS (
    SELECT *
    FROM funciones
    WHERE funciones.id_pelicula = peliculas.id_pelicula
);

SELECT nombre,
LENGTH(nombre) AS longitud_nombre
FROM clientes;

SELECT titulo,
SUBSTRING(titulo,1,5) AS inicio_titulo
FROM peliculas;

SELECT AVG(precio)
FROM boletos
WHERE precio > (
    SELECT MIN(precio)
    FROM boletos
);

SELECT *
FROM clientes
WHERE email LIKE '%gmail%';

SELECT *
FROM funciones
WHERE DAY(horario_inicio) = DAY(NOW());

SELECT titulo,
duracion_min
FROM peliculas
WHERE duracion_min > (
    SELECT AVG(duracion_min)
    FROM peliculas
);

SELECT *
FROM ventas_dulceria
WHERE cantidad = (
    SELECT MAX(cantidad)
    FROM ventas_dulceria
);

SELECT nombre,
REVERSE(nombre) AS nombre_invertido
FROM clientes;

SELECT clientes.nombre, boletos.asiento, boletos.precio
FROM clientes
INNER JOIN boletos
ON clientes.id_cliente = boletos.id_cliente;

SELECT peliculas.titulo, funciones.horario_inicio
FROM peliculas
INNER JOIN funciones
ON peliculas.id_pelicula = funciones.id_pelicula;

SELECT salas.numero_sala, funciones.id_funcion
FROM salas
INNER JOIN funciones
ON salas.id_sala = funciones.id_sala;

SELECT clientes.nombre, ventas_dulceria.cantidad
FROM clientes
INNER JOIN ventas_dulceria
ON clientes.id_cliente = ventas_dulceria.id_cliente;

SELECT productos_dulceria.nombre, ventas_dulceria.cantidad
FROM productos_dulceria
INNER JOIN ventas_dulceria
ON productos_dulceria.id_producto = ventas_dulceria.id_producto;

SELECT peliculas.titulo, salas.tipo_sala
FROM peliculas
INNER JOIN funciones
ON peliculas.id_pelicula = funciones.id_pelicula
INNER JOIN salas
ON funciones.id_sala = salas.id_sala;

SELECT clientes.nombre, peliculas.titulo
FROM clientes
INNER JOIN boletos
ON clientes.id_cliente = boletos.id_cliente
INNER JOIN funciones
ON boletos.id_funcion = funciones.id_funcion
INNER JOIN peliculas
ON funciones.id_pelicula = peliculas.id_pelicula;

SELECT clientes.nombre, productos_dulceria.nombre
FROM clientes
INNER JOIN ventas_dulceria
ON clientes.id_cliente = ventas_dulceria.id_cliente
INNER JOIN productos_dulceria
ON ventas_dulceria.id_producto = productos_dulceria.id_producto;

SELECT peliculas.genero, COUNT(boletos.id_boleto)
FROM peliculas
INNER JOIN funciones
ON peliculas.id_pelicula = funciones.id_pelicula
INNER JOIN boletos
ON funciones.id_funcion = boletos.id_funcion
GROUP BY peliculas.genero;

SELECT salas.tipo_sala, COUNT(funciones.id_funcion)
FROM salas
INNER JOIN funciones
ON salas.id_sala = funciones.id_sala
GROUP BY salas.tipo_sala;

SELECT clientes.nombre, boletos.precio
FROM clientes
LEFT JOIN boletos
ON clientes.id_cliente = boletos.id_cliente;

SELECT peliculas.titulo, funciones.id_funcion
FROM peliculas
LEFT JOIN funciones
ON peliculas.id_pelicula = funciones.id_pelicula;

SELECT productos_dulceria.nombre, ventas_dulceria.cantidad
FROM productos_dulceria
LEFT JOIN ventas_dulceria
ON productos_dulceria.id_producto = ventas_dulceria.id_producto;

SELECT salas.numero_sala, funciones.horario_inicio
FROM salas
LEFT JOIN funciones
ON salas.id_sala = funciones.id_sala;

SELECT clientes.nombre, ventas_dulceria.fecha_compra
FROM clientes
LEFT JOIN ventas_dulceria
ON clientes.id_cliente = ventas_dulceria.id_cliente;

SELECT clientes.nombre, boletos.asiento
FROM clientes
RIGHT JOIN boletos
ON clientes.id_cliente = boletos.id_cliente;

SELECT peliculas.titulo, funciones.horario_inicio
FROM peliculas
RIGHT JOIN funciones
ON peliculas.id_pelicula = funciones.id_pelicula;

SELECT salas.numero_sala, funciones.id_funcion
FROM salas
RIGHT JOIN funciones
ON salas.id_sala = funciones.id_sala;

SELECT productos_dulceria.nombre, ventas_dulceria.cantidad
FROM productos_dulceria
RIGHT JOIN ventas_dulceria
ON productos_dulceria.id_producto = ventas_dulceria.id_producto;

SELECT clientes.nombre, peliculas.titulo, boletos.precio
FROM clientes
INNER JOIN boletos
ON clientes.id_cliente = boletos.id_cliente
INNER JOIN funciones
ON boletos.id_funcion = funciones.id_funcion
INNER JOIN peliculas
ON funciones.id_pelicula = peliculas.id_pelicula
ORDER BY boletos.precio DESC;

--------- Trigger -------
CREATE TABLE log_boletos (
    id_log INT AUTO_INCREMENT PRIMARY KEY,
    accion VARCHAR(50),
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER $$

CREATE TRIGGER trg_insert_boleto
AFTER INSERT ON boletos
FOR EACH ROW
BEGIN
    INSERT INTO log_boletos (accion)
    VALUES ('Nuevo boleto insertado');
END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_delete_boleto
AFTER DELETE ON boletos
FOR EACH ROW
BEGIN
    INSERT INTO log_boletos (accion)
    VALUES ('Boleto eliminado');
END$$

DELIMITER ;
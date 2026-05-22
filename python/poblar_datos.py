from faker import Faker
import random

import mysql.connector
import psycopg2
import pyodbc

fake = Faker('es_MX')

# ==================================================
# MYSQL
# ==================================================

mysql_conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root123",
    database="taquilla_dulceria_db"
)

mysql_cursor = mysql_conn.cursor()

print("✅ Conectado a MySQL")


for i in range(100):

    sql = """
    INSERT INTO clientes
    (nombre, email, telefono, puntos_lealtad)
    VALUES (%s, %s, %s, %s)
    """

    valores = (
        fake.name(),
        fake.unique.email(),
        fake.phone_number(),
        random.randint(0, 1000)
    )

    mysql_cursor.execute(sql, valores)

mysql_conn.commit()

print("✅ Clientes insertados")


clasificaciones = ['AA', 'A', 'B', 'B15', 'C']
generos = ['Acción', 'Drama', 'Comedia', 'Terror']

for i in range(30):

    sql = """
    INSERT INTO peliculas
    (titulo, duracion_min, clasificacion, genero)
    VALUES (%s, %s, %s, %s)
    """

    valores = (
        fake.sentence(nb_words=3),
        random.randint(80, 180),
        random.choice(clasificaciones),
        random.choice(generos)
    )

    mysql_cursor.execute(sql, valores)

mysql_conn.commit()

print("✅ Peliculas insertadas")


tipos = ['IMAX', 'VIP', '3D']

for i in range(1, 11):

    sql = """
    INSERT INTO salas
    (numero_sala, capacidad, tipo_sala)
    VALUES (%s, %s, %s)
    """

    valores = (
        i,
        random.randint(50, 300),
        random.choice(tipos)
    )

    mysql_cursor.execute(sql, valores)

mysql_conn.commit()

print("✅ Salas insertadas")


mysql_cursor.execute("SELECT id_cliente FROM clientes")
clientes_ids = [row[0] for row in mysql_cursor.fetchall()]

mysql_cursor.execute("SELECT id_pelicula FROM peliculas")
peliculas_ids = [row[0] for row in mysql_cursor.fetchall()]

mysql_cursor.execute("SELECT id_sala FROM salas")
salas_ids = [row[0] for row in mysql_cursor.fetchall()]


idiomas = ['Español', 'Inglés', 'Subtitulada']

for i in range(100):

    sql = """
    INSERT INTO funciones
    (id_pelicula, id_sala, horario_inicio, idioma)
    VALUES (%s, %s, %s, %s)
    """

    valores = (
        random.choice(peliculas_ids),
        random.choice(salas_ids),
        fake.date_time_between(
            start_date='-30d',
            end_date='+30d'
        ),
        random.choice(idiomas)
    )

    mysql_cursor.execute(sql, valores)

mysql_conn.commit()

print("✅ Funciones insertadas")

mysql_cursor.execute("SELECT id_funcion FROM funciones")
funciones_ids = [row[0] for row in mysql_cursor.fetchall()]


for i in range(500):

    asiento = f"{random.choice(['A','B','C','D'])}{random.randint(1,20)}"

    sql = """
    INSERT INTO boletos
    (id_funcion, id_cliente, asiento, precio)
    VALUES (%s, %s, %s, %s)
    """

    valores = (
        random.choice(funciones_ids),
        random.choice(clientes_ids),
        asiento,
        random.randint(60, 180)
    )

    mysql_cursor.execute(sql, valores)

mysql_conn.commit()

print("✅ Boletos insertados")


productos = [
    ('Palomitas', 'Snack'),
    ('Nachos', 'Snack'),
    ('Hot Dog', 'Snack'),
    ('Coca Cola', 'Bebida'),
    ('Chocolate', 'Dulce')
]

for producto in productos:

    sql = """
    INSERT INTO productos_dulceria
    (nombre, categoria, precio)
    VALUES (%s, %s, %s)
    """

    valores = (
        producto[0],
        producto[1],
        random.randint(40, 150)
    )

    mysql_cursor.execute(sql, valores)

mysql_conn.commit()

print("✅ Productos insertados")

mysql_cursor.execute(
    "SELECT id_producto FROM productos_dulceria"
)

productos_ids = [row[0] for row in mysql_cursor.fetchall()]


for i in range(500):

    sql = """
    INSERT INTO ventas_dulceria
    (id_cliente, id_producto, cantidad, fecha_compra)
    VALUES (%s, %s, %s, %s)
    """

    valores = (
        random.choice(clientes_ids),
        random.choice(productos_ids),
        random.randint(1, 5),
        fake.date_time_between(
            start_date='-30d',
            end_date='now'
        )
    )

    mysql_cursor.execute(sql, valores)

mysql_conn.commit()

print("🚀 MYSQL COMPLETAMENTE POBLADO")

# ==================================================
# SQL SERVER
# ==================================================

sqlserver_conn = pyodbc.connect(
    'DRIVER={ODBC Driver 17 for SQL Server};'
    'SERVER=localhost,1433;'
    'DATABASE=rh_mantenimiento_db;'
    'UID=sa;'
    'PWD=Password123!;'
    'TrustServerCertificate=yes;'
)

sql_cursor = sqlserver_conn.cursor()

print("✅ Conectado a SQL Server")


puestos = [
    ('Gerente', 25000),
    ('Supervisor', 18000),
    ('Cajero', 9000),
    ('Limpieza', 8000),
    ('Dulcería', 8500)
]

for puesto in puestos:

    sql = """
    INSERT INTO puestos
    (nombre_puesto, salario_base)
    VALUES (?, ?)
    """

    sql_cursor.execute(sql, puesto)

sqlserver_conn.commit()

print("✅ Puestos insertados")

sql_cursor.execute("SELECT id_puesto FROM puestos")
puestos_ids = [row[0] for row in sql_cursor.fetchall()]


for i in range(100):

    sql = """
    INSERT INTO empleados
    (rfc, nombre, id_puesto, fecha_contratacion, turno)
    VALUES (?, ?, ?, ?, ?)
    """

    valores = (
        fake.unique.bothify(text='????######???'),
        fake.name(),
        random.choice(puestos_ids),
        fake.date_between(
            start_date='-5y',
            end_date='today'
        ),
        random.choice([
            'Matutino',
            'Vespertino',
            'Nocturno'
        ])
    )

    sql_cursor.execute(sql, valores)

sqlserver_conn.commit()

print("✅ Empleados insertados")


for i in range(20):

    sql = """
    INSERT INTO proveedores
    (razon_social, contacto, telefono)
    VALUES (?, ?, ?)
    """

    valores = (
        fake.company(),
        fake.name(),
        fake.phone_number()
    )

    sql_cursor.execute(sql, valores)

sqlserver_conn.commit()

print("✅ Proveedores insertados")

sql_cursor.execute(
    "SELECT id_proveedor FROM proveedores"
)

proveedores_ids = [
    row[0] for row in sql_cursor.fetchall()
]


for i in range(100):

    sql = """
    INSERT INTO insumos_cine
    (descripcion, id_proveedor, stock, costo_unitario)
    VALUES (?, ?, ?, ?)
    """

    valores = (
        fake.word(),
        random.choice(proveedores_ids),
        random.randint(1, 500),
        random.randint(50, 3000)
    )

    sql_cursor.execute(sql, valores)

sqlserver_conn.commit()

print("✅ Insumos insertados")


for i in range(100):

    sql = """
    INSERT INTO pedidos_insumos
    (id_proveedor, fecha_pedido, total_pagado)
    VALUES (?, ?, ?)
    """

    valores = (
        random.choice(proveedores_ids),
        fake.date_between(
            start_date='-1y',
            end_date='today'
        ),
        random.randint(1000, 50000)
    )

    sql_cursor.execute(sql, valores)

sqlserver_conn.commit()

print("✅ Pedidos insertados")


fallas = [
    'Pantalla dañada',
    'Audio defectuoso',
    'Proyector dañado',
    'Butacas rotas'
]

for i in range(50):

    sql = """
    INSERT INTO mantenimiento_salas
    (id_sala, descripcion_falla, costo, fecha_resolucion)
    VALUES (?, ?, ?, ?)
    """

    valores = (
        random.randint(1, 10),
        random.choice(fallas),
        random.randint(1000, 10000),
        fake.date_between(
            start_date='-1y',
            end_date='today'
        )
    )

    sql_cursor.execute(sql, valores)

sqlserver_conn.commit()

print("🚀 SQL SERVER COMPLETAMENTE POBLADO")

# ==================================================
# POSTGRESQL
# ==================================================

postgres_conn = psycopg2.connect(
    host="localhost",
    user="postgres",
    password="postgres123",
    database="finanzas_corporativo_db",
    port="5432"
)

pg_cursor = postgres_conn.cursor()

print("✅ Conectado a PostgreSQL")


for i in range(10):

    sql = """
    INSERT INTO sucursales
    (nombre_cine, ciudad, direccion)
    VALUES (%s, %s, %s)
    """

    valores = (
        fake.company(),
        fake.city(),
        fake.address()
    )

    pg_cursor.execute(sql, valores)

postgres_conn.commit()

print("✅ Sucursales insertadas")

pg_cursor.execute(
    "SELECT id_sucursal FROM sucursales"
)

sucursales_ids = [
    row[0] for row in pg_cursor.fetchall()
]



for i in range(200):

    sql = """
    INSERT INTO ingresos_diarios
    (id_sucursal, fecha, total_taquilla, total_dulceria)
    VALUES (%s, %s, %s, %s)
    """

    valores = (
        random.choice(sucursales_ids),
        fake.date_between(
            start_date='-1y',
            end_date='today'
        ),
        random.randint(10000, 100000),
        random.randint(3000, 20000)
    )

    pg_cursor.execute(sql, valores)

postgres_conn.commit()

print("✅ Ingresos insertados")


niveles = ['Bronce', 'Plata', 'Oro', 'Platino']

for i in range(100):

    sql = """
    INSERT INTO membresias
    (id_cliente, nivel, fecha_adquisicion, costo_anual)
    VALUES (%s, %s, %s, %s)
    """

    valores = (
        random.randint(1, 100),
        random.choice(niveles),
        fake.date_between(
            start_date='-3y',
            end_date='today'
        ),
        random.randint(500, 5000)
    )

    pg_cursor.execute(sql, valores)

postgres_conn.commit()

print("✅ Membresias insertadas")


for i in range(30):

    fecha_inicio = fake.date_between(
        start_date='-1y',
        end_date='today'
    )

    fecha_fin = fake.date_between(
        start_date='today',
        end_date='+6m'
    )

    sql = """
    INSERT INTO campanas_marketing
    (nombre, presupuesto, fecha_inicio, fecha_fin)
    VALUES (%s, %s, %s, %s)
    """

    valores = (
        fake.catch_phrase(),
        random.randint(5000, 100000),
        fecha_inicio,
        fecha_fin
    )

    pg_cursor.execute(sql, valores)

postgres_conn.commit()

print("✅ Campañas insertadas")


for i in range(150):

    sql = """
    INSERT INTO gastos_operativos
    (id_sucursal, concepto, monto, fecha_gasto)
    VALUES (%s, %s, %s, %s)
    """

    valores = (
        random.choice(sucursales_ids),
        fake.word(),
        random.randint(1000, 50000),
        fake.date_between(
            start_date='-1y',
            end_date='today'
        )
    )

    pg_cursor.execute(sql, valores)

postgres_conn.commit()

print("✅ Gastos insertados")

acciones = [
    'INSERT',
    'UPDATE',
    'DELETE'
]

for i in range(100):

    sql = """
    INSERT INTO log_auditoria
    (usuario, modulo, accion, detalles)
    VALUES (%s, %s, %s, %s)
    """

    valores = (
        fake.user_name(),
        random.choice([
            'Ventas',
            'RH',
            'Finanzas'
        ]),
        random.choice(acciones),
        '{"evento":"simulado"}'
    )

    pg_cursor.execute(sql, valores)

postgres_conn.commit()

print("🚀 POSTGRESQL COMPLETAMENTE POBLADO")

print("\n🔥 TODAS LAS BASES FUERON POBLADAS CORRECTAMENTE")
-- =======================================================
-- 1. ELIMINAR TABLAS SI YA EXISTEN
-- =======================================================
DROP TABLE IF EXISTS vehiculo CASCADE;
DROP TABLE IF EXISTS lote CASCADE;
DROP TABLE IF EXISTS concesionario CASCADE;

-- =======================================================
-- 2. CREAR TABLAS
-- =======================================================

-- Tabla de Lotes
CREATE TABLE lote (
    codigo_lote SERIAL PRIMARY KEY,
    fecha_llegada DATE NOT NULL,
    pais_origen VARCHAR(50) NOT NULL
);

-- Tabla de Concesionarios
CREATE TABLE concesionario (
    codigo_concesionario SERIAL PRIMARY KEY,
    nombre_comercial VARCHAR(100) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    persona_contacto VARCHAR(100) NOT NULL
);

-- Tabla de Vehículos
CREATE TABLE vehiculo (
    numero_serie VARCHAR(50) PRIMARY KEY,
    modelo VARCHAR(50) NOT NULL,
    marca VARCHAR(50) NOT NULL,
    anio_fabricacion INT CHECK (anio_fabricacion >= 1900),
    velocidad_maxima INT CHECK (velocidad_maxima > 0),
    precio_declarado NUMERIC(12,2) NOT NULL,

    -- Claves foráneas
    codigo_lote INT REFERENCES lote(codigo_lote),
    codigo_concesionario INT REFERENCES concesionario(codigo_concesionario)
);

-- =======================================================
-- 3. INSERTAR DATOS DE PRUEBA
-- =======================================================

INSERT INTO lote (fecha_llegada, pais_origen)
VALUES
    ('2025-08-20', 'Japón'),
    ('2025-07-15', 'Alemania'),
    ('2025-06-10', 'Estados Unidos');

INSERT INTO concesionario (nombre_comercial, direccion, persona_contacto)
VALUES
    ('Autos Reu', 'Av. Principal 123, Retalhuleu', 'Carlos López'),
    ('MegaCar GT', 'Zona 10, Ciudad de Guatemala', 'Ana Morales'),
    ('Importadora Xpress', 'Km 15 Carretera al Pacífico', 'Luis Pérez');

INSERT INTO vehiculo (numero_serie, modelo, marca, anio_fabricacion, velocidad_maxima, precio_declarado, codigo_lote, codigo_concesionario)
VALUES
    ('ABC123XYZ', 'Corolla', 'Toyota', 2023, 180, 25000.00, 1, 1),
    ('DEF456UVW', 'Civic', 'Honda', 2022, 200, 27000.50, 1, 2),
    ('GHI789RST', 'Golf', 'Volkswagen', 2021, 210, 30000.00, 2, 3),
    ('JKL321MNO', 'Mustang', 'Ford', 2024, 280, 55000.75, 3, 1);

-- =======================================================
-- 4. CONSULTAS DE VERIFICACIÓN
-- =======================================================

SELECT * FROM lote;
SELECT * FROM concesionario;
SELECT * FROM vehiculo;

SELECT v.numero_serie, v.modelo, v.marca, v.anio_fabricacion,
       v.precio_declarado, l.pais_origen, c.nombre_comercial
FROM vehiculo v
JOIN lote l ON v.codigo_lote = l.codigo_lote
JOIN concesionario c ON v.codigo_concesionario = c.codigo_concesionario;

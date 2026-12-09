DROP TABLE BODEGA_GRANDE CASCADE CONSTRAINTS;
DROP TABLE BODEGA_MEDIANA CASCADE CONSTRAINTS;
DROP TABLE CASILLERO CASCADE CONSTRAINTS;
DROP TABLE UNIDAD_ALMACENAJE CASCADE CONSTRAINTS;
DROP TABLE CLIENTE CASCADE CONSTRAINTS;

-- 1. Tabla CLIENTE (entidad relacionada 1 a muchos)
CREATE TABLE CLIENTE (
    id NUMBER PRIMARY KEY,
    rut VARCHAR2(12) NOT NULL UNIQUE,
    nombre VARCHAR2(50) NOT NULL,
    apellido VARCHAR2(50) NOT NULL,
    telefono VARCHAR2(15) NOT NULL,
    correo VARCHAR2(100) NOT NULL
);

-- 2. Tabla UNIDAD_ALMACENAJE (clase abstracta / atributos comunes)
-- cliente_id es nullable porque una unidad disponible o en mantención puede no tener cliente asignado
CREATE TABLE UNIDAD_ALMACENAJE (
    id VARCHAR2(10) PRIMARY KEY, -- Formato BT-XXX
    tipo_unidad VARCHAR2(20) NOT NULL CHECK (tipo_unidad IN ('CASILLERO', 'BODEGA_MEDIANA', 'BODEGA_GRANDE')),
    estado VARCHAR2(25) NOT NULL CHECK (estado IN ('Disponible', 'Arrendado', 'En Mantenimiento')),
    precio_base_mensual NUMBER(10, 2) NOT NULL CHECK (precio_base_mensual > 0),
    metros_cuadrados NUMBER(8, 2) NOT NULL CHECK (metros_cuadrados > 0),
    cliente_id NUMBER REFERENCES CLIENTE(id)
);

-- 3. Subtabla CASILLERO
CREATE TABLE CASILLERO (
    id VARCHAR2(10) PRIMARY KEY REFERENCES UNIDAD_ALMACENAJE(id) ON DELETE CASCADE,
    tipo_seguridad VARCHAR2(20) NOT NULL CHECK (tipo_seguridad IN ('Básico', 'Medio', 'Alto')),
    candado_incluido NUMBER(1) NOT NULL CHECK (candado_incluido IN (0, 1))
);

-- 4. Subtabla BODEGA_MEDIANA
CREATE TABLE BODEGA_MEDIANA (
    id VARCHAR2(10) PRIMARY KEY REFERENCES UNIDAD_ALMACENAJE(id) ON DELETE CASCADE,
    altura_metros NUMBER(5, 2) NOT NULL CHECK (altura_metros > 0),
    capacidad_maxima_kg NUMBER(10, 2) NOT NULL CHECK (capacidad_maxima_kg > 0)
);

-- 5. Subtabla BODEGA_GRANDE
CREATE TABLE BODEGA_GRANDE (
    id VARCHAR2(10) PRIMARY KEY REFERENCES UNIDAD_ALMACENAJE(id) ON DELETE CASCADE,
    altura_metros NUMBER(5, 2) NOT NULL CHECK (altura_metros > 0),
    capacidad_maxima_kg NUMBER(10, 2) NOT NULL CHECK (capacidad_maxima_kg > 0),
    acceso_vehicular NUMBER(1) NOT NULL CHECK (acceso_vehicular IN (0, 1)),
    climatizada NUMBER(1) NOT NULL CHECK (climatizada IN (0, 1))
);

-- Datos de prueba iniciales
INSERT INTO CLIENTE (id, rut, nombre, apellido, telefono, correo)
VALUES (1, '12.345.678-9', 'Camila', 'Soto', '+56987654321', 'camila.soto@email.cl');

INSERT INTO CLIENTE (id, rut, nombre, apellido, telefono, correo)
VALUES (2, '98.765.432-1', 'Diego', 'Muñoz', '+56912345678', 'diego.munoz@email.cl');

-- Casillero (BT-001)
INSERT INTO UNIDAD_ALMACENAJE (id, tipo_unidad, estado, precio_base_mensual, metros_cuadrados, cliente_id)
VALUES ('BT-001', 'CASILLERO', 'Arrendado', 25000, 1.5, 1);

INSERT INTO CASILLERO (id, tipo_seguridad, candado_incluido)
VALUES ('BT-001', 'Alto', 1);

-- Bodega Mediana (BT-002)
INSERT INTO UNIDAD_ALMACENAJE (id, tipo_unidad, estado, precio_base_mensual, metros_cuadrados, cliente_id)
VALUES ('BT-002', 'BODEGA_MEDIANA', 'Disponible', 80000, 12.0, NULL);

INSERT INTO BODEGA_MEDIANA (id, altura_metros, capacidad_maxima_kg)
VALUES ('BT-002', 2.5, 1500);

-- Bodega Grande (BT-003)
INSERT INTO UNIDAD_ALMACENAJE (id, tipo_unidad, estado, precio_base_mensual, metros_cuadrados, cliente_id)
VALUES ('BT-003', 'BODEGA_GRANDE', 'En Mantenimiento', 150000, 30.0, NULL);

INSERT INTO BODEGA_GRANDE (id, altura_metros, capacidad_maxima_kg, acceso_vehicular, climatizada)
VALUES ('BT-003', 4.0, 5000, 1, 1);

COMMIT;
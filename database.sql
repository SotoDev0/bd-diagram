
-- Motor: PostgreSQL
-- Base de datos

CREATE DATABASE erp_agricola;


-- TABLAS DE REFERENCIA
CREATE TABLE Rol (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE Topografia (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE Geotecnia (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE Orientacion (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE FormaTerreno (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE Vegetacion (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE TipoCultivo (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE EstadoCultivo (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE TipoAlmacen (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE CategoriaInsumo (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE UnidadMedida (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    abreviatura VARCHAR(10) NOT NULL
);

CREATE TABLE TipoCliente (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE EstadoVenta (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE TipoPago (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);


-- TABLAS MAESTRAS
CREATE TABLE Usuario (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    password VARCHAR(255) NOT NULL,
    cargo VARCHAR(100),
    rol_id INTEGER REFERENCES Rol(id),
    fecha_creacion TIMESTAMP DEFAULT NOW()
);

CREATE TABLE Terreno (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    superficie_m2 DECIMAL(10,2) NOT NULL,
    topografia_id INTEGER REFERENCES Topografia(id),
    geotecnia_id INTEGER REFERENCES Geotecnia(id),
    orientacion_id INTEGER REFERENCES Orientacion(id),
    forma_id INTEGER REFERENCES FormaTerreno(id)
);

CREATE TABLE UsuarioTerreno (
    usuario_id INTEGER REFERENCES Usuario(id),
    terreno_id INTEGER REFERENCES Terreno(id),
    PRIMARY KEY (usuario_id, terreno_id)
);

CREATE TABLE Parcela (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    superficie_m2 DECIMAL(10,2) NOT NULL,
    topografia_id INTEGER REFERENCES Topografia(id),
    orientacion_id INTEGER REFERENCES Orientacion(id),
    vegetacion_id INTEGER REFERENCES Vegetacion(id),
    tiene_agua BOOLEAN DEFAULT FALSE,
    tiene_electricidad BOOLEAN DEFAULT FALSE,
    tiene_fosa_septica BOOLEAN DEFAULT FALSE,
    terreno_id INTEGER REFERENCES Terreno(id)
);

CREATE TABLE Cultivo (
    id SERIAL PRIMARY KEY,
    tipo_cultivo_id INTEGER REFERENCES TipoCultivo(id),
    fecha_siembra DATE NOT NULL,
    fecha_estimada_cosecha DATE,
    fecha_real_cosecha DATE,
    estado_id INTEGER REFERENCES EstadoCultivo(id),
    cantidad_siembra_kg DECIMAL(10,2),
    parcela_id INTEGER REFERENCES Parcela(id),
    usuario_id INTEGER REFERENCES Usuario(id)
);

CREATE TABLE Almacen (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    capacidad_maxima_kg DECIMAL(10,2) NOT NULL,
    tipo_almacen_id INTEGER REFERENCES TipoAlmacen(id)
);

CREATE TABLE Produccion (
    id SERIAL PRIMARY KEY,
    cultivo_id INTEGER REFERENCES Cultivo(id),
    cantidad_cosechada_kg DECIMAL(10,2) NOT NULL,
    cantidad_perdida_kg DECIMAL(10,2) DEFAULT 0,
    causa_perdida TEXT,
    usuario_id INTEGER REFERENCES Usuario(id)
);

CREATE TABLE ProduccionAlmacen (
    id SERIAL PRIMARY KEY,
    produccion_id INTEGER REFERENCES Produccion(id),
    almacen_id INTEGER REFERENCES Almacen(id),
    cantidad_kg DECIMAL(10,2) NOT NULL,
    fecha_almacenamiento TIMESTAMP DEFAULT NOW()
);

CREATE TABLE Inventario (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    categoria_id INTEGER REFERENCES CategoriaInsumo(id),
    cantidad DECIMAL(10,2) NOT NULL DEFAULT 0,
    unidad_medida_id INTEGER REFERENCES UnidadMedida(id),
    stock_minimo DECIMAL(10,2) NOT NULL,
    precio_unitario DECIMAL(10,2)
);

CREATE TABLE MovimientoInventario (
    id SERIAL PRIMARY KEY,
    inventario_id INTEGER REFERENCES Inventario(id),
    tipo_movimiento TEXT NOT NULL,
    cantidad DECIMAL(10,2) NOT NULL,
    fecha TIMESTAMP DEFAULT NOW(),
    usuario_id INTEGER REFERENCES Usuario(id)
);

CREATE TABLE Cliente (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100),
    rut VARCHAR(12) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefono VARCHAR(20),
    tipo_cliente_id INTEGER REFERENCES TipoCliente(id)
);

CREATE TABLE Venta (
    id SERIAL PRIMARY KEY,
    fecha_venta TIMESTAMP DEFAULT NOW(),
    estado_id INTEGER REFERENCES EstadoVenta(id),
    tipo_pago_id INTEGER REFERENCES TipoPago(id),
    cliente_id INTEGER REFERENCES Cliente(id),
    usuario_id INTEGER REFERENCES Usuario(id)
);

CREATE TABLE DetalleVenta (
    id SERIAL PRIMARY KEY,
    venta_id INTEGER REFERENCES Venta(id),
    produccion_id INTEGER REFERENCES Produccion(id),
    cantidad_kg DECIMAL(10,2) NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL
);

CREATE TABLE Bitacora (
    id SERIAL PRIMARY KEY,
    usuario_id INTEGER REFERENCES Usuario(id),
    mensaje TEXT NOT NULL,
    fecha_creacion TIMESTAMP DEFAULT NOW()
);
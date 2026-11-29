-- Ejercicio 8 - Tablas en 3FN pasadas a SQLite
-- Generado a partir de ejercicio_8_3FN.xlsx
-- Uso: sqlite3 ejercicio_8.db < ejercicio_8.sql

PRAGMA foreign_keys = ON;

-- Borrado en orden inverso para poder re-ejecutar el script
DROP TABLE IF EXISTS pro_ord;
DROP TABLE IF EXISTS pro_prov;
DROP TABLE IF EXISTS pro_dep;
DROP TABLE IF EXISTS orden_de_compra;
DROP TABLE IF EXISTS proveedor;
DROP TABLE IF EXISTS producto;
DROP TABLE IF EXISTS deposito;

-- ===================== CREACION DE TABLAS =====================
CREATE TABLE deposito (
    id_deposito TEXT PRIMARY KEY,
    numero_de_deposito INTEGER UNIQUE,
    nombre TEXT,
    calle TEXT,
    numero INTEGER,
    ciudad TEXT,
    responsible_a_cargo TEXT,
    capacidad TEXT
);

CREATE TABLE producto (
    id_producto TEXT PRIMARY KEY,
    codigo_de_barras TEXT UNIQUE,
    descripcion TEXT,
    peso TEXT,
    largo_cm INTEGER,
    ancho_cm INTEGER,
    alto_cm INTEGER,
    stock_minimo_de_seguridad INTEGER
);

CREATE TABLE proveedor (
    id_proveedor TEXT PRIMARY KEY,
    tipo_de_identificacion_fiscal TEXT,
    numero_de_identificacion_fiscal TEXT,
    razon_social TEXT,
    pais_de_origen TEXT,
    persona_de_contacto TEXT,
    email TEXT UNIQUE,
    UNIQUE (tipo_de_identificacion_fiscal, numero_de_identificacion_fiscal)
);

CREATE TABLE orden_de_compra (
    id_orden_de_compra TEXT PRIMARY KEY,
    numero_de_orden TEXT UNIQUE,
    fecha_de_emision TEXT,
    estado TEXT,
    fecha_de_entrega_estimada TEXT,
    id_proveedor TEXT NOT NULL UNIQUE,
    FOREIGN KEY (id_proveedor) REFERENCES proveedor(id_proveedor)
);

CREATE TABLE pro_dep (
    id_pro_dep TEXT PRIMARY KEY,
    id_producto TEXT NOT NULL,
    id_deposito TEXT NOT NULL,
    stock_disponible INTEGER,
    UNIQUE (id_producto, id_deposito),
    FOREIGN KEY (id_producto) REFERENCES producto(id_producto),
    FOREIGN KEY (id_deposito) REFERENCES deposito(id_deposito)
);

CREATE TABLE pro_prov (
    id_pro_prov TEXT PRIMARY KEY,
    id_producto TEXT NOT NULL,
    id_proveedor TEXT NOT NULL,
    precio_de_costo INTEGER,
    UNIQUE (id_producto, id_proveedor),
    FOREIGN KEY (id_producto) REFERENCES producto(id_producto),
    FOREIGN KEY (id_proveedor) REFERENCES proveedor(id_proveedor)
);

CREATE TABLE pro_ord (
    id_pro_ord TEXT PRIMARY KEY,
    id_producto TEXT NOT NULL,
    id_orden_de_compra TEXT NOT NULL,
    cantidad_pedida INTEGER,
    precio_pactado INTEGER,
    UNIQUE (id_producto, id_orden_de_compra),
    FOREIGN KEY (id_producto) REFERENCES producto(id_producto),
    FOREIGN KEY (id_orden_de_compra) REFERENCES orden_de_compra(id_orden_de_compra)
);

-- ===================== CARGA DE DATOS =====================
INSERT INTO deposito (id_deposito, numero_de_deposito, nombre, calle, numero, ciudad, responsible_a_cargo, capacidad) VALUES
    ('DP001', 1, 'Depósito Central', 'Ruta 7 km', 12, 'Luján de Cuyo', 'Ricardo Villegas', '2500 pallets'),
    ('DP002', 2, 'Depósito Norte', 'Calle Industrial', 450, 'Las Heras', 'Mariana Salinas', '1800 pallets'),
    ('DP003', 3, 'Depósito Sur', 'Ruta 40 km', 3270, 'San Rafael', 'Héctor Bustos', '1200 pallets'),
    ('DP004', 4, 'Depósito Este', 'Av. Acceso Este', 8900, 'Rivadavia', 'Silvia Cornejo', '2000 pallets'),
    ('DP005', 5, 'Depósito Zona Franca', 'Parque Industrial', 15, 'Godoy Cruz', 'Leandro Maure', '900 pallets');

INSERT INTO producto (id_producto, codigo_de_barras, descripcion, peso, largo_cm, ancho_cm, alto_cm, stock_minimo_de_seguridad) VALUES
    ('PR001', '7791234500017', 'Yerba mate 1 kg', '1 kg', 25, 15, 8, 200),
    ('PR002', '7791234500024', 'Aceite de girasol 900 ml', '0,9 kg', 10, 10, 25, 150),
    ('PR003', '7791234500031', 'Fideos secos 500 g', '0,5 kg', 28, 18, 5, 300),
    ('PR004', '7791234500048', 'Detergente líquido 750 ml', '0,8 kg', 9, 6, 24, 100),
    ('PR005', '7791234500055', 'Arroz largo fino 1 kg', '1 kg', 22, 14, 7, 250);

INSERT INTO proveedor (id_proveedor, tipo_de_identificacion_fiscal, numero_de_identificacion_fiscal, razon_social, pais_de_origen, persona_de_contacto, email) VALUES
    ('PV001', 'CUIT', '30-71234567-1', 'Molinos del Oeste S.A.', 'Argentina', 'Gustavo Ferreyra', 'ventas@molinosdeloeste.com'),
    ('PV002', 'CUIT', '30-70987654-2', 'Aceitera Pampeana S.A.', 'Argentina', 'Lorena Paz', 'comercial@aceiterapampeana.com'),
    ('PV003', 'CUIT', '30-71456789-2', 'Pastificio San José S.R.L.', 'Argentina', 'Raúl Montes', 'pedidos@pastificiosanjose.com'),
    ('PV004', 'CNPJ', '12.345.678/0001-95', 'Limpex Brasil Ltda.', 'Brasil', 'Camila Barbosa', 'vendas@limpexbrasil.com'),
    ('PV005', 'CUIT', '30-70123988-8', 'Arrocera del Litoral S.A.', 'Argentina', 'Esteban Roldán', 'contacto@arroceradellitoral.com');

INSERT INTO orden_de_compra (id_orden_de_compra, numero_de_orden, fecha_de_emision, estado, fecha_de_entrega_estimada, id_proveedor) VALUES
    ('OC001', 'OC-2026-0001', '2026-10-01', 'Recibida', '2026-10-15', 'PV001'),
    ('OC002', 'OC-2026-0002', '2026-10-12', 'Recibida', '2026-10-26', 'PV002'),
    ('OC003', 'OC-2026-0003', '2026-10-28', 'En tránsito', '2026-11-12', 'PV003'),
    ('OC004', 'OC-2026-0004', '2026-11-04', 'Aprobada', '2026-11-25', 'PV004'),
    ('OC005', 'OC-2026-0005', '2026-11-09', 'Emitida', '2026-11-30', 'PV005');

INSERT INTO pro_dep (id_pro_dep, id_producto, id_deposito, stock_disponible) VALUES
    ('PD001', 'PR001', 'DP001', 650),
    ('PD002', 'PR002', 'DP002', 420),
    ('PD003', 'PR003', 'DP003', 780),
    ('PD004', 'PR004', 'DP001', 90),
    ('PD005', 'PR005', 'DP004', 310);

INSERT INTO pro_prov (id_pro_prov, id_producto, id_proveedor, precio_de_costo) VALUES
    ('PP001', 'PR001', 'PV001', 5200),
    ('PP002', 'PR002', 'PV002', 1800),
    ('PP003', 'PR003', 'PV003', 950),
    ('PP004', 'PR004', 'PV004', 1450),
    ('PP005', 'PR005', 'PV005', 1300);

INSERT INTO pro_ord (id_pro_ord, id_producto, id_orden_de_compra, cantidad_pedida, precio_pactado) VALUES
    ('PO001', 'PR001', 'OC001', 500, 5200),
    ('PO002', 'PR002', 'OC002', 800, 1800),
    ('PO003', 'PR003', 'OC003', 1200, 950),
    ('PO004', 'PR004', 'OC004', 600, 1450),
    ('PO005', 'PR005', 'OC005', 900, 1300);

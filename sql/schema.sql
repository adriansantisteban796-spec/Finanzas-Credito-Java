CREATE DATABASE IF NOT EXISTS finanzas_creditos
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE finanzas_creditos;

CREATE TABLE roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(100) NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    rol_id INT NOT NULL,
    activo TINYINT(1) NOT NULL DEFAULT 1,
    FOREIGN KEY (rol_id) REFERENCES roles(id)
);

CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    dni VARCHAR(8) NOT NULL UNIQUE,
    nombres VARCHAR(80) NOT NULL,
    apellidos VARCHAR(80) NOT NULL,
    telefono VARCHAR(15),
    email VARCHAR(100),
    ingreso_mensual DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE prestamos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    usuario_id INT NOT NULL,
    monto_solicitado DECIMAL(12, 2) NOT NULL,
    tasa_interes_mensual DECIMAL(6, 4) NOT NULL, -- Ej: 0.0250 = 2.5% mensual
    plazo_meses INT NOT NULL,
    cuota_mensual DECIMAL(12, 2) NOT NULL,
    fecha_desembolso DATE NOT NULL,
    estado ENUM('PENDIENTE', 'ACTIVO', 'CANCELADO', 'MOROSO') NOT NULL DEFAULT 'ACTIVO',
    FOREIGN KEY (cliente_id) REFERENCES clientes(id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

CREATE TABLE cuotas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    prestamo_id INT NOT NULL,
    numero_cuota INT NOT NULL,
    fecha_vencimiento DATE NOT NULL,
    monto_capital DECIMAL(12, 2) NOT NULL,
    monto_interes DECIMAL(12, 2) NOT NULL,
    monto_cuota DECIMAL(12, 2) NOT NULL,
    mora DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
    fecha_pago DATETIME NULL,
    estado ENUM('PENDIENTE', 'PAGADO', 'VENCIDO') NOT NULL DEFAULT 'PENDIENTE',
    FOREIGN KEY (prestamo_id) REFERENCES prestamos(id)
);

CREATE TABLE pagos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cuota_id INT NOT NULL,
    usuario_id INT NOT NULL,
    monto_pagado DECIMAL(12, 2) NOT NULL,
    metodo_pago ENUM('EFECTIVO', 'TRANSFERENCIA', 'YAPE_PLIN') NOT NULL DEFAULT 'EFECTIVO',
    fecha_pago DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    comprobante_numero VARCHAR(30) NOT NULL UNIQUE,
    FOREIGN KEY (cuota_id) REFERENCES cuotas(id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Datos semilla de roles
INSERT INTO roles (nombre) VALUES ('ADMINISTRADOR'), ('ASESOR'), ('CAJERO');
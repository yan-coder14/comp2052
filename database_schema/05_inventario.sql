-- Purgar y restablecer el entorno del sistema de inventario personal y activos
DROP DATABASE IF EXISTS inventario_personal;

CREATE DATABASE inventario_personal CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE inventario_personal;

-- =========================================================
-- CONTROLES DE ACCESO Y SEGURIDAD PERIMETRAL (RBAC)
-- =========================================================

-- Crear tabla de roles operativos para la gestión de inventario
CREATE TABLE role (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(64) UNIQUE NOT NULL
);

-- Crear tabla de usuarios (Administradores, Usuarios regulares y Propietarios)
CREATE TABLE user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(64) UNIQUE NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    password_hash VARCHAR(256) NOT NULL,
    role_id INT NOT NULL,
    FOREIGN KEY (role_id) REFERENCES role(id) ON DELETE RESTRICT
);

-- =========================================================
-- CONTROL DE ACTIVOS E INVENTARIO VALORADO (Estructura Extendida)
-- =========================================================

-- Crear tabla de ítems con métricas de auditoría y control de activos añadidas
CREATE TABLE item (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    cantidad INT DEFAULT 1 NOT NULL,
    precio_estimado DECIMAL(10, 2) DEFAULT 0.00 NOT NULL,
    ubicacion VARCHAR(100) NOT NULL,
    fecha_adquisicion DATE NOT NULL,
    
    -- --- COLUMNAS EXTENDIDAS EXCLUSIVAS (Tu firma de diseño) ---
    codigo_rastreo VARCHAR(100) UNIQUE NULL,             # Código de barra o número de serie único
    ultima_actualizacion DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP NOT NULL, # Auditoría de cambios
    -- -----------------------------------------------------------
    
    owner_id INT NOT NULL,
    FOREIGN KEY (owner_id) REFERENCES user(id) ON DELETE CASCADE
);

-- =========================================================
-- INYECCIÓN DE DATOS MAESTROS (Seeders del Sistema)
-- =========================================================

-- Insertar roles autorizados para la gobernanza del control de activos
INSERT INTO role (name) VALUES ('Admin'), ('Usuario'), ('Owner');
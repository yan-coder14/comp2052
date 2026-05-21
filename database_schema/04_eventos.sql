-- Purgar y restablecer el entorno del sistema de administración de eventos
DROP DATABASE IF EXISTS administrador_eventos;

CREATE DATABASE administrador_eventos CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE administrador_eventos;

-- =========================================================
-- CONTROLES DE ACCESO Y SEGURIDAD PERIMETRAL (RBAC)
-- =========================================================

-- Crear tabla de roles operativos para la gestión de eventos
CREATE TABLE role (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(64) UNIQUE NOT NULL
);

-- Crear tabla de usuarios (Organizadores, Participantes y Administradores)
CREATE TABLE user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(64) UNIQUE NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    password_hash VARCHAR(256) NOT NULL,
    role_id INT NOT NULL,
    FOREIGN KEY (role_id) REFERENCES role(id) ON DELETE RESTRICT
);

-- =========================================================
-- PLANIFICACIÓN LOGÍSTICA Y CONTROL DE EVENTOS (Estructura Extendida)
-- =========================================================

-- Crear tabla de eventos con métricas financieras y de auditoría añadidas
CREATE TABLE evento (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    ubicacion VARCHAR(200) NOT NULL,
    fecha_hora DATETIME NOT NULL,
    capacidad INT NOT NULL,
    descripcion TEXT NOT NULL,
    
    -- --- COLUMNAS EXTENDIDAS EXCLUSIVAS (Tu firma de diseño) ---
    costo_registro DECIMAL(10, 2) DEFAULT 0.00 NOT NULL, # Control de acceso financiero / taquilla
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL # Auditoría de creación en sistema
    -- -----------------------------------------------------------
);

-- =========================================================
-- INYECCIÓN DE DATOS MAESTROS (Seeders del Sistema)
-- =========================================================

-- Insertar roles autorizados para la gobernanza del ecosistema de eventos
INSERT INTO role (name) VALUES ('Admin'), ('Organizador'), ('Participante');
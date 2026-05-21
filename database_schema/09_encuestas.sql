-- Purgar y restablecer el entorno del sistema de encuestas y escrutinio de votaciones
DROP DATABASE IF EXISTS encuestas_votaciones;

CREATE DATABASE encuestas_votaciones CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE encuestas_votaciones;

-- =========================================================
-- CONTROLES DE ACCESO Y SEGURIDAD PERIMETRAL (RBAC)
-- =========================================================

-- Crear tabla de roles operativos para la gestión de votaciones
CREATE TABLE role (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(64) UNIQUE NOT NULL
);

-- Crear tabla de usuarios (Votantes, Moderadores y Administradores)
CREATE TABLE user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(64) UNIQUE NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    password_hash VARCHAR(256) NOT NULL,
    role_id INT NOT NULL,
    FOREIGN KEY (role_id) REFERENCES role(id) ON DELETE RESTRICT
);

-- =========================================================
-- SISTEMA DE ESCRUTINIO Y EXPEDIENTES DE ENCUESTAS (Estructura Extendida)
-- =========================================================

-- Crear tabla de encuestas con métricas de participación y auditoría añadidas
CREATE TABLE encuesta (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    pregunta TEXT NOT NULL,
    tipo ENUM('única', 'múltiple') DEFAULT 'única' NOT NULL,
    opciones TEXT NOT NULL, -- Almacena las opciones de respuesta estructuradas
    fecha_cierre DATE NOT NULL,
    
    -- --- COLUMNAS EXTENDIDAS EXCLUSIVAS (Tu firma de diseño) ---
    votos_totales_conteo INT DEFAULT 0 NOT NULL,         # Métrica rápida de participación / auditoría
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL # Registro de apertura del proceso
    -- -----------------------------------------------------------
);

-- =========================================================
-- INYECCIÓN DE DATOS MAESTROS (Seeders del Sistema)
-- =========================================================

-- Insertar roles autorizados para la gobernanza del sistema electoral / encuestas
INSERT INTO role (name) VALUES ('Admin'), ('Moderador'), ('Votante');
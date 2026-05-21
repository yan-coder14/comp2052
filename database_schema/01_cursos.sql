-- Purgar y restablecer el entorno de la base de datos para la UIPR
DROP DATABASE IF EXISTS gestion_cursos;

CREATE DATABASE gestion_cursos CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gestion_cursos;

-- =========================================================
-- CONTROLES DE ACCESO BASADOS EN ROLES (RBAC)
-- =========================================================

-- Crear tabla de roles institucionales
CREATE TABLE role (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(64) UNIQUE NOT NULL
);

-- Crear tabla de usuarios autorizados
CREATE TABLE user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(64) UNIQUE NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    password_hash VARCHAR(256) NOT NULL,
    role_id INT NOT NULL,
    FOREIGN KEY (role_id) REFERENCES role(id) ON DELETE RESTRICT
);

-- =========================================================
-- EXPEDIENTES ACADÉMICOS Y CURRICULARES 
-- =========================================================

-- Crear tabla de cursos con columnas extendidas alineadas al backend de Flask
CREATE TABLE curso (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    descripcion TEXT NOT NULL,
    
    -- --- COLUMNAS EXTENDIDAS EXCLUSIVAS ---
    creditos INT DEFAULT 3 NOT NULL,
    modalidad VARCHAR(50) DEFAULT 'En Línea' NOT NULL,
    cupo_maximo INT DEFAULT 30 NOT NULL,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    -- --------------------------------------
    
    profesor_id INT NOT NULL,
    FOREIGN KEY (profesor_id) REFERENCES user(id) ON DELETE CASCADE
);

-- =========================================================
-- INYECCIÓN DE DATOS MAESTROS (Seeders Básicos)
-- =========================================================

-- Insertar roles nativos del sistema administrativo
INSERT INTO role (name) VALUES ('Admin'), ('Professor'), ('Student');

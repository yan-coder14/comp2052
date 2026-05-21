-- Purgar y restablecer el entorno del sistema de información bibliotecaria
DROP DATABASE IF EXISTS gestor_biblioteca;

CREATE DATABASE gestor_biblioteca CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gestor_biblioteca;

-- =========================================================
-- CONTROLES DE ACCESO Y SEGURIDAD PERIMETRAL (RBAC)
-- =========================================================

-- Crear tabla de roles administrativos de la biblioteca
CREATE TABLE role (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(64) UNIQUE NOT NULL
);

-- Crear tabla de usuarios del ecosistema literario
CREATE TABLE user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(64) UNIQUE NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    password_hash VARCHAR(256) NOT NULL,
    role_id INT NOT NULL,
    FOREIGN KEY (role_id) REFERENCES role(id) ON DELETE RESTRICT
);

-- =========================================================
-- ACERVO BIBLIOGRÁFICO Y CONTROL DE INVENTARIO (Estructura Extendida)
-- =========================================================

-- Crear tabla de libros con métricas de auditoría añadidas
CREATE TABLE libro (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL, -- El ISBN debe ser único por estándar internacional
    categoria VARCHAR(50) NOT NULL,
    estado ENUM('Disponible', 'Prestado', 'En Mantenimiento') DEFAULT 'Disponible' NOT NULL,
    anio_publicacion INT NOT NULL,
    
    -- --- COLUMNAS EXTENDIDAS EXCLUSIVAS (Tu firma de diseño) ---
    cantidad_ejemplares INT DEFAULT 1 NOT NULL,          -- Control de volumen físico
    fecha_ingreso DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL -- Auditoría de alta en inventario
    -- -----------------------------------------------------------
);

-- =========================================================
-- INYECCIÓN DE DATOS MAESTROS (Seeders del Sistema)
-- =========================================================

-- Insertar roles autorizados para la gobernanza de la biblioteca
INSERT INTO role (name) VALUES ('Admin'), ('Bibliotecario'), ('Lector');

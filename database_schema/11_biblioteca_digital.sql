-- Purgar y restablecer el entorno del sistema de biblioteca digital personal
DROP DATABASE IF EXISTS biblioteca_digital_personal;

CREATE DATABASE biblioteca_digital_personal CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE biblioteca_digital_personal;

-- =========================================================
-- CONTROLES DE ACCESO Y SEGURIDAD PERIMETRAL (RBAC)
-- =========================================================

-- Crear tabla de roles operativos para la biblioteca digital
CREATE TABLE role (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(64) UNIQUE NOT NULL
);

-- Crear tabla de usuarios (Lectores, Moderadores y Administradores)
CREATE TABLE user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(64) UNIQUE NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    password_hash VARCHAR(256) NOT NULL,
    role_id INT NOT NULL,
    FOREIGN KEY (role_id) REFERENCES role(id) ON DELETE RESTRICT
);

-- =========================================================
-- EXPEDIENTES DE LECTURA Y ACERVO DIGITAL (Estructura Extendida)
-- =========================================================

-- Crear tabla de libros personales con métricas de lectura y auditoría añadidas
CREATE TABLE libro_personal (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    genero VARCHAR(50) NOT NULL,
    anio_publicacion INT NOT NULL,
    url VARCHAR(255) NULL,       # Se permite NULL si el libro es un registro físico o no tiene enlace
    notas TEXT NULL,             # Campo libre para anotaciones opcionales del usuario
    etiquetas VARCHAR(255) NULL, # Clasificadores opcionales (Tags) separados por comas
    
    -- --- COLUMNAS EXTENDIDAS EXCLUSIVAS (Tu firma de diseño) ---
    progreso_porcentaje INT DEFAULT 0 NOT NULL,          # Control de lectura activa (0% a 100%)
    fecha_adicion DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL # Registro automático de entrada
    -- -----------------------------------------------------------
    
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES user(id) ON DELETE CASCADE
);

-- =========================================================
-- INYECCIÓN DE DATOS MAESTROS (Seeders del Sistema)
-- =========================================================

-- Insertar roles autorizados para la gobernanza del portal literario digital
INSERT INTO role (name) VALUES ('Admin'), ('Moderador'), ('Lector');

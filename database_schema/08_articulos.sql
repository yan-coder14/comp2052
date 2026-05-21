-- Purgar y restablecer el entorno del sistema de publicación editorial y artículos
DROP DATABASE IF EXISTS publicacion_articulos;

CREATE DATABASE publicacion_articulos CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE publicacion_articulos;

-- =========================================================
-- CONTROLES DE ACCESO Y SEGURIDAD PERIMETRAL (RBAC)
-- =========================================================

-- Crear tabla de roles operativos para la gestión editorial
CREATE TABLE role (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(64) UNIQUE NOT NULL
);

-- Crear tabla de usuarios (Autores, Editores y Administradores)
CREATE TABLE user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(64) UNIQUE NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    password_hash VARCHAR(256) NOT NULL,
    role_id INT NOT NULL,
    FOREIGN KEY (role_id) REFERENCES role(id) ON DELETE RESTRICT
);

-- =========================================================
-- GESTIÓN EDITORIAL Y CONTROL DE PUBLICACIONES (Estructura Extendida)
-- =========================================================

-- Crear tabla de artículos con métricas de auditoría y rendimiento añadidas
CREATE TABLE articulo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    contenido TEXT NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    fecha_publicacion DATE NOT NULL,
    estado ENUM('Borrador', 'Publicado', 'Revisión', 'Archivado') DEFAULT 'Borrador' NOT NULL,
    
    -- --- COLUMNAS EXTENDIDAS EXCLUSIVAS (Tu firma de diseño) ---
    vistas_conteo INT DEFAULT 0 NOT NULL,                # Métrica de rendimiento/lecturas del artículo
    ultima_modificacion DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP NOT NULL, # Auditoría interna
    -- -----------------------------------------------------------
    
    autor_id INT NOT NULL,
    FOREIGN KEY (autor_id) REFERENCES user(id) ON DELETE CASCADE
);

-- =========================================================
-- INYECCIÓN DE DATOS MAESTROS (Seeders del Sistema)
-- =========================================================

-- Insertar roles autorizados para la gobernanza de la plataforma de contenido
INSERT INTO role (name) VALUES ('Admin'), ('Autor'), ('Editor');
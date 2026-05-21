-- Purgar y restablecer el entorno del sistema de soporte y seguimiento de tickets
DROP DATABASE IF EXISTS seguimiento_tickets;

CREATE DATABASE seguimiento_tickets CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE seguimiento_tickets;

-- =========================================================
-- CONTROLES DE ACCESO Y SEGURIDAD PERIMETRAL (RBAC)
-- =========================================================

-- Crear tabla de roles operativos para la gestión de soporte
CREATE TABLE role (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(64) UNIQUE NOT NULL
);

-- Crear tabla de usuarios (Administradores, Usuarios / Clientes y Técnicos)
CREATE TABLE user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(64) UNIQUE NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    password_hash VARCHAR(256) NOT NULL,
    role_id INT NOT NULL,
    FOREIGN KEY (role_id) REFERENCES role(id) ON DELETE RESTRICT
);

-- =========================================================
-- GESTIÓN DE INCIDENCIAS Y SEGUIMIENTO TÉCNICO (Estructura Extendida)
-- =========================================================

-- Crear tabla de tickets con métricas de auditoría y categorización añadidas
CREATE TABLE ticket (
    id INT AUTO_INCREMENT PRIMARY KEY,
    asunto VARCHAR(150) NOT NULL,
    descripcion TEXT NOT NULL,
    prioridad ENUM('Baja', 'Media', 'Alta') DEFAULT 'Media' NOT NULL,
    estado ENUM('Abierto', 'En proceso', 'Cerrado', 'Escalado') DEFAULT 'Abierto' NOT NULL,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    
    -- --- COLUMNAS EXTENDIDAS EXCLUSIVAS (Tu firma de diseño) ---
    clasificacion VARCHAR(50) DEFAULT 'Soporte General' NOT NULL, # Categoría: Hardware, Software, Red, etc.
    ultima_modificacion DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP NOT NULL, # Historial de cambios
    -- -----------------------------------------------------------
    
    usuario_id INT NOT NULL,
    tecnico_id INT NULL, -- Se permite NULL inicialmente si el ticket no ha sido asignado a un técnico
    
    FOREIGN KEY (usuario_id) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (tecnico_id) REFERENCES user(id) ON DELETE SET NULL
);

-- =========================================================
-- INYECCIÓN DE DATOS MAESTROS (Seeders del Sistema)
-- =========================================================

-- Insertar roles autorizados para la gobernanza de la mesa de ayuda (Helpdesk)
INSERT INTO role (name) VALUES ('Admin'), ('Usuario'), ('Técnico');
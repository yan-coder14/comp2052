-- Purgar y restablecer el entorno del sistema de gestión de proyectos independientes
DROP DATABASE IF EXISTS gestor_proyectos_freelance;

CREATE DATABASE gestor_proyectos_freelance CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gestor_proyectos_freelance;

-- =========================================================
-- CONTROLES DE ACCESO Y SEGURIDAD PERIMETRAL (RBAC)
-- =========================================================

-- Crear tabla de roles operativos de la plataforma de proyectos
CREATE TABLE role (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(64) UNIQUE NOT NULL
);

-- Crear tabla de usuarios (Freelancers, Clientes y Administradores)
CREATE TABLE user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(64) UNIQUE NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    password_hash VARCHAR(256) NOT NULL,
    role_id INT NOT NULL,
    FOREIGN KEY (role_id) REFERENCES role(id) ON DELETE RESTRICT
);

-- =========================================================
-- PLANIFICACIÓN CURRICULAR Y CONTROL DE PROYECTOS (Estructura Extendida)
-- =========================================================

-- Crear tabla de proyectos con métricas operativas añadidas
CREATE TABLE proyecto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    descripcion TEXT NOT NULL,
    presupuesto DECIMAL(10, 2) DEFAULT 0.00 NOT NULL,
    estado ENUM('En progreso', 'Finalizado', 'En Pausa', 'Cancelado') DEFAULT 'En progreso' NOT NULL,
    fecha_entrega DATE NOT NULL,
    
    -- --- COLUMNAS EXTENDIDAS EXCLUSIVAS (Tu firma de diseño) ---
    horas_estimadas INT DEFAULT 0 NOT NULL,              # Control de tiempos de desarrollo
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL, # Auditoría de creación interna
    -- -----------------------------------------------------------
    
    cliente_id INT NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES user(id) ON DELETE CASCADE
);

-- =========================================================
-- INYECCIÓN DE DATOS MAESTROS (Seeders del Sistema)
-- =========================================================

-- Insertar roles autorizados para la gobernanza del ecosistema freelance
INSERT INTO role (name) VALUES ('Admin'), ('Freelancer'), ('Cliente');
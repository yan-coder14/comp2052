-- Purgar y restablecer el entorno del sistema de gestión de consultas médicas
DROP DATABASE IF EXISTS consultas_medicas;

CREATE DATABASE consultas_medicas CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE consultas_medicas;

-- =========================================================
-- CONTROLES DE ACCESO Y SEGURIDAD PERIMETRAL (RBAC)
-- =========================================================

-- Crear tabla de roles operativos para la gestión de salud
CREATE TABLE role (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(64) UNIQUE NOT NULL
);

-- Crear tabla de usuarios (Médicos, Pacientes y Administradores)
CREATE TABLE user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(64) UNIQUE NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    password_hash VARCHAR(256) NOT NULL,
    role_id INT NOT NULL,
    FOREIGN KEY (role_id) REFERENCES role(id) ON DELETE RESTRICT
);

-- =========================================================
-- GESTIÓN CLÍNICA Y CONTROL DE CITAS MÉDICAS (Estructura Extendida)
-- =========================================================

-- Crear tabla de citas médicas con métricas de auditoría y logística añadidas
CREATE TABLE cita (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fecha_hora DATETIME NOT NULL,
    motivo TEXT NOT NULL,
    estado ENUM('Agendada', 'Cancelada', 'Realizada', 'En Espera') DEFAULT 'Agendada' NOT NULL,
    observaciones TEXT NULL, -- Se permite NULL inicialmente hasta que el médico evalúe al paciente
    
    -- --- COLUMNAS EXTENDIDAS EXCLUSIVAS (Tu firma de diseño) ---
    consultorio_sala VARCHAR(50) DEFAULT 'Por Asignar' NOT NULL, # Control físico de locación clínica
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,  # Auditoría de creación interna
    -- -----------------------------------------------------------
    
    medico_id INT NOT NULL,
    paciente_id INT NOT NULL,
    
    FOREIGN KEY (medico_id) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (paciente_id) REFERENCES user(id) ON DELETE CASCADE
);

-- =========================================================
-- INYECCIÓN DE DATOS MAESTROS (Seeders del Sistema)
-- =========================================================

-- Insertar roles autorizados para la gobernanza del ecosistema de salud
INSERT INTO role (name) VALUES ('Admin'), ('Médico'), ('Paciente');

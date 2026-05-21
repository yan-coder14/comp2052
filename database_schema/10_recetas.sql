-- Purgar y restablecer el entorno del sistema gastronómico y recetas culinarias
DROP DATABASE IF EXISTS recetas_culinarias;

CREATE DATABASE recetas_culinarias CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE recetas_culinarias;

-- =========================================================
-- CONTROLES DE ACCESO Y SEGURIDAD PERIMETRAL (RBAC)
-- =========================================================

-- Crear tabla de roles operativos para el ecosistema culinario
CREATE TABLE role (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(64) UNIQUE NOT NULL
);

-- Crear tabla de usuarios (Chefs, Usuarios regulares y Administradores)
CREATE TABLE user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(64) UNIQUE NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    password_hash VARCHAR(256) NOT NULL,
    role_id INT NOT NULL,
    FOREIGN KEY (role_id) REFERENCES role(id) ON DELETE RESTRICT
);

-- =========================================================
-- GESTIÓN DE CONTENIDO GASTRÓNOMICO (Estructura Extendida)
-- =========================================================

-- Crear tabla de recetas con métricas logísticas y de auditoría añadidas
CREATE TABLE receta (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ingredientes TEXT NOT NULL,
    instrucciones TEXT NOT NULL,
    tiempo_preparacion INT NOT NULL, # Representado en minutos
    porciones INT DEFAULT 1 NOT NULL,
    imagen_url VARCHAR(255) NULL,   # Se permite NULL si el autor no anexa fotografía del plato
    categoria VARCHAR(50) NOT NULL,
    
    -- --- COLUMNAS EXTENDIDAS EXCLUSIVAS (Tu firma de diseño) ---
    dificultad ENUM('Fácil', 'Media', 'Difícil', 'Experto') DEFAULT 'Media' NOT NULL, # Nivel técnico requerido
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL                     # Auditoría de alta
    -- -----------------------------------------------------------
    
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES user(id) ON DELETE CASCADE
);

-- =========================================================
-- INYECCIÓN DE DATOS MAESTROS (Seeders del Sistema)
-- =========================================================

-- Insertar roles autorizados para la gobernanza de la plataforma culinaria
INSERT INTO role (name) VALUES ('Admin'), ('Chef'), ('Usuario');

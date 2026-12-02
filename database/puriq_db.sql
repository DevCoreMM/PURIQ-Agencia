-- Script DDL de la base de datos puriq_db (MySQL 8.0)
-- Ejecutar primero este script y luego puriq_datos_prueba.sql.
-- Estructura tomada de la base de datos del proyecto en MySQL Workbench.

CREATE DATABASE IF NOT EXISTS puriq_db
DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

USE puriq_db;

CREATE TABLE usuarios (
    id_usuario INT NOT NULL AUTO_INCREMENT,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    correo VARCHAR(150) NOT NULL,
    telefono VARCHAR(20) NULL,
    password_hash VARCHAR(255) NOT NULL,
    fecha_registro TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    estado TINYINT(1) NULL DEFAULT 1,
    rol VARCHAR(20) NOT NULL DEFAULT 'CLIENTE',
    PRIMARY KEY (id_usuario),
    UNIQUE KEY uq_usuarios_correo (correo)
) ENGINE=InnoDB;

CREATE TABLE reservas (
    id_reserva INT NOT NULL AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    nombre_paquete VARCHAR(150) NOT NULL,
    fecha_viaje DATE NOT NULL,
    adultos INT NOT NULL DEFAULT 1,
    ninos INT NOT NULL DEFAULT 0,
    hotel VARCHAR(50) DEFAULT 'Estandar',
    comidas TINYINT(1) DEFAULT 0,
    tour_adicional TINYINT(1) DEFAULT 0,
    precio_unitario DECIMAL(10,2) NOT NULL,
    precio_total DECIMAL(10,2) NOT NULL,
    estado VARCHAR(30) NOT NULL DEFAULT 'Pendiente',
    fecha_reserva TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    tipo_tour VARCHAR(40) NOT NULL DEFAULT 'Ninguna',
    PRIMARY KEY (id_reserva),
    KEY fk_reserva_usuario (id_usuario),
    CONSTRAINT fk_reserva_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios (id_usuario),
    CONSTRAINT chk_reserva_adultos CHECK (adultos >= 1),
    CONSTRAINT chk_reserva_ninos CHECK (ninos >= 0)
) ENGINE=InnoDB;

CREATE TABLE contactos (
    id_contacto INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(60) NOT NULL,
    apellido VARCHAR(60) NOT NULL,
    correo VARCHAR(120) NOT NULL,
    asunto VARCHAR(30) NOT NULL,
    mensaje VARCHAR(1500) NOT NULL,
    fecha_envio TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_contacto)
) ENGINE=InnoDB;

CREATE TABLE reclamos (
    id_reclamo INT NOT NULL AUTO_INCREMENT,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    tipo_documento VARCHAR(20) NOT NULL,
    numero_documento VARCHAR(20) NOT NULL,
    domicilio VARCHAR(200) NOT NULL,
    correo VARCHAR(120) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    tipo_solicitud VARCHAR(20) NOT NULL,
    tipo_bien_servicio VARCHAR(50) NOT NULL,
    descripcion_bien_servicio VARCHAR(250) NOT NULL,
    monto_reclamado DECIMAL(10,2) DEFAULT NULL,
    fecha_incidente DATE DEFAULT NULL,
    detalle VARCHAR(3000) NOT NULL,
    pedido VARCHAR(2000) NOT NULL,
    estado VARCHAR(20) NOT NULL DEFAULT 'Pendiente',
    fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_reclamo)
) ENGINE=InnoDB;

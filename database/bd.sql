CREATE DATABASE bdClientes CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci; 
USE bdClientes;

CREATE TABLE usuarios (
	id_usuarios INT AUTO_INCREMENT PRIMARY KEY,
    usuario VARCHAR(50) NOT NULL,
    password VARCHAR(100) NOT NULL
);

CREATE TABLE clientes (
	id_clientes INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR (100) NOT NULL,
    dni_ruc VARCHAR(50) NOT NULL UNIQUE,
    telefono VARCHAR(15) NOT NULL,
    correo VARCHAR(100) NOT NULL,
    direccion VARCHAR(100) NOT NULL,
    estado ENUM('Activo', 'Inactivo') DEFAULT 'Activo' NOT NULL
    );

INSERT INTO usuarios (usuario, password)
VALUES ('admin', '123456');
select * from usuarios;
select * from clientes;
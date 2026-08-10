CREATE DATABASE Garage_Elite_Campus;
USE Garage_Elite_Campus;

CREATE TABLE Clientes(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    telefono VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Vehiculos(
    id INT AUTO_INCREMENT PRIMARY KEY,
    tipo_vehiculo VARCHAR(50) NOT NULL,
    marca VARCHAR(40) NOT NULL,
    modelo VARCHAR(40) NOT NULL,
    placa VARCHAR(30) NOT NULL UNIQUE, 
    cilindrada INT NOT NULL,
    id_cliente INT NOT NULL,

    FOREIGN KEY (id_cliente) REFERENCES Clientes(id)
);

CREATE TABLE Mecanicos(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    telefono VARCHAR(15) NOT NULL,
    especialidad VARCHAR(50) NOT NULL
);

CREATE TABLE Servicios(
    id INT AUTO_INCREMENT PRIMARY KEY,
    tipo_servicio VARCHAR(100) NOT NULL,
    descripcion VARCHAR(210) NOT NULL, 
    costo DECIMAL(6,2); NOT NULL,
);


CREATE TABLE Estado(
    id INT AUTO_INCREMENT PRIMARY KEY,
    estado VARCHAR(50) NOT NULL
);

CREATE TABLE Citas(
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_vehiculo INT NOT NULL,
    id_mecanico INT NOT NULL,
    id_servicio INT NOT NULL,
    id_estado INT NOT NULL,
    fecha_programada DATETIME NOT NULL,
    precio_estimado DECIMAL(8,2),

    FOREIGN KEY (id_vehiculo) REFERENCES Vehiculos(id),
    FOREIGN KEY (id_mecanico) REFERENCES Mecanicos(id),
    FOREIGN KEY (id_servicio) REFERENCES Servicios(id),
    FOREIGN KEY (id_estado) REFERENCES Estado(id)
);




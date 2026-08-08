/*
------------------------------------------------------------------
							CONSULTAS
------------------------------------------------------------------
*/

ALTER TABLE Servicios ADD COLUMN descripcion VARCHAR(210);
ALTER TABLE Servicios ADD COLUMN costo DECIMAL(6,2);

/*
------------------------------------------------------------------
			CONSULTAS ALMACENADAS CRUD
------------------------------------------------------------------
*/
-- Insertar clientes
DELIMITER // 
CREATE PROCEDURE insertar_clientes (
	IN c_nombre VARCHAR(50),
    IN c_apellido VARCHAR(50),
    IN c_telefono VARCHAR(15))
BEGIN
	INSERT INTO Clientes (nombre, apellido, telefono) VALUES 
		(c_nombre, c_apellido, c_telefono);
END//
DELIMITER ; 

CALL insertar_clientes('Jose', 'Tot', '12345678');
CALL insertar_clientes('Carlos', 'Perez', '23456789');
CALL insertar_clientes('Ana', 'Lopez', '34567890');

-- Actualizar mecanicos
DELIMITER // 
CREATE PROCEDURE actualizar_mecanicos (
	IN m_id INT,
	IN m_nombre VARCHAR(50))
	BEGIN 
		UPDATE Mecanicos
			SET nombre = m_nombre 
			WHERE id = m_id;
	END // 
	DELIMITER ; 

CALL actualizar_mecanicos(3, 'Carlos');
CALL actualizar_mecanicos(5, 'Jose');
CALL actualizar_mecanicos(10, 'Julia');

-- SELECT citas
DELIMITER //
CREATE PROCEDURE leer_citas() 
BEGIN 
	SELECT * 
		FROM Citas; 
END// 
DELIMITER ; 

CALL leer_citas();

-- Eliminar clientes 
DELIMITER //
CREATE PROCEDURE eliminar_clientes(
	IN c_id INT) 
BEGIN 
	DELETE FROM Clientes
		WHERE id = c_id; 
END // 
DELIMITER ; 

CALL eliminar_clientes(11);


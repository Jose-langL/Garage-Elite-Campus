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
-- CREAR CITA 
DELIMITER //
CREATE PROCEDURE sp_crear_cita(
    IN c_vehiculo_id INT,
    IN c_servicio_id INT,
    IN c_mecanico_id INT,
    IN c_fecha_programada DATETIME,
    IN c_precio DECIMAL(6,2)
)
BEGIN
-- Validaciones 
    IF NOT EXISTS (
        SELECT 1
        FROM Vehiculos
        WHERE id = c_vehiculo_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El vehiculo no existe';
    END IF;
    
    IF NOT EXISTS (
        SELECT 1
        FROM Servicios
        WHERE id = c_servicio_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El servicio no existe';
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM Mecanicos
        WHERE id = c_mecanico_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El mecanico no existe';
    END IF;

    IF c_precio < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El precio no puede ser negativo';
    END IF;

-- Creacion de cita  	
    INSERT INTO Citas (id_vehiculo, id_mecanico, id_servicio, id_estado, fecha_programada, precio_estimado)
    VALUES (
        c_vehiculo_id, c_mecanico_id, c_servicio_id, 1, c_fecha_programada, c_precio);
END //
DELIMITER ;

CALL sp_crear_cita(1,2,4, 80.00)

-- CONSULTAR CITA 
DELIMITER //
CREATE PROCEDURE sp_cosultar_cita(
	IN c_estado_id INT
)
BEGIN
	SELECT 
		Citas.id AS cita,
		CONCAT (Clientes.nombre, '', Clientes.apellido) AS cliente, 
		Vehiculos.placa AS vehiculo, 
		Servicios.tipo_servicio AS servicio, 
		CONCAT(Mecanicos.nombre, '', Mecanicos.apellido) AS mecanico, 
		Citas.fecha_programada As fecha,
		Estado.estado AS estado,
		Citas.precio_estimado As precio 
	FROM Citas

	INNER JOIN Vehiculos ON
		Citas.id_vehiculo = Vehiculos.id

	INNER JOIN Clientes
        ON Vehiculos.id_cliente = Clientes.id
	
	INNER JOIN Servicios
        ON Citas.id_servicio = Servicios.id

	INNER JOIN Mecanicos
        ON Citas.id_mecanico = Mecanicos.id

    INNER JOIN Estado
        ON Citas.id_estado = Estado.id

	WHERE c_estado_id IS NULL
	OR Citas.id_estado = c_estado_id;

END// 
DELIMITER ; 

CALL sp_listar_citas_servicio(1);


-- ACTUALIZAR CITA 
DELIMITER //

CREATE PROCEDURE sp_actualizar_cita(
    IN p_cita_id INT,
    IN p_mecanico_id INT,
    IN p_fecha_programada DATETIME,
    IN p_estado_id INT,
    IN p_precio DECIMAL(6,2)
)
BEGIN

    IF NOT EXISTS (
        SELECT 1
        FROM Citas
        WHERE id = p_cita_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La cita no existe';
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM Mecanicos
        WHERE id = p_mecanico_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El mecanico no existe';
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM Estado
        WHERE id = p_estado_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El estado no existe';
    END IF;

    IF p_precio < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El precio no puede ser negativo';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM Citas
        WHERE id = p_cita_id
        AND id_estado = 4
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se puede actualizar una cita cancelada';
    END IF;

    UPDATE Citas
    SET
        id_mecanico = p_mecanico_id,
        fecha_programada = p_fecha_programada,
        id_estado = p_estado_id,
        precio_estimado = p_precio
    WHERE id = p_cita_id;

END //
DELIMITER ;

CALL sp_actualizar_cita(1, 3, '2026-08-15 10:00:00', 2, 120.00);
-- CALL con error
CALL sp_actualizar_cita(1, 3, '2026-08-15 10:00:00', 2, -50.00);

-- CANCELAR CITA
DELIMITER //

CREATE PROCEDURE sp_cancelar_cita(
    IN p_cita_id INT
)
BEGIN

    IF NOT EXISTS (
        SELECT 1
        FROM Citas
        WHERE id = p_cita_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La cita no existe';
    END IF;

    UPDATE Citas
    SET id_estado = 4
    WHERE id = p_cita_id;

END //

DELIMITER ;

CALL sp_cancelar_cita(1);


-- ELIMINAR CITA 
DELIMITER //

CREATE PROCEDURE sp_eliminar_cita(
    IN p_cita_id INT
)
BEGIN

    DELETE FROM Citas
    WHERE id = p_cita_id
    AND id_estado = 1;

END //

DELIMITER ;

CALL sp_eliminar_cita(10);
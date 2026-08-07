/*
-------------------------------------------------------------------------
                        Inserccion de datos
-------------------------------------------------------------------------
*/


INSERT INTO Clientes (nombre, apellido, telefono ) VALUES 
	('Juan', 'Pérez', '5551234567'),
	('María', 'González', '5552345678'),
	('Carlos', 'Hernández', '5553456789'),
	('Ana', 'López', '5554567890'),
	('Luis', 'Martínez', '5555678901'),
	('Sofía', 'Ramírez', '5556789012'),
	('José', 'Torres', '5557890123'),
	('Laura', 'Flores', '5558901234'),
	('Miguel', 'Castillo', '5559012345'),
	('Daniela', 'Morales', '5550123456');

INSERT INTO Vehiculos (tipo_vehiculo, marca, modelo, placa, cilindrada, id_cliente) VALUES 
	('Carro', 'Toyota', 'Corolla', 'ABC-123', 1800, 1),
	('Moto', 'Honda', 'CB190R', 'MTO-101', 184, 2),
	('Carro Deportivo', 'Chevrolet', 'Camaro SS', 'DEP-202', 6200, 3),
	('Moto Deportiva', 'Yamaha', 'YZF-R6', 'MOT-303', 599, 4),
	('Auto de Lujo', 'Mercedes-Benz', 'Clase S S500', 'LUJ-404', 3000, 5),
	('Hiperdeportivo', 'Bugatti', 'Chiron', 'HYP-505', 8000, 6),
	('Carro', 'Hyundai', 'Elantra', 'CAR-606', 2000, 7),
	('Moto', 'Bajaj', 'Pulsar NS200', 'MTO-707', 199, 8),
	('Carro Deportivo', 'Ford', 'Mustang GT', 'DEP-808', 5000, 9),
	('Moto Deportiva', 'Kawasaki', 'Ninja ZX-6R', 'MOT-909', 636, 10),
	('Auto de Lujo', 'BMW', '750i', 'LUJ-111', 3000, 1),
	('Hiperdeportivo', 'Ferrari', 'SF90 Stradale', 'HYP-222', 3990, 2),
	('Carro', 'Kia', 'Sportage', 'CAR-333', 2500, 3),
	('Moto', 'Suzuki', 'Gixxer 250', 'MTO-444', 249, 4),
	('Carro Deportivo', 'Porsche', '911 Carrera', 'DEP-555', 3000, 5);

INSERT INTO Mecanicos (nombre,apellido, telefono, especialidad) VALUES 
    ('Pedro', 'González', '5551112222', 'Mantenimiento'),
    ('Lucía', 'Martínez', '5553334444', 'Reparación de frenos'),
    ('Jorge', 'Ramírez', '5555556666', 'Alineación y balanceo'),
    ('Carla', 'López', '5557778888', 'Cambio de batería'),
    ('Andrés', 'Hernández', '5559990000', 'Revisión general del motor'),
    ('Sofía', 'Torres', '5551231234', 'Reparación de transmisión'),
    ('Diego', 'Morales', '5554564567', 'Cambio de llantas'),
    ('Valeria', 'Castillo', '5557897890', 'Reparación de suspensión'),
    ('Fernando', 'Pérez', '5553213210', 'Lavado y encerado completo'),
    ('Isabel', 'Flores', '5556546543', 'Reparación de sistema eléctrico');
    
INSERT INTO Servicios (tipo_servicio, descripcion, costo) VALUES 
    ('Cambio de aceite', 'Cambio de aceite del motor y filtro', 50.00),
    ('Revisión general', 'Diagnóstico completo del vehículo', 100.00),
    ('Reparación de frenos', 'Cambio de pastillas, discos o ajuste del sistema', 150.00),
    ('Alineación y balanceo', 'Ajuste de dirección y balance de ruedas', 80.00),
    ('Cambio de batería', 'Instalación y prueba de batería nueva', 120.00),
    ('Reparación de motor', 'Diagnóstico y reparación de componentes internos', 800.00),
    ('Reparación de transmisión', 'Reparación o mantenimiento de caja de cambios', 500.00),
    ('Cambio de llantas', 'Instalación y balanceo de neumáticos', 300.00),
    ('Reparación de suspensión', 'Cambio de amortiguadores y componentes', 250.00),
    ('Sistema eléctrico', 'Reparación de luces, cableado y sensores', 400.00),
    ('Lavado y encerado', 'Limpieza exterior e interior del vehículo', 100.00),
    ('Diagnóstico computarizado', 'Escaneo electrónico del vehículo', 75.00),
    ('Mantenimiento preventivo', 'Revisión antes de fallos mecánicos', 200.00),
    ('Pintura y carrocería', 'Reparación de golpes y pintura', 600.00),
    ('Modificación deportiva', 'Mejoras de rendimiento y estética', 1000.00);

INSERT INTO Estado (estado) VALUES
    ('Pendiente'),
    ('En proceso'),
    ('Finalizada'),
    ('Cancelada');
    
INSERT INTO Citas (id_vehiculo, id_mecanico, id_servicio, id_estado, fecha_programada, precio_estimado) VALUES
    (1, 1, 1, 3, '2026-08-01 09:00:00', 50.00),
    (2, 2, 3, 2, '2026-08-02 10:30:00', 150.00),
    (3, 3, 15, 1, '2026-08-10 08:00:00', 1000.00),
    (4, 4, 5, 3, '2026-08-03 14:00:00', 120.00),
    (5, 5, 13, 2, '2026-08-04 11:00:00', 200.00),
    (6, 6, 6, 1, '2026-08-12 15:30:00', 800.00),
    (7, 7, 4, 3, '2026-08-05 13:00:00', 80.00),
    (8, 8, 9, 4, '2026-08-06 16:00:00', 250.00),
    (9, 9, 14, 2, '2026-08-07 09:30:00', 600.00),
    (10, 10, 10, 1, '2026-08-15 10:00:00', 400.00),
    (11, 1, 2, 3, '2026-08-02 12:00:00', 100.00),
    (12, 2, 7, 2, '2026-08-08 08:30:00', 500.00),
    (13, 3, 12, 1, '2026-08-16 11:30:00', 75.00),
    (14, 4, 8, 3, '2026-08-09 15:00:00', 300.00),
    (15, 5, 11, 1, '2026-08-18 09:00:00', 100.00);
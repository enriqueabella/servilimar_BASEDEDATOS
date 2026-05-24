INSERT INTO Ciudades (nombre_ciudad, codigo_postal) VALUES 
('cali', '1234565'),('medellim', '12345565'),('cucuta', '12345565'),('buga', '123334565'),('jamundi', '125565'),('yumbo', '4565'),
('leticia', '1234565');

INSERT INTO Usuarios (nombre, apellido, tipo_usuario, condicion_especial, ciudad_id) VALUES 
('Ana', 'Perez', 'Cliente', 'Ninguna', 1), ('Luis', 'Gomez', 'Empleado', 'Ninguna', 1),
('Maria', 'Lopez', 'Cliente', 'Embarazo', 2), ('Carlos', 'Ruiz', 'Proveedor', 'Ninguna', 3),
('Sofia', 'Mendez', 'Cliente', 'Silla de ruedas', 4), ('Jorge', 'Castro', 'Empleado', 'Ninguna', 1),
('Elena', 'Diaz', 'Cliente', 'Adulto mayor', 5), ('Pedro', 'Ortiz', 'Proveedor', 'Ninguna', 6),
('Laura', 'Rios', 'Cliente', 'Ninguna', 7), ('Diego', 'Vargas', 'Empleado', 'Ninguna', 1);

-- Insertar 10 Empleados (Asignando los usuarios que son tipo 'Empleado' o creando perfiles internos)
INSERT INTO Empleados (usuario_id, cargo, departamento) VALUES 
(2, 'Asesor', 'Atencion al Cliente'), (6, 'Despachador', 'Logistica'), (10, 'Consultor', 'Consultoria'),
(1, 'Recepcionista', 'Recepcion'), (3, 'Auditor', 'Calidad'), (4, 'Coordinador', 'Operaciones'),
(5, 'Soporte', 'Sistemas'), (7, 'Gerente', 'Administracion'), (8, 'Almacenista', 'Inventario'), (9, 'Cajero', 'Finanzas');

-- Insertar 10 Servicios
INSERT INTO Servicios (nombre, descripcion, estado) VALUES 
('Despacho', 'Despacho de mercancia', 'Activo'), ('Entrega', 'Entrega a domicilio', 'Activo'),
('Recepcion', 'Recepcion de articulos', 'Activo'), ('Atencion al cliente', 'Resolucion de quejas y reclamos', 'Activo'),
('Consultoria', 'Asesoria especializada', 'Activo'), ('Devoluciones', 'Proceso de devolucion de items', 'Activo'),
('Pagos', 'Recaudo de dinero', 'Activo'), ('Registro', 'Inscripcion de nuevos proveedores', 'Activo'),
('Garantias', 'Tramite de garantias', 'Activo'), ('Soporte Tecnico', 'Ayuda con plataformas', 'Mantenimiento');

-- Insertar 10 Medios de Contacto
INSERT INTO Medios_Contacto (nombre_medio) VALUES 
('Correo Electronico'), ('Telefono Fijo'), ('SMS'), ('WhatsApp'), ('App Movil'),
('Llamada Celular'), ('Telegram'), ('Redes Sociales'), ('Portal Web'), ('Correo Fisico');

-- Insertar 10 Notificaciones
INSERT INTO Notificaciones (usuario_id, medio_id, mensaje, estado) VALUES 
(1, 1, 'Su turno ha sido generado.', 'Enviado'), (3, 4, 'Recuerde su cita de atencion.', 'Enviado'),
(5, 3, 'Turno cancelado por el usuario.', 'Procesando'), (7, 6, 'Su articulo esta listo para entrega.', 'Enviado'),
(9, 1, 'Por favor evalue nuestro servicio.', 'Pendiente'), (2, 5, 'Tiene un nuevo turno asignado.', 'Enviado'),
(4, 1, 'Confirmacion de registro de proveedor.', 'Enviado'), (6, 4, 'Alerta de retraso en despacho.', 'Error'),
(8, 3, 'Su pago ha sido procesado.', 'Enviado'), (10, 1, 'Reunion de consultoria programada.', 'Enviado');

-- Insertar 10 Turnos
INSERT INTO Turnos (usuario_id, servicio_id, empleado_id, fecha, hora_inicio, hora_fin, estado) VALUES 
(1, 4, 1, '2026-05-24', '08:00:00', '08:30:00', 'Completado'),
(3, 3, 2, '2026-05-24', '08:30:00', '09:00:00', 'Pendiente'),
(5, 5, 3, '2026-05-24', '09:00:00', '10:00:00', 'Programado'),
(7, 2, 2, '2026-05-24', '10:00:00', '10:15:00', 'Programado'),
(9, 1, 6, '2026-05-25', '14:00:00', '14:45:00', 'Cancelado'),
(1, 9, 1, '2026-05-25', '15:00:00', '15:30:00', 'Programado'),
(3, 7, 10, '2026-05-26', '08:00:00', '08:20:00', 'Pendiente'),
(5, 4, 1, '2026-05-26', '09:00:00', '09:30:00', 'Programado'),
(7, 3, 4, '2026-05-27', '11:00:00', '11:45:00', 'Programado'),
(9, 5, 3, '2026-05-27', '16:00:00', '17:00:00', 'Pendiente');

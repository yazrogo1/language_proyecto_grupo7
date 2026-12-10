INSERT INTO tipoHabitacion (tipo_habitacion_id, tipo_habitacion, tarifa, capacidad) VALUES (1, 'Estandar', 65.00, 2);
INSERT INTO tipoHabitacion (tipo_habitacion_id, tipo_habitacion, tarifa, capacidad) VALUES (2, 'Deluxe', 110.00, 4);
INSERT INTO tipoHabitacion (tipo_habitacion_id, tipo_habitacion, tarifa, capacidad) VALUES (3, 'Suit', 185.00, 6);

INSERT INTO serviciosExtras (servicio_id, nombre_servicio, precio_servicio, descripcion_servicio) VALUES (1, 'Desayuno Buffet', 15.00, 'Desayuno continental y tipico');
INSERT INTO serviciosExtras (servicio_id, nombre_servicio, precio_servicio, descripcion_servicio) VALUES (2, 'Spa Masaje', 60.00, 'Masaje relajante de 60 minutos');
INSERT INTO serviciosExtras (servicio_id, nombre_servicio, precio_servicio, descripcion_servicio) VALUES (3, 'Transporte Aeropuerto', 35.00, 'Traslado privado desde o hacia el aeropuerto');
INSERT INTO serviciosExtras (servicio_id, nombre_servicio, precio_servicio, descripcion_servicio) VALUES (4, 'Lavanderia Express', 20.00, 'Lavado y planchado en menos de 4 horas');
INSERT INTO serviciosExtras (servicio_id, nombre_servicio, precio_servicio, descripcion_servicio) VALUES (5, 'Cena Romantica', 85.00, 'Cena de 3 tiempos a la luz de las velas');
INSERT INTO serviciosExtras (servicio_id, nombre_servicio, precio_servicio, descripcion_servicio) VALUES (6, 'Tour Volcan', 75.00, 'Excursion guiada de medio dia al volcan');
INSERT INTO serviciosExtras (servicio_id, nombre_servicio, precio_servicio, descripcion_servicio) VALUES (7, 'Alquiler Bicicleta', 12.00, 'Renta de bicicleta de montana por dia');
INSERT INTO serviciosExtras (servicio_id, nombre_servicio, precio_servicio, descripcion_servicio) VALUES (8, 'Minibar Premium', 45.00, 'Surtido de bebidas y snacks importados');
INSERT INTO serviciosExtras (servicio_id, nombre_servicio, precio_servicio, descripcion_servicio) VALUES (9, 'Late Check-Out', 30.00, 'Salida tardia hasta las 4:00 PM');
INSERT INTO serviciosExtras (servicio_id, nombre_servicio, precio_servicio, descripcion_servicio) VALUES (10, 'Early Check-In', 30.00, 'Ingreso temprano desde las 10:00 AM');

INSERT INTO personal (personal_id, salario, rol, activo) VALUES (1, 2500.00, 'Gerencia', 'si');
INSERT INTO personal (personal_id, salario, rol, activo) VALUES (2, 1800.00, 'Administracion', 'si');
INSERT INTO personal (personal_id, salario, rol, activo) VALUES (3, 1750.00, 'Administracion', 'si');
INSERT INTO personal (personal_id, salario, rol, activo) VALUES (4, 1100.00, 'Recepcion', 'si');
INSERT INTO personal (personal_id, salario, rol, activo) VALUES (5, 1050.00, 'Recepcion', 'si');
INSERT INTO personal (personal_id, salario, rol, activo) VALUES (6, 1000.00, 'Recepcion', 'no');
INSERT INTO personal (personal_id, salario, rol, activo) VALUES (7, 850.00, 'Limpieza', 'si');
INSERT INTO personal (personal_id, salario, rol, activo) VALUES (8, 850.00, 'Limpieza', 'si');
INSERT INTO personal (personal_id, salario, rol, activo) VALUES (9, 875.00, 'Limpieza', 'si');
INSERT INTO personal (personal_id, salario, rol, activo) VALUES (10, 875.00, 'Limpieza', 'no');

INSERT INTO pagos (pago_id, fecha_pago, metodo_pago, monto_total) VALUES (1, DATE '2026-11-01', 'Tarjeta', 195.00);
INSERT INTO pagos (pago_id, fecha_pago, metodo_pago, monto_total) VALUES (2, DATE '2026-11-02', 'Sinpe', 330.00);
INSERT INTO pagos (pago_id, fecha_pago, metodo_pago, monto_total) VALUES (3, DATE '2026-11-03', 'Efectivo', 130.00);
INSERT INTO pagos (pago_id, fecha_pago, metodo_pago, monto_total) VALUES (4, DATE '2026-11-04', 'Tarjeta', 555.00);
INSERT INTO pagos (pago_id, fecha_pago, metodo_pago, monto_total) VALUES (5, DATE '2026-11-05', 'Sinpe', 220.00);
INSERT INTO pagos (pago_id, fecha_pago, metodo_pago, monto_total) VALUES (6, DATE '2026-11-06', 'Tarjeta', 370.00);
INSERT INTO pagos (pago_id, fecha_pago, metodo_pago, monto_total) VALUES (7, DATE '2026-11-07', 'Efectivo', 195.00);
INSERT INTO pagos (pago_id, fecha_pago, metodo_pago, monto_total) VALUES (8, DATE '2026-11-08', 'Tarjeta', 440.00);
INSERT INTO pagos (pago_id, fecha_pago, metodo_pago, monto_total) VALUES (9, DATE '2026-11-09', 'Sinpe', 260.00);
INSERT INTO pagos (pago_id, fecha_pago, metodo_pago, monto_total) VALUES (10, DATE '2026-11-10', 'Tarjeta', 740.00);

INSERT INTO limpieza (limpieza_id, personal_id, fecha_programada, limpieza_finalizada, estado_limpieza, comentarios) VALUES (1, 7, DATE '2026-11-01', DATE '2026-11-01', 'Limpio', 'Limpieza profunda completada');
INSERT INTO limpieza (limpieza_id, personal_id, fecha_programada, limpieza_finalizada, estado_limpieza, comentarios) VALUES (2, 8, DATE '2026-11-01', DATE '2026-11-01', 'Limpio', 'Cambio de sabanas y toallas');
INSERT INTO limpieza (limpieza_id, personal_id, fecha_programada, limpieza_finalizada, estado_limpieza, comentarios) VALUES (3, 9, DATE '2026-11-02', DATE '2026-11-02', 'Limpio', 'Sin novedades');
INSERT INTO limpieza (limpieza_id, personal_id, fecha_programada, limpieza_finalizada, estado_limpieza, comentarios) VALUES (4, 7, DATE '2026-11-02', DATE '2026-11-02', 'Sucio', 'Pendiente por salida tarde');
INSERT INTO limpieza (limpieza_id, personal_id, fecha_programada, limpieza_finalizada, estado_limpieza, comentarios) VALUES (5, 8, DATE '2026-11-03', DATE '2026-11-03', 'Limpiando', 'En proceso de desinfeccion');
INSERT INTO limpieza (limpieza_id, personal_id, fecha_programada, limpieza_finalizada, estado_limpieza, comentarios) VALUES (6, 9, DATE '2026-11-03', DATE '2026-11-03', 'Limpio', 'Reposicion de minibar');
INSERT INTO limpieza (limpieza_id, personal_id, fecha_programada, limpieza_finalizada, estado_limpieza, comentarios) VALUES (7, 7, DATE '2026-11-04', DATE '2026-11-04', 'Limpio', 'Limpieza estandar');
INSERT INTO limpieza (limpieza_id, personal_id, fecha_programada, limpieza_finalizada, estado_limpieza, comentarios) VALUES (8, 8, DATE '2026-11-04', DATE '2026-11-04', 'Limpio', 'Balcon lavado');
INSERT INTO limpieza (limpieza_id, personal_id, fecha_programada, limpieza_finalizada, estado_limpieza, comentarios) VALUES (9, 9, DATE '2026-11-05', DATE '2026-11-05', 'Sucio', 'Huesped solicito no molestar');
INSERT INTO limpieza (limpieza_id, personal_id, fecha_programada, limpieza_finalizada, estado_limpieza, comentarios) VALUES (10, 7, DATE '2026-11-05', DATE '2026-11-05', 'Limpio', 'Todo en orden');
INSERT INTO limpieza (limpieza_id, personal_id, fecha_programada, limpieza_finalizada, estado_limpieza, comentarios) VALUES (11, 7, DATE '2026-11-05', DATE '2026-11-05', 'Limpio', 'Todo en orden');

INSERT INTO habitaciones (habitacion_id, limpieza_id, tipo_habitacion_id, numero_habitacion, estado_habitacion) VALUES (1, 1, 1, 101, 'Disponible');
INSERT INTO habitaciones (habitacion_id, limpieza_id, tipo_habitacion_id, numero_habitacion, estado_habitacion) VALUES (2, 2, 1, 115, 'Ocupada');
INSERT INTO habitaciones (habitacion_id, limpieza_id, tipo_habitacion_id, numero_habitacion, estado_habitacion) VALUES (3, 3, 1, 130, 'Disponible');
INSERT INTO habitaciones (habitacion_id, limpieza_id, tipo_habitacion_id, numero_habitacion, estado_habitacion) VALUES (4, 4, 1, 150, 'Mantenimiento');
INSERT INTO habitaciones (habitacion_id, limpieza_id, tipo_habitacion_id, numero_habitacion, estado_habitacion) VALUES (5, 5, 2, 201, 'Ocupada');
INSERT INTO habitaciones (habitacion_id, limpieza_id, tipo_habitacion_id, numero_habitacion, estado_habitacion) VALUES (6, 6, 2, 225, 'Disponible');
INSERT INTO habitaciones (habitacion_id, limpieza_id, tipo_habitacion_id, numero_habitacion, estado_habitacion) VALUES (7, 7, 2, 250, 'Disponible');
INSERT INTO habitaciones (habitacion_id, limpieza_id, tipo_habitacion_id, numero_habitacion, estado_habitacion) VALUES (8, 8, 3, 301, 'Ocupada');
INSERT INTO habitaciones (habitacion_id, limpieza_id, tipo_habitacion_id, numero_habitacion, estado_habitacion) VALUES (9, 9, 3, 325, 'Disponible');
INSERT INTO habitaciones (habitacion_id, limpieza_id, tipo_habitacion_id, numero_habitacion, estado_habitacion) VALUES (10, 10, 3, 350, 'Disponible');
INSERT INTO habitaciones (habitacion_id, limpieza_id, tipo_habitacion_id, numero_habitacion, estado_habitacion) VALUES (11, 11, 3, 340, 'Disponible');
INSERT INTO habitaciones (habitacion_id, limpieza_id, tipo_habitacion_id, numero_habitacion, estado_habitacion) VALUES (12, 11, 3, 345, 'Disponible');

INSERT INTO detallePago (detalle_pago_id, pago_id, concepto_pago, importe) VALUES (1, 1, 'Hospedaje 3 noches habitacion Estandar', 195.00);
INSERT INTO detallePago (detalle_pago_id, pago_id, concepto_pago, importe) VALUES (2, 2, 'Hospedaje 3 noches habitacion Deluxe', 330.00);
INSERT INTO detallePago (detalle_pago_id, pago_id, concepto_pago, importe) VALUES (3, 3, 'Hospedaje 2 noches habitacion Estandar', 130.00);
INSERT INTO detallePago (detalle_pago_id, pago_id, concepto_pago, importe) VALUES (4, 4, 'Hospedaje 3 noches habitacion Suit', 555.00);
INSERT INTO detallePago (detalle_pago_id, pago_id, concepto_pago, importe) VALUES (5, 5, 'Hospedaje 2 noches habitacion Deluxe', 220.00);
INSERT INTO detallePago (detalle_pago_id, pago_id, concepto_pago, importe) VALUES (6, 6, 'Hospedaje 2 noches habitacion Suit', 370.00);
INSERT INTO detallePago (detalle_pago_id, pago_id, concepto_pago, importe) VALUES (7, 7, 'Hospedaje 3 noches habitacion Estandar', 195.00);
INSERT INTO detallePago (detalle_pago_id, pago_id, concepto_pago, importe) VALUES (8, 8, 'Hospedaje 4 noches habitacion Deluxe', 440.00);
INSERT INTO detallePago (detalle_pago_id, pago_id, concepto_pago, importe) VALUES (9, 9, 'Hospedaje 4 noches habitacion Estandar', 260.00);
INSERT INTO detallePago (detalle_pago_id, pago_id, concepto_pago, importe) VALUES (10, 10, 'Hospedaje 4 noches habitacion Suit', 740.00);

INSERT INTO reservacion (reserva_id, pago_id, habitacion_id, cantidad_personas, fecha_reservado, tarifa_noche, check_in, check_out, estado_reserva) VALUES (1, 1, 1, 2, DATE '2026-10-20', 65.00, DATE '2026-11-01', DATE '2026-11-04', 'Aprobada');
INSERT INTO reservacion (reserva_id, pago_id, habitacion_id, cantidad_personas, fecha_reservado, tarifa_noche, check_in, check_out, estado_reserva) VALUES (2, 2, 5, 3, DATE '2026-10-21', 110.00, DATE '2026-11-02', DATE '2026-11-05', 'Aprobada');
INSERT INTO reservacion (reserva_id, pago_id, habitacion_id, cantidad_personas, fecha_reservado, tarifa_noche, check_in, check_out, estado_reserva) VALUES (3, 3, 2, 1, DATE '2026-10-22', 65.00, DATE '2026-11-03', DATE '2026-11-05', 'Aprobada');
INSERT INTO reservacion (reserva_id, pago_id, habitacion_id, cantidad_personas, fecha_reservado, tarifa_noche, check_in, check_out, estado_reserva) VALUES (4, 4, 8, 4, DATE '2026-10-23', 185.00, DATE '2026-11-04', DATE '2026-11-07', 'Aprobada');
INSERT INTO reservacion (reserva_id, pago_id, habitacion_id, cantidad_personas, fecha_reservado, tarifa_noche, check_in, check_out, estado_reserva) VALUES (5, 5, 6, 2, DATE '2026-10-24', 110.00, DATE '2026-11-05', DATE '2026-11-07', 'En aprobacion');
INSERT INTO reservacion (reserva_id, pago_id, habitacion_id, cantidad_personas, fecha_reservado, tarifa_noche, check_in, check_out, estado_reserva) VALUES (6, 6, 9, 5, DATE '2026-10-25', 185.00, DATE '2026-11-06', DATE '2026-11-08', 'Aprobada');
INSERT INTO reservacion (reserva_id, pago_id, habitacion_id, cantidad_personas, fecha_reservado, tarifa_noche, check_in, check_out, estado_reserva) VALUES (7, 7, 3, 2, DATE '2026-10-26', 65.00, DATE '2026-11-07', DATE '2026-11-10', 'Aprobada');
INSERT INTO reservacion (reserva_id, pago_id, habitacion_id, cantidad_personas, fecha_reservado, tarifa_noche, check_in, check_out, estado_reserva) VALUES (8, 8, 7, 4, DATE '2026-10-27', 110.00, DATE '2026-11-08', DATE '2026-11-12', 'Aprobada');
INSERT INTO reservacion (reserva_id, pago_id, habitacion_id, cantidad_personas, fecha_reservado, tarifa_noche, check_in, check_out, estado_reserva) VALUES (9, 9, 4, 2, DATE '2026-10-28', 65.00, DATE '2026-11-09', DATE '2026-11-13', 'Negada');
INSERT INTO reservacion (reserva_id, pago_id, habitacion_id, cantidad_personas, fecha_reservado, tarifa_noche, check_in, check_out, estado_reserva) VALUES (10, 10, 10, 6, DATE '2026-10-29', 185.00, DATE '2026-11-10', DATE '2026-11-14', 'Aprobada');

INSERT INTO detalleServicio (detalle_servicio_id, reserva_id, servicio_id, cantidad, fecha_solicitud, monto_total_servicio) VALUES (1, 1, 1, 2, DATE '2026-11-02', 30.00);
INSERT INTO detalleServicio (detalle_servicio_id, reserva_id, servicio_id, cantidad, fecha_solicitud, monto_total_servicio) VALUES (2, 2, 2, 1, DATE '2026-11-03', 60.00);
INSERT INTO detalleServicio (detalle_servicio_id, reserva_id, servicio_id, cantidad, fecha_solicitud, monto_total_servicio) VALUES (3, 3, 3, 1, DATE '2026-11-03', 35.00);
INSERT INTO detalleServicio (detalle_servicio_id, reserva_id, servicio_id, cantidad, fecha_solicitud, monto_total_servicio) VALUES (4, 4, 4, 2, DATE '2026-11-05', 40.00);
INSERT INTO detalleServicio (detalle_servicio_id, reserva_id, servicio_id, cantidad, fecha_solicitud, monto_total_servicio) VALUES (5, 5, 5, 1, DATE '2026-11-06', 85.00);
INSERT INTO detalleServicio (detalle_servicio_id, reserva_id, servicio_id, cantidad, fecha_solicitud, monto_total_servicio) VALUES (6, 6, 6, 2, DATE '2026-11-07', 150.00);
INSERT INTO detalleServicio (detalle_servicio_id, reserva_id, servicio_id, cantidad, fecha_solicitud, monto_total_servicio) VALUES (7, 7, 7, 2, DATE '2026-11-08', 24.00);
INSERT INTO detalleServicio (detalle_servicio_id, reserva_id, servicio_id, cantidad, fecha_solicitud, monto_total_servicio) VALUES (8, 8, 8, 1, DATE '2026-11-09', 45.00);
INSERT INTO detalleServicio (detalle_servicio_id, reserva_id, servicio_id, cantidad, fecha_solicitud, monto_total_servicio) VALUES (9, 9, 9, 1, DATE '2026-11-10', 30.00);
INSERT INTO detalleServicio (detalle_servicio_id, reserva_id, servicio_id, cantidad, fecha_solicitud, monto_total_servicio) VALUES (10, 10, 10, 1, DATE '2026-11-10', 30.00);

INSERT INTO huespedes (huespedes_id, reserva_id, pais_origen, preferencias) VALUES (1, 1, 'Costa Rica', 'Habitacion silenciosa lejos del ascensor');
INSERT INTO huespedes (huespedes_id, reserva_id, pais_origen, preferencias) VALUES (2, 2, 'Estados Unidos', 'Almohadas extra y vista al jardin');
INSERT INTO huespedes (huespedes_id, reserva_id, pais_origen, preferencias) VALUES (3, 3, 'Canada', 'Sin preferencias especiales');
INSERT INTO huespedes (huespedes_id, reserva_id, pais_origen, preferencias) VALUES (4, 4, 'Mexico', 'Cama king size');
INSERT INTO huespedes (huespedes_id, reserva_id, pais_origen, preferencias) VALUES (5, 5, 'Espana', 'Dieta vegetariana');
INSERT INTO huespedes (huespedes_id, reserva_id, pais_origen, preferencias) VALUES (6, 6, 'Colombia', 'Piso alto');
INSERT INTO huespedes (huespedes_id, reserva_id, pais_origen, preferencias) VALUES (7, 7, 'Argentina', 'Aire acondicionado a 20 grados');
INSERT INTO huespedes (huespedes_id, reserva_id, pais_origen, preferencias) VALUES (8, 8, 'Alemania', 'Desayuno temprano a las 6:30 AM');
INSERT INTO huespedes (huespedes_id, reserva_id, pais_origen, preferencias) VALUES (9, 9, 'Francia', 'Habitacion con balcon');
INSERT INTO huespedes (huespedes_id, reserva_id, pais_origen, preferencias) VALUES (10, 10, 'Costa Rica', 'Parqueo cerca de recepcion');

INSERT INTO usuario (usuario_id, personal_id, huespedes_id, nombre_usuario, apellido_usuario, correo, contrasena, telefono) VALUES (1, 1, NULL, 'Carlos', 'Mendoza', 'cmendoza@hotel.com', 'Pass1234', '8811-0001');
INSERT INTO usuario (usuario_id, personal_id, huespedes_id, nombre_usuario, apellido_usuario, correo, contrasena, telefono) VALUES (2, 2, NULL, 'Laura', 'Gomez', 'lgomez@hotel.com', 'Pass1235', '8811-0002');
INSERT INTO usuario (usuario_id, personal_id, huespedes_id, nombre_usuario, apellido_usuario, correo, contrasena, telefono) VALUES (3, 4, NULL, 'Sofia', 'Castro', 'scastro@hotel.com', 'Pass1236', '8811-0003');
INSERT INTO usuario (usuario_id, personal_id, huespedes_id, nombre_usuario, apellido_usuario, correo, contrasena, telefono) VALUES (4, 7, NULL, 'Marta', 'Jimenez', 'mjimenez@hotel.com', 'Pass1237', '8811-0004');
INSERT INTO usuario (usuario_id, personal_id, huespedes_id, nombre_usuario, apellido_usuario, correo, contrasena, telefono) VALUES (5, NULL, 1, 'Juan', 'Perez', 'jperez@gmail.com', 'Clave2026a', '8822-1001');
INSERT INTO usuario (usuario_id, personal_id, huespedes_id, nombre_usuario, apellido_usuario, correo, contrasena, telefono) VALUES (6, NULL, 2, 'Michael', 'Smith', 'msmith@yahoo.com', 'Clave2026b', '555-0102');
INSERT INTO usuario (usuario_id, personal_id, huespedes_id, nombre_usuario, apellido_usuario, correo, contrasena, telefono) VALUES (7, NULL, 3, 'Sarah', 'Connor', 'sconnor@mail.com', 'Clave2026c', '555-0103');
INSERT INTO usuario (usuario_id, personal_id, huespedes_id, nombre_usuario, apellido_usuario, correo, contrasena, telefono) VALUES (8, NULL, 4, 'Alejandro', 'Ruiz', 'aruiz@hotmail.com', 'Clave2026d', '555-0104');
INSERT INTO usuario (usuario_id, personal_id, huespedes_id, nombre_usuario, apellido_usuario, correo, contrasena, telefono) VALUES (9, NULL, 5, 'Lucia', 'Fernandez', 'lfernandez@es.com', 'Clave2026e', '611-2233');
INSERT INTO usuario (usuario_id, personal_id, huespedes_id, nombre_usuario, apellido_usuario, correo, contrasena, telefono) VALUES (10, NULL, 6, 'Camilo', 'Torres', 'ctorres@co.com', 'Clave2026f', '310-4455');



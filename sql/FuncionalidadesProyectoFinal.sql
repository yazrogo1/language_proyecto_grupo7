-- Creación de paquetes

SET SERVEROUTPUT ON;

CREATE OR REPLACE PACKAGE gestion_hotelera AS

    PROCEDURE mostrar_telefonos_validos (p_salida OUT SYS_REFCURSOR);
    PROCEDURE mostrar_correos_personal(p_salida OUT SYS_REFCURSOR);
    PROCEDURE mostrar_reservas_pendientes(p_salida OUT SYS_REFCURSOR);
    PROCEDURE buscar_habitaciones_por_capacidad (p_cantidad_personas IN NUMBER, p_salida OUT SYS_REFCURSOR);
    PROCEDURE mostrar_habitacion_disp(p_salida OUT SYS_REFCURSOR);
    PROCEDURE mostrar_no_molestar(p_salida OUT SYS_REFCURSOR);
    PROCEDURE calcular_total_servicios(p_reserva_id IN NUMBER, p_total OUT NUMBER);
    PROCEDURE buscar_huespedes_con_balcon(p_salida OUT SYS_REFCURSOR);
    PROCEDURE agregar_habitacion (
        p_habitacion_id     IN NUMBER,
        p_numero_habitacion IN NUMBER,
        p_tipo_habitacion   IN NUMBER,
        p_limpieza_id       IN NUMBER
    );
    PROCEDURE listar_reservaciones(p_salida OUT SYS_REFCURSOR);
    PROCEDURE listar_habitaciones(p_salida OUT SYS_REFCURSOR);
    PROCEDURE listar_servicios_extras(p_salida OUT SYS_REFCURSOR);
    PROCEDURE listar_tipos_habitacion(p_salida OUT SYS_REFCURSOR);
    PROCEDURE listar_registros_limpieza(p_salida OUT SYS_REFCURSOR);
    PROCEDURE listar_estado_triggers(p_salida OUT SYS_REFCURSOR);
    
END gestion_hotelera;
/

CREATE OR REPLACE PACKAGE BODY gestion_hotelera AS
    PROCEDURE mostrar_telefonos_validos (
        p_salida OUT SYS_REFCURSOR
    ) IS
    BEGIN
        OPEN p_salida FOR
            SELECT usuario_id,
                   nombre_usuario,
                   apellido_usuario,
                   telefono
            FROM usuario
            WHERE REGEXP_LIKE(telefono, '^[0-9]{4}-[0-9]{4}$')
            ORDER BY usuario_id;
    END mostrar_telefonos_validos;

    PROCEDURE mostrar_correos_personal (p_salida OUT SYS_REFCURSOR) IS
    BEGIN
        OPEN p_salida FOR
            SELECT u.usuario_id,
                   u.personal_id,
                   u.nombre_usuario,
                   u.apellido_usuario,
                   u.correo,
                   u.telefono
            FROM usuario u
            WHERE REGEXP_LIKE(u.correo, '^[A-Za-z0-9._%+-]+@hotel\.com$', 'i')
            ORDER BY u.usuario_id;
    END mostrar_correos_personal;

    PROCEDURE mostrar_reservas_pendientes (p_salida OUT SYS_REFCURSOR) IS
    BEGIN
        OPEN p_salida FOR
            SELECT r.reserva_id,
                   h.numero_habitacion,
                   r.cantidad_personas,
                   TO_CHAR(r.check_in, 'DD/MM/YYYY') AS check_in,
                   TO_CHAR(r.check_out, 'DD/MM/YYYY') AS check_out,
                   r.tarifa_noche,
                   r.estado_reserva
            FROM reservacion r
            JOIN habitaciones h
              ON h.habitacion_id = r.habitacion_id
            WHERE REGEXP_LIKE(r.estado_reserva, '^en aprobaci[oó]n$', 'i')
            ORDER BY r.reserva_id;
    END mostrar_reservas_pendientes;

    PROCEDURE buscar_habitaciones_por_capacidad (p_cantidad_personas IN NUMBER, p_salida OUT SYS_REFCURSOR) IS
    BEGIN
        IF p_cantidad_personas IS NULL
           OR p_cantidad_personas < 1
           OR p_cantidad_personas <> TRUNC(p_cantidad_personas) THEN
            RAISE_APPLICATION_ERROR(
                -20001,
                'La cantidad de personas debe ser un entero positivo.'
            );
        END IF;
        OPEN p_salida FOR
            SELECT h.numero_habitacion,
                   th.tipo_habitacion,
                   th.capacidad,
                   th.tarifa
            FROM habitaciones h
            JOIN tipoHabitacion th
              ON h.tipo_habitacion_id = th.tipo_habitacion_id
            WHERE h.estado_habitacion = 'Disponible'
              AND th.capacidad >= p_cantidad_personas
            ORDER BY th.tarifa, h.numero_habitacion;
    END buscar_habitaciones_por_capacidad;

    PROCEDURE buscar_huespedes_con_balcon(p_salida OUT SYS_REFCURSOR) IS
    BEGIN
        OPEN p_salida FOR
            SELECT h.huespedes_id,
                   h.reserva_id,
                   h.pais_origen,
                   h.preferencias
        FROM huespedes h
        WHERE REGEXP_LIKE(
            h.preferencias,
            '(^|[^[:alnum:]])balc[oó]n([^[:alnum:]]|$)','i')
        ORDER BY h.huespedes_id;
    END buscar_huespedes_con_balcon;

    PROCEDURE mostrar_habitacion_disp(p_salida OUT SYS_REFCURSOR) IS
    BEGIN
        OPEN p_salida FOR
            SELECT h.habitacion_id,
                   h.numero_habitacion,
                   th.tipo_habitacion,
                   th.tarifa,
                   th.capacidad
            FROM habitaciones h
            JOIN tipoHabitacion th ON h.tipo_habitacion_id = th.tipo_habitacion_id
            WHERE h.estado_habitacion = 'Disponible'
            ORDER BY h.numero_habitacion;
    END mostrar_habitacion_disp;

    PROCEDURE mostrar_no_molestar(p_salida OUT SYS_REFCURSOR) IS
    BEGIN
        OPEN p_salida FOR
            SELECT h.numero_habitacion,
                   l.estado_limpieza,
                   l.comentarios
            FROM limpieza l
            JOIN habitaciones h ON l.limpieza_id = h.limpieza_id
            WHERE REGEXP_LIKE(l.comentarios, 'no molestar', 'i')
            ORDER BY h.numero_habitacion;
    END mostrar_no_molestar;

    PROCEDURE calcular_total_servicios(p_reserva_id IN NUMBER, p_total OUT NUMBER) IS
        CURSOR c_servicios IS
            SELECT ds.cantidad, se.precio_servicio
            FROM detalleServicio ds
            JOIN serviciosExtras se ON ds.servicio_id = se.servicio_id
            WHERE ds.reserva_id = p_reserva_id;
    BEGIN
        p_total := 0;
        FOR fila IN c_servicios LOOP
            p_total := p_total + (fila.cantidad * fila.precio_servicio);
        END LOOP;
    END calcular_total_servicios;

    PROCEDURE agregar_habitacion (
        p_habitacion_id     IN NUMBER,
        p_numero_habitacion IN NUMBER,
        p_tipo_habitacion   IN NUMBER,
        p_limpieza_id       IN NUMBER
    ) IS
        v_existe NUMBER;
    BEGIN
        IF p_habitacion_id IS NULL OR p_habitacion_id < 1
           OR p_habitacion_id <> TRUNC(p_habitacion_id)
           OR p_numero_habitacion IS NULL OR p_numero_habitacion < 1
           OR p_numero_habitacion <> TRUNC(p_numero_habitacion)
           OR p_tipo_habitacion IS NULL OR p_tipo_habitacion < 1
           OR p_tipo_habitacion <> TRUNC(p_tipo_habitacion)
           OR p_limpieza_id IS NULL OR p_limpieza_id < 1
           OR p_limpieza_id <> TRUNC(p_limpieza_id) THEN
            RAISE_APPLICATION_ERROR(-20010, 'Los cuatro datos deben ser enteros positivos.');
        END IF;

        SELECT COUNT(*)
        INTO v_existe
        FROM tipoHabitacion
        WHERE tipo_habitacion_id = p_tipo_habitacion;

        IF v_existe = 0 THEN
            RAISE_APPLICATION_ERROR(-20012, 'El tipo de habitacion no existe.');
        END IF;

        SELECT COUNT(*)
        INTO v_existe
        FROM limpieza
        WHERE limpieza_id = p_limpieza_id;

        IF v_existe = 0 THEN
            RAISE_APPLICATION_ERROR(-20013, 'El registro de limpieza no existe.');
        END IF;

        -- El bloqueo evita que dos altas pasen al mismo tiempo el control de duplicados.
        LOCK TABLE habitaciones IN SHARE ROW EXCLUSIVE MODE NOWAIT;

        SELECT COUNT(*)
        INTO v_existe
        FROM habitaciones
        WHERE habitacion_id = p_habitacion_id
           OR numero_habitacion = p_numero_habitacion;

        IF v_existe > 0 THEN
            RAISE_APPLICATION_ERROR(-20011, 'Ya existe una habitacion con ese ID o numero.');
        END IF;

        INSERT INTO habitaciones (
            habitacion_id, limpieza_id, tipo_habitacion_id,
            numero_habitacion, estado_habitacion
        ) VALUES (
            p_habitacion_id, p_limpieza_id, p_tipo_habitacion,
            p_numero_habitacion, 'Disponible'
        );
    END agregar_habitacion;
    
    PROCEDURE listar_reservaciones(p_salida OUT SYS_REFCURSOR) IS
    BEGIN
        OPEN p_salida FOR
            SELECT r.reserva_id, h.numero_habitacion, r.cantidad_personas,
                   TO_CHAR(r.check_in, 'YYYY-MM-DD') AS entrada,
                   TO_CHAR(r.check_out, 'YYYY-MM-DD') AS salida,
                   r.tarifa_noche, r.estado_reserva
            FROM reservacion r
            LEFT JOIN habitaciones h ON h.habitacion_id = r.habitacion_id
            ORDER BY r.reserva_id;
    END listar_reservaciones;

    PROCEDURE listar_habitaciones(p_salida OUT SYS_REFCURSOR) IS
    BEGIN
        OPEN p_salida FOR
            SELECT h.habitacion_id, h.numero_habitacion, t.tipo_habitacion,
                   t.tarifa, t.capacidad, h.estado_habitacion
            FROM habitaciones h
            JOIN tipoHabitacion t ON t.tipo_habitacion_id = h.tipo_habitacion_id
            ORDER BY h.numero_habitacion;
    END listar_habitaciones;

    PROCEDURE listar_servicios_extras(p_salida OUT SYS_REFCURSOR) IS
    BEGIN
        OPEN p_salida FOR
            SELECT servicio_id, nombre_servicio, precio_servicio, descripcion_servicio
            FROM serviciosExtras
            ORDER BY servicio_id;
    END listar_servicios_extras;

    PROCEDURE listar_tipos_habitacion(p_salida OUT SYS_REFCURSOR) IS
    BEGIN
        OPEN p_salida FOR
            SELECT tipo_habitacion_id, tipo_habitacion, capacidad, tarifa
            FROM tipoHabitacion
            ORDER BY tipo_habitacion;
    END listar_tipos_habitacion;

    PROCEDURE listar_registros_limpieza(p_salida OUT SYS_REFCURSOR) IS
    BEGIN
        OPEN p_salida FOR
            SELECT limpieza_id, estado_limpieza
            FROM limpieza
            ORDER BY limpieza_id;
    END listar_registros_limpieza;

    PROCEDURE listar_estado_triggers(p_salida OUT SYS_REFCURSOR) IS
    BEGIN
        OPEN p_salida FOR
            SELECT t.trigger_name, t.status AS estado_trigger, o.status AS estado_objeto
            FROM user_triggers t
            JOIN user_objects o ON o.object_name = t.trigger_name AND o.object_type = 'TRIGGER'
            WHERE t.table_name IN ('USUARIO', 'RESERVACION', 'HABITACIONES', 'SERVICIOSEXTRAS', 'PAGOS', 'LIMPIEZA')
            ORDER BY t.trigger_name;
    END listar_estado_triggers;
END gestion_hotelera;
/
SHOW ERRORS PACKAGE gestion_hotelera
SHOW ERRORS PACKAGE BODY gestion_hotelera

-- Pruebas de lectura de los cursores del paquete
VARIABLE habitaciones_disponibles REFCURSOR
EXEC gestion_hotelera.mostrar_habitacion_disp(:habitaciones_disponibles)
PRINT habitaciones_disponibles

VARIABLE habitaciones_no_molestar REFCURSOR
EXEC gestion_hotelera.mostrar_no_molestar(:habitaciones_no_molestar)
PRINT habitaciones_no_molestar

SELECT * FROM habitaciones
-- Triggers
-- Se usa una secuencia para incrementar la ID del trigger
DECLARE
    v_existe NUMBER;
BEGIN
    SELECT COUNT(*)
      INTO v_existe
      FROM user_sequences
     WHERE sequence_name = 'SEQ_AUDITORIA';

    IF v_existe = 0 THEN
        EXECUTE IMMEDIATE
            'CREATE SEQUENCE seq_auditoria START WITH 1 INCREMENT BY 1 NOCACHE';
    END IF;
END;
/

-- 1. Trigger para auditar usuarios eliminados
CREATE OR REPLACE TRIGGER auditar_delete_usuario_trg
    AFTER DELETE ON usuario
    FOR EACH ROW
DECLARE
    v_personal_id NUMBER;
BEGIN
    -- El NVL evita que sea nulo, si lo es lo reemplaza por 0
    v_personal_id := NVL(TO_NUMBER(SYS_CONTEXT('USERENV', 'CLIENT_IDENTIFIER')),0);

    INSERT INTO auditoria (auditoria_id, personal_id, tabla_afectada, fecha_evento, descripcion, accion)
    VALUES (
        seq_auditoria.NEXTVAL,
        v_personal_id,
        'Usuario',
        SYSDATE,
        'Se eliminó el usuario ID: ' || :OLD.usuario_id || ' (' || :OLD.nombre_usuario || ' ' || :OLD.apellido_usuario ||')',
        'DELETE'
    );
END;
/

-- Prueba manual del trigger (ejecutar solo con datos de prueba)
/*
EXEC DBMS_SESSION.SET_IDENTIFIER('1');

delete from usuario where usuario_id = 9;

EXEC DBMS_SESSION.CLEAR_IDENTIFIER;

commit;

SELECT * FROM usuario where usuario_id = 10;

SELECT * FROM auditoria;
*/

-- 2. Trigger de fechas
CREATE OR REPLACE TRIGGER trg_validar_fechas_reserva
BEFORE INSERT OR UPDATE ON reservacion
FOR EACH ROW
BEGIN
    IF :NEW.check_out <= :NEW.check_in THEN
        RAISE_APPLICATION_ERROR(-20001,
            'La fecha de salida debe ser posterior a la fecha de entrada.');
    END IF;
END;
/
SHOW ERRORS TRIGGER trg_validar_fechas_reserva

-- 3. Trigger de pagos
CREATE OR REPLACE TRIGGER trg_validar_monto_pago
BEFORE INSERT OR UPDATE ON pagos
FOR EACH ROW
BEGIN
    IF :NEW.monto_total IS NULL OR :NEW.monto_total <= 0 THEN
        RAISE_APPLICATION_ERROR(-20002,
            'El monto del pago debe ser mayor que cero.');
    END IF;
END;
/
SHOW ERRORS TRIGGER trg_validar_monto_pago

-- 4. Trigger de automatización de asginaciones
CREATE OR REPLACE TRIGGER automatizar_asignacion_trg
    AFTER UPDATE OF estado_reserva ON reservacion
    FOR EACH ROW
DECLARE
    v_personal_id NUMBER;
BEGIN
    -- El NVL evita que sea nulo, si lo es lo reemplaza por 0
    v_personal_id := NVL(TO_NUMBER(SYS_CONTEXT('USERENV', 'CLIENT_IDENTIFIER')),0);

    IF :NEW.estado_reserva = 'Aprobada' AND :OLD.estado_reserva != 'Aprobada' THEN
        UPDATE habitaciones
        SET estado_habitacion = 'Ocupada'
        WHERE habitacion_id = :NEW.habitacion_id;
    END IF;

    IF :NEW.estado_reserva = 'Negada' AND :OLD.estado_reserva = 'Aprobada' THEN
        UPDATE habitaciones
        SET estado_habitacion = 'Disponible'
        WHERE habitacion_id = :NEW.habitacion_id;
    END IF;

    INSERT INTO auditoria (auditoria_id, personal_id, tabla_afectada, fecha_evento, descripcion, accion)
    VALUES (
        seq_auditoria.NEXTVAL,
        v_personal_id,
        'Reservacion',
        SYSDATE,
        'Reserva ID ' || :NEW.reserva_id || ' cambió de ' || :OLD.estado_reserva || ' a ' || :NEW.estado_reserva,
        'UPDATE'
    );
END;
/

-- Prueba manual del trigger (ejecutar solo con datos de prueba)
/*
EXEC DBMS_SESSION.SET_IDENTIFIER('1');

update reservacion
set estado_reserva = 'Aprobada'
where reserva_id = 5;

EXEC DBMS_SESSION.CLEAR_IDENTIFIER;

commit;

SELECT * FROM reservacion WHERE reserva_id = 5;
SELECT * FROM habitaciones WHERE habitacion_id = 6;

SELECT * FROM auditoria;
*/

-- 5. Trigger para detectar cambios de reserva
CREATE OR REPLACE TRIGGER auditar_cambios_reserva_trg
    AFTER UPDATE OF tarifa_noche, check_in, check_out ON reservacion
    FOR EACH ROW
DECLARE
    v_personal_id NUMBER;
BEGIN
    v_personal_id := NVL(TO_NUMBER(SYS_CONTEXT('USERENV', 'CLIENT_IDENTIFIER')), 0);

    INSERT INTO auditoria (auditoria_id, personal_id, tabla_afectada, fecha_evento, descripcion, accion)
    VALUES (
        seq_auditoria.NEXTVAL,
        v_personal_id,
        'Reservacion',
        SYSDATE,
        SUBSTR(
            'Reserva ID ' || :NEW.reserva_id ||
            ' | Tarifa: ' || :OLD.tarifa_noche || ' -> ' || :NEW.tarifa_noche ||
            ' | Fechas: ' || TO_CHAR(:OLD.check_in, 'DD/MM/YYYY') || '-' || TO_CHAR(:OLD.check_out, 'DD/MM/YYYY') ||
            ' -> ' || TO_CHAR(:NEW.check_in, 'DD/MM/YYYY') || '-' || TO_CHAR(:NEW.check_out, 'DD/MM/YYYY'),
            1, 255
        ),
        'UPDATE'
    );
END;
/

-- Prueba manual del trigger (ejecutar solo con datos de prueba)
/*
EXEC DBMS_SESSION.SET_IDENTIFIER('1');

UPDATE reservacion
SET tarifa_noche = 150,
    check_out = check_out + 1
WHERE reserva_id = 5;

EXEC DBMS_SESSION.CLEAR_IDENTIFIER;

COMMIT;

SELECT * FROM reservacion WHERE reserva_id = 5;
SELECT * FROM auditoria ORDER BY auditoria_id DESC;
*/

-- 6. Trigger para detectar eliminacion de algun servicio extra
CREATE OR REPLACE TRIGGER auditar_eliminacion_servicio_extra_trg
    AFTER DELETE ON serviciosExtras
    FOR EACH ROW
DECLARE
    v_personal_id NUMBER;
BEGIN
    v_personal_id := NVL(TO_NUMBER(SYS_CONTEXT('USERENV', 'CLIENT_IDENTIFIER')), 0);

    INSERT INTO auditoria (auditoria_id, personal_id, tabla_afectada, fecha_evento, descripcion, accion)
    VALUES (
        seq_auditoria.NEXTVAL,
        v_personal_id,
        'ServiciosExtras',
        SYSDATE,
        SUBSTR(
            'Eliminado servicio extra ID ' || :OLD.servicio_id ||
            ' (' || :OLD.nombre_servicio ||
            ', precio anterior: $' || :OLD.precio_servicio || ')',
            1, 255
        ),
        'DELETE'
    );
END;
/

-- Prueba manual del trigger (ejecutar solo con datos de prueba)
/*
INSERT INTO serviciosExtras (servicio_id, nombre_servicio, precio_servicio, descripcion_servicio)
VALUES (99, 'Servicio Prueba', 25.00, 'Servicio temporal para validar trigger de auditoria');
COMMIT;

EXEC DBMS_SESSION.SET_IDENTIFIER('1');

DELETE FROM serviciosExtras
WHERE servicio_id = 99;

EXEC DBMS_SESSION.CLEAR_IDENTIFIER;

COMMIT;

SELECT * FROM serviciosExtras WHERE servicio_id = 99;
SELECT * FROM auditoria;

COMMIT;
*/

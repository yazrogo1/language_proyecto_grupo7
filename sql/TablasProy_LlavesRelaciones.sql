CREATE TABLE huespedes (
    huespedes_id NUMBER PRIMARY KEY,
    reserva_id NUMBER,
    pais_origen VARCHAR2(30) NOT NULL,
    preferencias VARCHAR2(255)
);

CREATE TABLE usuario (
    usuario_id NUMBER PRIMARY KEY,
    personal_id NUMBER,
    huespedes_id NUMBER,
    nombre_usuario VARCHAR2(20) NOT NULL,
    apellido_usuario VARCHAR2(20) NOT NULL,
    correo VARCHAR2(50) NOT NULL,
    contrasena VARCHAR2(15) NOT NULL,
    telefono VARCHAR2(12) NOT NULL
);

CREATE TABLE personal (
    personal_id NUMBER PRIMARY KEY,
    salario NUMBER(10,2) NOT NULL,
    rol VARCHAR2(25) NOT NULL CHECK (rol in ('Gerencia', 'Administracion', 'Recepcion', 'Limpieza')),
    activo VARCHAR2(15) NOT NULL CHECK (activo in ('si', 'no'))
);

CREATE TABLE auditoria (
    auditoria_id NUMBER PRIMARY KEY,
    personal_id NUMBER NOT NULL,
    tabla_afectada VARCHAR2(50) NOT NULL,
    fecha_evento DATE DEFAULT SYSDATE NOT NULL,
    descripcion VARCHAR2(255) NOT NULL,
    accion VARCHAR2(25) NOT NULL
);

CREATE TABLE reservacion (
    reserva_id NUMBER PRIMARY KEY,
    pago_id NUMBER,
    habitacion_id NUMBER,
    cantidad_personas NUMBER NOT NULL,
    fecha_reservado DATE NOT NULL,
    tarifa_noche NUMBER(10,2) NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    estado_reserva VARCHAR2(20) NOT NULL CHECK (estado_reserva in ('Aprobada', 'En aprobacion', 'Negada'))
);

CREATE TABLE pagos (
    pago_id NUMBER PRIMARY KEY,
    fecha_pago DATE NOT NULL,
    metodo_pago VARCHAR2(10) NOT NULL CHECK (metodo_pago in ('Tarjeta', 'Efectivo', 'Sinpe')),
    monto_total NUMBER(10,2) NOT NULL
);

CREATE TABLE detallePago (
    detalle_pago_id NUMBER PRIMARY KEY,
    pago_id NUMBER,
    concepto_pago VARCHAR2(100),
    importe NUMBER
);

CREATE TABLE detalleServicio (
    detalle_servicio_id NUMBER PRIMARY KEY,
    reserva_id NUMBER,
    servicio_id NUMBER,
    cantidad NUMBER NOT NULL,
    fecha_solicitud DATE NOT NULL,
    monto_total_servicio NUMBER(10,2) NOT NULL
);

CREATE TABLE serviciosExtras (
    servicio_id NUMBER PRIMARY KEY,
    nombre_servicio VARCHAR2(25) NOT NULL,
    precio_servicio NUMBER(10,2) NOT NULL,
    descripcion_servicio VARCHAR2(255) NOT NULL
);

CREATE TABLE habitaciones (
    habitacion_id NUMBER PRIMARY KEY,
    limpieza_id NUMBER,
    tipo_habitacion_id NUMBER,
    numero_habitacion NUMBER NOT NULL,
    estado_habitacion VARCHAR2(15) NOT NULL CHECK (estado_habitacion in ('Disponible', 'Ocupada', 'Mantenimiento'))
);

CREATE TABLE tipoHabitacion (
    tipo_habitacion_id NUMBER PRIMARY KEY,
    tipo_habitacion VARCHAR2(8) NOT NULL
        CHECK (tipo_habitacion IN ('Estandar', 'Deluxe', 'Suit')),
    tarifa NUMBER(10,2) NOT NULL,
    capacidad NUMBER NOT NULL
);

CREATE TABLE limpieza (
    limpieza_id NUMBER PRIMARY KEY,
    personal_id NUMBER,
    fecha_programada DATE NOT NULL,
    limpieza_finalizada DATE NOT NULL,
    estado_limpieza VARCHAR2(10) CHECK (estado_limpieza in ('Limpio', 'Sucio', 'Limpiando')),
    comentarios VARCHAR2(255)
);

-- Cada reserva_id no nulo de huespedes debe de estar referenciado o existir en reservacion
ALTER TABLE huespedes
    ADD CONSTRAINT fk_huespedes_reservacion
    FOREIGN KEY (reserva_id) REFERENCES reservacion (reserva_id)
    ENABLE VALIDATE;

-- Cada personal_id no nulo de usuario debe de estar referenciado o existir en personal
ALTER TABLE usuario
    ADD CONSTRAINT fk_usuario_personal
    FOREIGN KEY (personal_id) REFERENCES personal (personal_id)
    ENABLE VALIDATE;

-- Cada huespedes_id no nulo de usuario debe de estar referenciado o existir en huespedes
ALTER TABLE usuario
    ADD CONSTRAINT fk_usuario_huespedes
    FOREIGN KEY (huespedes_id) REFERENCES huespedes (huespedes_id)
    ENABLE VALIDATE;

-- Cada personal_id no nulo de auditoria debe de estar referenciado o existir en personal
ALTER TABLE auditoria
    ADD CONSTRAINT fk_auditoria_personal
    FOREIGN KEY (personal_id) REFERENCES personal (personal_id)
    ENABLE VALIDATE;

-- Cada pago_id no nulo de reservacion debe de estar referenciado o existir en pagos
ALTER TABLE reservacion
    ADD CONSTRAINT fk_reservacion_pagos
    FOREIGN KEY (pago_id) REFERENCES pagos (pago_id)
    ENABLE VALIDATE;

-- Cada habitacion_id no nulo de reservacion debede de estar referenciado o existir en habitaciones
ALTER TABLE reservacion
    ADD CONSTRAINT fk_reservacion_habitaciones
    FOREIGN KEY (habitacion_id) REFERENCES habitaciones (habitacion_id)
    ENABLE VALIDATE;

-- Cada pago_id no nulo de detallePago debe de estar referenciado o existir en pagos
ALTER TABLE detallePago
    ADD CONSTRAINT fk_detallepago_pagos
    FOREIGN KEY (pago_id) REFERENCES pagos (pago_id)
    ENABLE VALIDATE;

-- Cada reserva_id no nulo de detalleServicio debe de estar referenciado o existir en reservacion
ALTER TABLE detalleServicio
    ADD CONSTRAINT fk_detalleservicio_reserva
    FOREIGN KEY (reserva_id) REFERENCES reservacion (reserva_id)
    ENABLE VALIDATE;

-- Cada servicio_id no nulo de detalleServicio debe de estar referenciado o existir en serviciosExtras
ALTER TABLE detalleServicio
    ADD CONSTRAINT fk_detalleservicio_servicio
    FOREIGN KEY (servicio_id) REFERENCES serviciosExtras (servicio_id)
    ENABLE VALIDATE;

-- Cada limpieza_id no nulo de habitaciones debe de estar referenciado o existir en limpieza
ALTER TABLE habitaciones
    ADD CONSTRAINT fk_habitaciones_limpieza
    FOREIGN KEY (limpieza_id) REFERENCES limpieza (limpieza_id)
    ENABLE VALIDATE;

-- Cada tipo_habitacion_id no nulo de habitaciones debe de estar referenciado o existir en tipoHabitacion
ALTER TABLE habitaciones
    ADD CONSTRAINT fk_habitaciones_tipo
    FOREIGN KEY (tipo_habitacion_id)
    REFERENCES tipoHabitacion (tipo_habitacion_id)
    ENABLE VALIDATE;

-- Cada personal_id no nulo de limpieza debe de estar referenciado o existir en personal
ALTER TABLE limpieza
    ADD CONSTRAINT fk_limpieza_personal
    FOREIGN KEY (personal_id) REFERENCES personal (personal_id)
    ENABLE VALIDATE;
    

<?php

require_once __DIR__ . '/../config/conexion.php';

function ejecutarPanel($sql, $variables = [], $cursor = false, $escritura = false)
{
    global $conexion;
    $stmt = @oci_parse($conexion, $sql);
    if (!$stmt) {
        throw new RuntimeException(oci_error($conexion)['message']);
    }

    $salida = null;
    try {
        foreach ($variables as $nombre => &$valor) {
            if (!@oci_bind_by_name($stmt, ':' . $nombre, $valor)) {
                throw new RuntimeException(oci_error($stmt)['message']);
            }
        }
        unset($valor);
        if ($cursor) {
            $salida = @oci_new_cursor($conexion);
            if (!$salida || !@oci_bind_by_name($stmt, ':salida', $salida, -1, OCI_B_CURSOR)) {
                throw new RuntimeException('No se pudo preparar el cursor.');
            }
        }

        if (!@oci_execute($stmt, OCI_NO_AUTO_COMMIT)) {
            throw new RuntimeException(oci_error($stmt)['message']);
        }
        if ($salida && !@oci_execute($salida, OCI_NO_AUTO_COMMIT)) {
            throw new RuntimeException(oci_error($salida)['message']);
        }

        if ($escritura) {
            return oci_num_rows($stmt);
        }

        $filas = [];
        $consulta = $salida ?: $stmt;
        while ($fila = @oci_fetch_assoc($consulta)) {
            $filas[] = $fila;
        }
        $error = oci_error($consulta);
        if ($error) {
            throw new RuntimeException($error['message']);
        }
        return $filas;
    } finally {
        if ($salida) {
            oci_free_statement($salida);
        }
        oci_free_statement($stmt);
    }
}

function consultarPanel($sql, $datos = [], $cursor = false)
{
    try {
        return ['filas' => ejecutarPanel($sql, $datos, $cursor)];
    } catch (Throwable $error) {
        error_log($error->getMessage());
        return ['error' => explode("\n", $error->getMessage())[0]];
    }
}

function enteroHabitacion($valor)
{
    return is_string($valor)
        ? filter_var($valor, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]])
        : false;
}

function guardarHabitacion($datos)
{
    global $conexion;

    try {
        ejecutarPanel(
            'BEGIN gestion_hotelera.agregar_habitacion(:id, :numero, :tipo, :limpieza); END;',
            $datos,
            false,
            true
        );

        if (!@oci_commit($conexion)) {
            throw new RuntimeException(oci_error($conexion)['message']);
        }
    } catch (Throwable $error) {
        oci_rollback($conexion);
        throw $error;
    }
}

$mensaje = $_SESSION['mensaje_habitacion'] ?? null;
unset($_SESSION['mensaje_habitacion']);
$errorHabitacion = null;
$formHabitacion = ['id' => '', 'numero' => '', 'tipo' => '', 'limpieza' => ''];

if (($_SERVER['REQUEST_METHOD'] ?? 'GET') === 'POST' && ($_POST['accion'] ?? '') === 'crear_habitacion') {
    foreach ($formHabitacion as $campo => $valor) {
        $dato = $_POST[$campo] ?? '';
        $formHabitacion[$campo] = is_string($dato) ? $dato : '';
    }

    try {
        $token = $_POST['token'] ?? null;
        if (!isset($_SESSION['panel_token']) || !is_string($token) || !hash_equals($_SESSION['panel_token'], $token)) {
            throw new InvalidArgumentException('La sesión expiró. Recargá la página e intentá de nuevo.');
        }
        $datos = array_map('enteroHabitacion', $formHabitacion);
        if (in_array(false, $datos, true)) {
            throw new InvalidArgumentException('Indicá un ID, un número, un tipo y un registro de limpieza válidos.');
        }

        guardarHabitacion($datos);
        $_SESSION['mensaje_habitacion'] = ['ok', 'Habitación ' . $datos['numero'] . ' guardada correctamente.'];
        header('Location: index.php#habitaciones-disponibles', true, 303);
        exit;
    } catch (InvalidArgumentException $error) {
        $errorHabitacion = $error->getMessage();
    } catch (Throwable $error) {
        error_log($error->getMessage());
        $oracle = explode("\n", $error->getMessage())[0];
        $mensajes = [
            'ORA-20010' => 'Los cuatro datos deben ser enteros positivos.',
            'ORA-20011' => 'Ya existe una habitación con ese ID o número.',
            'ORA-20012' => 'El tipo de habitación seleccionado ya no existe.',
            'ORA-20013' => 'El registro de limpieza seleccionado ya no existe.',
            'ORA-00054' => 'Otra operación está modificando las habitaciones. Intentá de nuevo.'
        ];
        $codigo = substr($oracle, 0, 9);
        $errorHabitacion = $mensajes[$codigo] ?? ('Oracle no pudo guardar la habitación. ' . $oracle);
    }
}

$tiposHabitacion = consultarPanel('BEGIN gestion_hotelera.listar_tipos_habitacion(:salida); END;', [], true);
$registrosLimpieza = consultarPanel('BEGIN gestion_hotelera.listar_registros_limpieza(:salida); END;', [], true);

$capacidad = null;

if (isset($_GET['capacidad'])) {
    $valor = $_GET['capacidad'];
    $entero = is_string($valor)
        ? filter_var($valor, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]])
        : false;

    if ($entero === false) {
        $mensaje = ['err', 'Ingresá una cantidad entera de personas mayor o igual a 1.'];
    } else {
        $capacidad = $entero;
    }
}

$reservas = consultarPanel('BEGIN gestion_hotelera.listar_reservaciones(:salida); END;', [], true);
$pendientes = consultarPanel('BEGIN gestion_hotelera.mostrar_reservas_pendientes(:salida); END;', [], true);
$habitaciones = consultarPanel('BEGIN gestion_hotelera.listar_habitaciones(:salida); END;', [], true);
$disponibles = consultarPanel('BEGIN gestion_hotelera.mostrar_habitacion_disp(:salida); END;', [], true);
$noMolestar = consultarPanel('BEGIN gestion_hotelera.mostrar_no_molestar(:salida); END;', [], true);
$balcones = consultarPanel('BEGIN gestion_hotelera.buscar_huespedes_con_balcon(:salida); END;', [], true);
$porCapacidad = $capacidad === null ? null : consultarPanel(
    'BEGIN gestion_hotelera.buscar_habitaciones_por_capacidad(:capacidad, :salida); END;',
    ['capacidad' => $capacidad],
    true
);
$servicios = consultarPanel('BEGIN gestion_hotelera.listar_servicios_extras(:salida); END;', [], true);
$telefonos = consultarPanel('BEGIN gestion_hotelera.mostrar_telefonos_validos(:salida); END;', [], true);
$triggers = consultarPanel('BEGIN gestion_hotelera.listar_estado_triggers(:salida); END;', [], true);

oci_close($conexion);

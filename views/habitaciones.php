<?php

if (!isset($reservas)) {
    http_response_code(404);
    exit;
}

function panelEsc($valor)
{
    return htmlspecialchars((string) $valor, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}

function panelTabla($resultado, $columnas)
{
    if (isset($resultado['error'])) {
        echo '<p class="err" role="alert">' . panelEsc($resultado['error']) . '</p>';
        return;
    }
    if (!$resultado['filas']) {
        echo '<p>No se encontraron registros.</p>';
        return;
    }
    echo '<div class="table-scroll"><table><thead><tr>';
    foreach ($columnas as $titulo) {
        echo '<th scope="col">' . panelEsc($titulo) . '</th>';
    }
    echo '</tr></thead><tbody>';
    foreach ($resultado['filas'] as $fila) {
        echo '<tr>';
        foreach ($columnas as $clave => $titulo) {
            echo '<td>' . panelEsc($fila[$clave] ?? '—') . '</td>';
        }
        echo '</tr>';
    }
    echo '</tbody></table></div>';
}

$columnasReserva = [
    'RESERVA_ID' => 'ID', 'NUMERO_HABITACION' => 'Habitación', 'CANTIDAD_PERSONAS' => 'Personas',
    'ENTRADA' => 'Check-in', 'SALIDA' => 'Check-out', 'TARIFA_NOCHE' => 'Tarifa', 'ESTADO_RESERVA' => 'Estado'
];
$columnasHabitacion = [
    'NUMERO_HABITACION' => 'Número', 'TIPO_HABITACION' => 'Tipo',
    'TARIFA' => 'Tarifa', 'CAPACIDAD' => 'Capacidad'
];
?>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Gestión Hotelera - Panel Web</title>
  <link rel="stylesheet" href="app/css/styles.css">
</head>
<body>
<main>
  <h1>Panel de Gestión Hotelera</h1>

  <?php if ($mensaje): ?>
    <?php if ($mensaje[0] !== 'ok'): ?>
      <p class="<?= panelEsc($mensaje[0]) ?>" role="status"><?= panelEsc($mensaje[1]) ?></p>
    <?php endif; ?>
  <?php endif; ?>
  <div class="grid">
    <section class="card">
      <h2>Reservas pendientes</h2>
      <?php panelTabla($pendientes, $columnasReserva); ?>
    </section>
    <section class="card" id="habitaciones-disponibles">
      <h2>Habitaciones disponibles</h2>
      <?php if ($mensaje && $mensaje[0] === 'ok'): ?>
        <p class="ok" role="status"><?= panelEsc($mensaje[1]) ?></p>
      <?php endif; ?>
      <details id="alta-habitacion"<?= $errorHabitacion !== null ? ' open' : '' ?>>
        <summary>Agregar habitación</summary>
        <?php if ($errorHabitacion !== null): ?>
          <p class="err" role="alert"><?= panelEsc($errorHabitacion) ?></p>
        <?php endif; ?>
        <?php if (empty($tiposHabitacion['filas']) || empty($registrosLimpieza['filas'])): ?>
          <p class="err" role="alert">
            <?= panelEsc($tiposHabitacion['error'] ?? $registrosLimpieza['error']
                ?? 'Para agregar una habitación necesitás un tipo y un registro de limpieza en Oracle.') ?>
          </p>
        <?php else: ?>
          <form action="index.php#alta-habitacion" method="post">
            <input type="hidden" name="accion" value="crear_habitacion">
            <input type="hidden" name="token" value="<?= panelEsc($_SESSION['panel_token']) ?>">
            <label>ID de habitación
              <input type="number" name="id" min="1" step="1" value="<?= panelEsc($formHabitacion['id']) ?>" required>
            </label>
            <label>Número de habitación
              <input type="number" name="numero" min="1" step="1" value="<?= panelEsc($formHabitacion['numero']) ?>" required>
            </label>
            <label>Tipo de habitación
              <select name="tipo" required>
                <option value="">Seleccioná un tipo</option>
                <?php foreach ($tiposHabitacion['filas'] as $tipo): ?>
                  <option value="<?= panelEsc($tipo['TIPO_HABITACION_ID']) ?>"
                    <?= $formHabitacion['tipo'] === (string) $tipo['TIPO_HABITACION_ID'] ? 'selected' : '' ?>>
                    <?= panelEsc($tipo['TIPO_HABITACION'] . ' · ' . $tipo['CAPACIDAD'] . ' personas · $' . $tipo['TARIFA']) ?>
                  </option>
                <?php endforeach; ?>
              </select>
            </label>
            <?php
            $estadosLimpieza = ['Sucio' => null, 'Limpio' => null, 'Limpiando' => null];
            foreach ($registrosLimpieza['filas'] as $registro) {
                $estado = ucfirst(strtolower(trim((string) $registro['ESTADO_LIMPIEZA'])));
                $id = (string) $registro['LIMPIEZA_ID'];
                if (array_key_exists($estado, $estadosLimpieza)
                    && ($estadosLimpieza[$estado] === null || $formHabitacion['limpieza'] === $id)) {
                    $estadosLimpieza[$estado] = $id;
                }
            }
            ?>
            <label>Estado de limpieza
              <select name="limpieza" required>
                <option value="">Seleccioná un estado</option>
                <?php foreach ($estadosLimpieza as $estado => $id): ?>
                  <option value="<?= panelEsc($id ?? '') ?>"
                    <?= $id === null ? 'disabled' : '' ?>
                    <?= $id !== null && $formHabitacion['limpieza'] === $id ? 'selected' : '' ?>>
                    <?= panelEsc($estado) ?>
                  </option>
                <?php endforeach; ?>
              </select>
            </label>
            <p>La habitación se registra con estado Disponible.</p>
            <button type="submit">Guardar habitación</button>
          </form>
        <?php endif; ?>
      </details>
      <p><a href="index.php">Actualizar consultas</a></p>
      <?php panelTabla($disponibles, $columnasHabitacion); ?>
      <?php if (!empty($disponibles['filas'])): ?>
        <p><strong>Ingresos potenciales:</strong>
          $<?= panelEsc(number_format(array_sum(array_column($disponibles['filas'], 'TARIFA')), 2)) ?></p>
      <?php endif; ?>
    </section>
    <section class="card">
      <h2>Buscar disponibles por capacidad</h2>
      <form action="index.php" method="get">
        <label>Cantidad de personas
          <input type="number" name="capacidad" min="1" step="1" value="<?= panelEsc($capacidad ?? '') ?>" required>
        </label>
        <button type="submit">Buscar habitaciones</button>
      </form>
      <?php if ($porCapacidad !== null): ?>
        <?php panelTabla($porCapacidad, $columnasHabitacion); ?>
      <?php endif; ?>
    </section>
    <section class="card">
      <h2>Aviso No Molestar</h2>
      <?php panelTabla($noMolestar, [
          'NUMERO_HABITACION' => 'Habitación', 'ESTADO_LIMPIEZA' => 'Estado', 'COMENTARIOS' => 'Comentarios'
      ]); ?>
    </section>
    <section class="card">
      <h2>Huéspedes que prefieren balcón</h2>
      <?php panelTabla($balcones, [
          'HUESPEDES_ID' => 'Huésped', 'RESERVA_ID' => 'Reserva',
          'PAIS_ORIGEN' => 'País', 'PREFERENCIAS' => 'Preferencias'
      ]); ?>
    </section>
    <section class="card">
      <h2>Estado de los triggers</h2>
      <?php panelTabla($triggers, [
          'TRIGGER_NAME' => 'Trigger', 'ESTADO_TRIGGER' => 'Habilitación', 'ESTADO_OBJETO' => 'Validez'
      ]); ?>
    </section>
  </div>

  <section class="card">
    <h2>Reservaciones</h2>
    <?php panelTabla($reservas, $columnasReserva); ?>
  </section>
  <section class="card" id="habitaciones">
    <h2>Habitaciones</h2>
    <?php panelTabla($habitaciones, ['HABITACION_ID' => 'ID'] + $columnasHabitacion + ['ESTADO_HABITACION' => 'Estado']); ?>
  </section>
  <section class="card">
    <h2>Servicios extras</h2>
    <?php panelTabla($servicios, [
        'SERVICIO_ID' => 'ID', 'NOMBRE_SERVICIO' => 'Nombre', 'PRECIO_SERVICIO' => 'Precio',
        'DESCRIPCION_SERVICIO' => 'Descripción'
    ]); ?>
  </section>
  <section class="card">
    <h2>Usuarios con teléfono en formato 8811-0001</h2>
    <?php panelTabla($telefonos, [
        'USUARIO_ID' => 'ID', 'NOMBRE_USUARIO' => 'Nombre', 'APELLIDO_USUARIO' => 'Apellido', 'TELEFONO' => 'Teléfono'
    ]); ?>
  </section>
</main>
</body>
</html>

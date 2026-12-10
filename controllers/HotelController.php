<?php
header('Content-Type: application/json; charset=UTF-8');

require_once __DIR__ . '/../config/conexion.php';
require_once __DIR__ . '/../models/HotelModel.php';

$accion = $_GET['accion'] ?? '';
$hotelModel = new HotelModel($conexion);

switch ($accion) {
    case 'habitaciones_disponibles':
        echo json_encode($hotelModel->obtenerHabitacionesDisponibles());
        break;

    default:
        echo json_encode([
            "ok" => false,
            "error" => "Acción no válida"
        ]);
        break;
}

oci_close($conexion);
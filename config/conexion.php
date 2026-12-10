<?php
// Ubicación del archivo tnsnames.ora y la wallet de Oracle
putenv("TNS_ADMIN=" . __DIR__ . "/wallet");

// Configuración de la conexión a la base de datos
$usuario = "SEBASM";
$contrasena = "Cleopatra2026*";
$servicio = "lenguajebasedatos_tp";

// Conectar a la base de datos utilizando OCI8
// AL32UTF8 significa que se utilizará la codificación UTF-8 para la conexión 
$conexion = oci_connect($usuario, $contrasena, $servicio, 'AL32UTF8');

if (!$conexion) {
    $e = oci_error();
    echo "Error al conectar a la base de datos: " . $e['message'];
    exit;
}
?>



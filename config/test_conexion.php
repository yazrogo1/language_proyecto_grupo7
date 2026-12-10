<?php
require_once __DIR__ . '/conexion.php';

echo "<h2>¡Conexión exitosa a Oracle Cloud!</h2>";

oci_close($conexion);
?>
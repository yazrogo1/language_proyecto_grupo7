<?php

session_start();
if (!isset($_SESSION['panel_token'])) {
    $_SESSION['panel_token'] = bin2hex(random_bytes(32));
}

require __DIR__ . '/controllers/PanelController.php';
require __DIR__ . '/views/habitaciones.php';

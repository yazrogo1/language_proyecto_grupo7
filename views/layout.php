<?php
function hotel_nav($active) {
  $items = [
    'panel'=>['Panel','panel.php','▤'],
    'reservas'=>['Reservas','reservas.php','▦'],
    'huespedes'=>['Huéspedes','huespedes.php','☻'],
    'habitaciones'=>['Habitaciones','habitaciones.php','⌂'],
    'servicios'=>['Servicios extra','servicios.php','✦'],
    'limpieza'=>['Limpieza','limpieza.php','✧'],
    'reportes'=>['Reportes','reportes.php','▥'],
    'personal'=>['Personal','personal.php','☷'],
    'auditoria'=>['Auditoría','auditoria.php','◉']
  ];
  echo '<aside class="sidebar"><div class="brand"><span class="brand-mark">H</span><b>Gestión Hotelera</b></div><nav aria-label="Menú principal">';
  foreach($items as $key=>$item){
    $cls=$key===$active?' class="active"':'';
    echo '<a'.$cls.' href="'.htmlspecialchars($item[1]).'"><span class="nav-icon">'.htmlspecialchars($item[2]).'</span><span>'.htmlspecialchars($item[0]).'</span></a>';
  }
  echo '</nav><div class="sidebar-bottom"><small>MODO DEMOSTRACIÓN</small><div>Administrador Hotel</div><small>ADMINISTRADOR</small></div></aside>';
}
function hotel_start($title,$active) {
  echo '<!doctype html><html lang="es"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>'.htmlspecialchars($title).' | Gestión Hotelera</title><link rel="stylesheet" href="styles.css"></head><body><div class="app-shell">';
  hotel_nav($active);
  echo '<main class="main"><header class="topbar"><div><span class="eyebrow">HOTEL SAN JOSÉ</span><h1>'.htmlspecialchars($title).'</h1><p>Panel de administración y operación hotelera.</p></div><div class="user-chip"><span class="avatar">A</span><span><b>Administrador</b><small>Sesión de demostración</small></span></div></header>';
}
function hotel_end(){ echo '<footer class="page-footer">Gestión Hotelera · Vistas preparadas para integración con backend y procedimientos.</footer></main></div></body></html>'; }
function e($v){return htmlspecialchars((string)$v,ENT_QUOTES,'UTF-8');}
function stat_card($label,$value,$note,$tone=''){echo '<article class="stat-card"><span>'.e($label).'</span><strong class="'.e($tone).'">'.e($value).'</strong><small>'.e($note).'</small></article>';}
function table_empty($cols,$message='Datos pendientes de integrar desde el backend.'){echo '<tr><td colspan="'.(int)$cols.'" class="empty">'.$message.'</td></tr>';}
?>

<?php require_once __DIR__.'/layout.php'; hotel_start('Panel','panel'); ?>

<section class="stats-grid">
<?php stat_card('Habitaciones registradas','—','Inventario'); stat_card('Reservas activas','—','En curso','tone-teal'); stat_card('Huéspedes','—','Registros'); stat_card('Pendientes de limpieza','—','Requieren atención','tone-orange'); ?>
</section>
<section class="panel"><div class="panel-heading"><div><h2>Resumen del hotel</h2><p>Indicadores principales del sistema.</p></div><span class="tag">Vista general</span></div>
<div class="empty-state"><div class="empty-symbol">▦</div><b>Panel listo para integrar</b><p>El backend puede suministrar indicadores, alertas y actividad reciente.</p></div></section>
<section class="panel"><div class="panel-heading"><div><h2>Actividad reciente</h2><p>Últimos eventos del sistema.</p></div></div><div class="table-wrap"><table><thead><tr><th>Evento</th><th>Usuario</th><th>Fecha</th><th>Estado</th></tr></thead><tbody><?php table_empty(4); ?></tbody></table></div></section>

<?php hotel_end(); ?>
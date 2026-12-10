<?php
class HotelModel {
    private $conexion;

    public function __construct($conexion) {
        $this->conexion = $conexion;
    }

    public function obtenerHabitacionesDisponibles() {
        $sql = "BEGIN gestion_hotelera.mostrar_habitacion_disp(:salida); END;";
        $stmt = oci_parse($this->conexion, $sql);
        $cursor = oci_new_cursor($this->conexion);

        // Vinculamos el cursor de salida al parámetro de la función PL/SQL
        oci_bind_by_name($stmt, ':salida', $cursor, -1, OCI_B_CURSOR);

        if (!oci_execute($stmt) || !oci_execute($cursor)) {
            $e = oci_error($stmt) ?: oci_error($cursor);
            oci_free_statement($stmt);
            oci_free_statement($cursor);
            return [
                "ok" => false,
                "error" => "Error en Oracle: " . $e['message']
            ];
        }

        $habitaciones = [];
        $total = 0;

        // Recorremos el cursor para obtener los resultados
        while($fila = oci_fetch_assoc($cursor)) {
            $habitaciones[] = $fila;
            $total += (float) $fila['TARIFA'];
        }

        oci_free_statement($stmt);
        oci_free_statement($cursor);

        return [
            "ok" => true,
            "data" => $habitaciones,
            "total" => $total
        ];
    }

    public function obtenerNoMolestar(): array {
        $sql = "BEGIN gestion_hotelera.mostrar_no_molestar(:salida); END;";
        $stmt = oci_parse($this->conexion, $sql);
        $cursor = oci_new_cursor($this->conexion);

        oci_bind_by_name($stmt, ':salida', $cursor, -1, OCI_B_CURSOR);

        if (!oci_execute($stmt) || !oci_execute($cursor)) {
            $e = oci_error($stmt) ?: oci_error($cursor);
            oci_free_statement($stmt);
            oci_free_statement($cursor);
            return [
                "ok" => false,
                "error" => "Error en Oracle: " . $e['message']
            ];
        }

        $registros = [];

        while ($fila = oci_fetch_assoc($cursor)) {
            $registros[] = $fila;
        }

        oci_free_statement($stmt);
        oci_free_statement($cursor);

        return [
            "ok" => true,
            "data" => $registros
        ];
    }

    public function calcularTotalServicios(int $reservaId): array {
        $total = 0;
        $sql = "BEGIN gestion_hotelera.calcular_total_servicios(:reserva_id, :total); END;";
        $stmt = oci_parse($this->conexion, $sql);

        oci_bind_by_name($stmt, ':reserva_id', $reservaId);
        oci_bind_by_name($stmt, ':total', $total, 32);

        if (!oci_execute($stmt)) {
            $e = oci_error($stmt);
            oci_free_statement($stmt);
            return [
                "ok" => false,
                "error" => "Error en Oracle: " . $e['message']
            ];
        }

        oci_free_statement($stmt);

        return [
            "ok" => true,
            "reserva_id" => $reservaId,
            "total_servicios" => (float) $total
        ];
    }
}
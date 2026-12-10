document.addEventListener('DOMContentLoaded', function() {
    const btnCargar = document.getElementById('btnCargarHabitaciones');
    const contenedor = document.getElementById('resultadoHabitaciones');

    async function cargarHabitaciones() {
        contenedor.innerHTML = '<p>Cargando habitaciones...</p>';

        try {
            const response = await fetch('controllers/HotelController.php?accion=habitaciones_disponibles');
            const data = await response.json();

            if (data.ok) {
                if (data.data.length === 0) {
                    contenedor.innerHTML = '<p>No se encontraron habitaciones disponibles.</p>';
                    return;
                }

                let filas = '';

                for (const habitacion of data.data) {
                    filas += `
                        <tr>
                            <td>#${habitacion.NUMERO_HABITACION}</td>
                            <td>${habitacion.TIPO_HABITACION}</td>
                            <td>${habitacion.CAPACIDAD} personas</td>
                            <td>$${parseFloat(habitacion.TARIFA).toFixed(2)}</td>
                        </tr>
                    `;
                }

                contenedor.innerHTML = `
                    <table border="1" cellpadding="6" style="border-collapse: collapse; width: 100%;">
                        <thead>
                            <tr>
                                <th>Habitación</th>
                                <th>Tipo</th>
                                <th>Capacidad</th>
                                <th>Tarifa</th>
                            </tr>
                        </thead>
                        <tbody>${filas}</tbody>
                    </table>
                    <p style="margin-top: 10px;"><strong>Ingresos potenciales: $${parseFloat(data.total).toFixed(2)}</strong></p>
                `;
            } else {
                contenedor.innerHTML = `<p style="color: red;">${data.error}</p>`;
            }
        } catch (error) {
            contenedor.innerHTML = `<p style="color: red;">Error de red: ${error.message}</p>`;
        }
    }

    cargarHabitaciones();
    btnCargar.addEventListener('click', cargarHabitaciones);
});

document.addEventListener("DOMContentLoaded", function () {

    console.log("Formulario de compra cargado correctamente.");

    // Obtener el formulario
    const formulario = document.querySelector("#formularioCompra");

    // Obtener los campos
    const nombre = document.querySelector("#nombrecompleto");
    const correo = document.querySelector("#correo");
    const telefono = document.querySelector("#telefono");
    const lada = document.querySelector("#lada");
    const direccion = document.querySelector("#direccion");
    const codigoPostal = document.querySelector("#codigoPostal");

    // Obtener el contenedor de alertas
    const alerta = document.querySelector("#alertaCorrecta");

    // Verificar que exista el formulario
    if (!formulario) {
        console.error("No se encontró el formulario de compra.");
        return;
    }

    // Validar al enviar el formulario
    formulario.addEventListener("submit", function (event) {

        event.preventDefault();

        // Obtener los valores sin espacios al inicio ni al final
        const valorNombre = nombre.value.trim();
        const valorCorreo = correo.value.trim();
        const valorTelefono = telefono.value.trim();
        const valorDireccion = direccion.value.trim();
        const valorCodigoPostal = codigoPostal.value.trim();

        // Limpiar alerta anterior
        alerta.innerHTML = "";

        // VALIDACIÓN 1: CAMPOS VACÍOS
        if (
            valorNombre === "" ||
            valorCorreo === "" ||
            valorTelefono === "" ||
            valorDireccion === "" ||
            valorCodigoPostal === ""
        ) {
            mostrarAlerta(
                "Por favor, completa todos los campos de entrega.",
                "error"
            );
            return;
        }

        // VALIDACIÓN 2: NOMBRE
        const expresionNombre = /^[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ\s'-]+$/;

        if (!expresionNombre.test(valorNombre)) {
            mostrarAlerta(
                "El nombre solo debe contener letras y espacios.",
                "error"
            );
            nombre.focus();
            return;
        }

        // VALIDACIÓN 3: CORREO
        const expresionCorreo = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/;

        if (!expresionCorreo.test(valorCorreo)) {
            mostrarAlerta(
                "Por favor, ingresa un correo electrónico válido.",
                "error"
            );
            correo.focus();
            return;
        }

        // VALIDACIÓN 4: TELÉFONO
        if (!/^\d{10}$/.test(valorTelefono)) {
            mostrarAlerta(
                "El teléfono debe contener exactamente 10 dígitos.",
                "error"
            );
            telefono.focus();
            return;
        }

        // VALIDACIÓN 5: DIRECCIÓN
        if (valorDireccion.length < 5) {
            mostrarAlerta(
                "Por favor, ingresa una dirección de entrega válida.",
                "error"
            );
            direccion.focus();
            return;
        }

        // VALIDACIÓN 6: CÓDIGO POSTAL
        if (!/^\d{5}$/.test(valorCodigoPostal)) {
            mostrarAlerta(
                "El código postal debe contener exactamente 5 dígitos.",
                "error"
            );
            codigoPostal.focus();
            return;
        }

        // VALIDACIÓN 7: MÉTODO DE PAGO
        const metodoSeleccionado = document.querySelector(
            'input[name="metodoPago"]:checked'
        );

        if (!metodoSeleccionado) {
            mostrarAlerta(
                "Selecciona un método de pago para continuar.",
                "error"
            );
            return;
        }

        // SI TODAS LAS VALIDACIONES SON CORRECTAS
        mostrarAlerta(
            "¡Tus datos de entrega son correctos! El método seleccionado es: " +
            obtenerNombreMetodo(metodoSeleccionado.value) + ".",
            "info"
        );

        console.log("Datos de entrega validados correctamente.");

    });

    // FUNCIÓN PARA MOSTRAR ALERTAS
    function mostrarAlerta(mensaje, tipo) {

        if (!alerta) {
            console.error("No se encontró el contenedor de alertas.");
            return;
        }

        let claseAlerta = "alert-warning";

        if (tipo === "info") {
            claseAlerta = "alert-success";
        }

        alerta.innerHTML = `
            <div class="alert ${claseAlerta} d-flex align-items-center justify-content-between"
                 role="alert">

                <strong>${mensaje}</strong>

                <button
                    type="button"
                    class="btn-close"
                    aria-label="Cerrar"
                    id="cerrarAlerta">
                </button>

            </div>
        `;

        // Permitir cerrar la alerta
        const botonCerrar = document.querySelector("#cerrarAlerta");

        botonCerrar.addEventListener("click", function () {
            alerta.innerHTML = "";
        });
    }

    // FUNCIÓN PARA MOSTRAR EL NOMBRE DEL MÉTODO DE PAGO
    function obtenerNombreMetodo(metodo) {

        if (metodo === "tarjeta") {
            return "Tarjeta";
        }

        if (metodo === "transferencia") {
            return "Transferencia";
        }

        return "Otro método";
    }

});

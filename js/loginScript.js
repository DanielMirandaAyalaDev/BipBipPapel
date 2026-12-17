document.addEventListener('DOMContentLoaded', function () {

    // Solo para pruebas locales. Estas cuentas son visibles en el navegador.
    const usuariosPrueba = [
        { correo: "admin@bbp.com", password: "Admin123", rol: "admin" },
        { correo: "cliente@bbp.com", password: "Cliente123", rol: "cliente" }
    ];

    const formulario = document.querySelector("#formularioLogin");

    window.addEventListener("pageshow", () => {
        formulario.querySelector('button[type="submit"]').disabled = false;
    });

    formulario.addEventListener("submit", function (e) {

        e.preventDefault();

        // Obtener los datos del formulario
        const email = document.querySelector("#IniciarSesion").value.trim();
        const password = document.querySelector("#passwordLogin").value;

        // Llamar a la función de validación
        validarLogin(email, password);

    });


    // NUEVO: Mostrar / ocultar la contraseña con el ojito
    const botonVer = document.querySelector("#verPassword");
    const campoPassword = document.querySelector("#passwordLogin");

    botonVer.addEventListener("click", function () {

        const icono = botonVer.querySelector("i");

        if (campoPassword.type === "password") {

            campoPassword.type = "text";
            icono.className = "ti ti-eye";
            botonVer.setAttribute("aria-label", "Ocultar contraseña");

        } else {

            campoPassword.type = "password";
            icono.className = "ti ti-eye-off";
            botonVer.setAttribute("aria-label", "Mostrar contraseña");

        }

    });


    // Función para validar el inicio de sesión
    function validarLogin(email, password) {

        // Validar campos vacíos
        if (email === "" || password === "") {

            mostrarAlerta("Por favor, completa los campos del formulario.", "error");
            return;

        }

        // Validar correo electrónico
        if (!email.includes("@") || !email.includes(".")) {

            mostrarAlerta("Ingresa un correo electrónico válido.", "error");
            return;

        }

        // Validar contraseña
        if (password.length > 15) {

            mostrarAlerta("La contraseña no debe superar los 15 caracteres.", "error");
            return;

        }

        // Buscar una cuenta que coincida con ambos datos.
        const usuario = usuariosPrueba.find(cuenta =>
            cuenta.correo === email.toLowerCase() && cuenta.password === password
        );

        if (!usuario) {
            mostrarAlerta("Correo o contraseña incorrectos.", "error");
            return;
        }

        // El archivo sesion.js se comparte entre todas las páginas.
        try {
            window.sesionBBP.iniciar(usuario.rol, document.querySelector("#acordarme").checked);
        } catch (error) {
            mostrarAlerta("Revisa que sesion.js esté cargado y el almacenamiento esté habilitado.", "error");
            return;
        }

        // Las dos páginas están en la misma carpeta que login.html.
        const destino = usuario.rol === "admin"
            ? "./Administrador.html"
            : "./productos.html";

        mostrarAlerta("Inicio de sesión correcto.", "info");
        formulario.querySelector('button[type="submit"]').disabled = true;
        formulario.reset();
        setTimeout(() => { window.location.href = destino; }, 1500);
    }

    // Función para mostrar mensajes
    function mostrarAlerta(mensaje, tipo) {

        const contenedor = document.querySelector("#contenedorAlertas");

        if (tipo === "info") {

            contenedor.innerHTML = `
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <strong>${mensaje}</strong>
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar"></button>
                </div>
            `;

        } else if (tipo === "error") {

            contenedor.innerHTML = `
                <div class="alert alert-warning alert-dismissible fade show" role="alert">
                    <strong>${mensaje}</strong>
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar"></button>
                </div>
            `;

        }

    }

});

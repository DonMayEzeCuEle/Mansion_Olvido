// 1. Detectar al jugador (asumiendo que tu jugador se llama obj_player)
var distancia = distance_to_object(objPlayer);

// Si está cerca (menos de 32 pixeles) y presiona "E"
if (distancia < 32 && keyboard_check_pressed(ord("E"))) {
    interactuando = !interactuando; // Alternar entre abrir/cerrar
    keyboard_string = "";           // Limpiar el buffer del teclado al abrir
    texto_usuario = "";             // Limpiar el texto visible
    mensaje_error = "";
}

// Si el jugador se aleja, cerrar el menú automáticamente
if (distancia > 32) {
    interactuando = false;
}

// 2. Lógica del Acertijo (Solo si está interactuando y no lo ha resuelto)
if (interactuando && !resuelto) {
    // Limitar la longitud del texto (máximo 15 caracteres)
    if (string_length(keyboard_string) > 15) {
        keyboard_string = string_copy(keyboard_string, 1, 15);
    }
    texto_usuario = keyboard_string; // Guardar lo que escribe el jugador
    
    // Comprobar respuesta al presionar ENTER
    if (keyboard_check_pressed(vk_enter)) {
        if (string_lower(texto_usuario) == "olvido") {
            // ¡ACERTASTE!
            resuelto = true;
            show_message("¡La puerta se ha abierto!"); // Mensaje simple de sistema
            room_goto(rm_entrada); // CAMBIA "rm_entrada" POR EL NOMBRE DE TU SALA SIGUIENTE
        } else {
            // FALLASTE
            mensaje_error = "La puerta no se inmuta. Esa no es la palabra.";
            keyboard_string = ""; // Borrar texto para reintentar
            texto_usuario = "";
            temporizador_error = 60; // Mostrar error por 60 frames (1 segundo aprox)
        }
    }
}

// Contador para borrar el mensaje de error
if (temporizador_error > 0) {
    temporizador_error -= 1;
    if (temporizador_error <= 0) mensaje_error = "";
}
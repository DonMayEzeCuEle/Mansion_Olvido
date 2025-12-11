// Texto del acertijo (usamos \n para saltos de línea)
texto_acertijo = "Para entrar donde los recuerdos mueren,\nno necesitas una llave que se sostenga,\nsino una palabra que se libere.\n\nSusurra la esencia de esta casa,\ny te abriré mis puertas.";

// Variables de estado
interactuando = false; // ¿Está el jugador leyendo el cartel?
texto_usuario = "";    // Lo que el jugador escribe
resuelto = false;      // ¿Ya adivinó la palabra?
mensaje_error = "";    // Para mostrar si falla
temporizador_error = 0; // Para borrar el mensaje de error después de un tiempo
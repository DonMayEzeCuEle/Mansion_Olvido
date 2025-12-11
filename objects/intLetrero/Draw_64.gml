// 1. Calculamos la distancia (Usando el nombre correcto: objPlayer)
var distancia = distance_to_object(objPlayer); // <--- AQUÍ ESTÁ EL CAMBIO
var rango = 32; 

var centro_x = display_get_gui_width() / 2;
var centro_y = display_get_gui_height() / 2;

// --- LÓGICA DE DIBUJO ---

if (distancia < rango) {
    
    // CASO A: Aviso de "Presiona E"
    if (interactuando == false) {
        draw_set_halign(fa_center);
        draw_set_valign(fa_bottom); 
        draw_set_color(c_white);
        draw_set_alpha(1);
        
        draw_text(centro_x, display_get_gui_height() - 50, "[ Presiona 'E' para leer ]");
    }
    
    // CASO B: El Acertijo Abierto
    else {
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        
        // Fondo negro
        draw_set_color(c_black);
        draw_set_alpha(0.8);
        draw_rectangle(centro_x - 200, centro_y - 100, centro_x + 200, centro_y + 100, false);
        draw_set_alpha(1);
        
        // Texto del acertijo
        draw_set_color(c_white);
        draw_text(centro_x, centro_y - 50, texto_acertijo);
        
        // Entrada del usuario
        draw_set_color(c_yellow);
        draw_text(centro_x, centro_y + 20, "> " + texto_usuario + " <");
        draw_set_font(-1); 
        draw_text(centro_x, centro_y + 40, "(Escribe y presiona ENTER)");
        
        // Mensaje de error
        if (mensaje_error != "") {
            draw_set_color(c_red);
            draw_text(centro_x, centro_y + 70, mensaje_error);
        }
    }
}
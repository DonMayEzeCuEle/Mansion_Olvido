

if (keyboard_check(vk_right) && !place_meeting(x + velocidad, y, objPared)&& !place_meeting(x + velocidad, y, objPuertaGrande)){
	x += velocidad;
}

if (keyboard_check(vk_left) && !place_meeting(x - velocidad, y, objPared)&& !place_meeting(x - velocidad, y, objPuertaGrande)){
	x -= velocidad;
}

if (keyboard_check(vk_up) && !place_meeting(x, y - velocidad, objPared)&& !place_meeting(x, y - velocidad, objPuertaGrande)){
	y -= velocidad;
}

if (keyboard_check(vk_down) && !place_meeting(x, y + velocidad, objPared)&& !place_meeting(x, y + velocidad, objPuertaGrande)){
	y += velocidad;
}
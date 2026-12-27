/// @description Movimientos de sprites
if(global.damage) or audio_is_playing(sndIntro) exit;

if keyboard_check(vk_right) && place_free(x+1,y) && place_snapped(20, 20){ 
	direction = 0;
	speed = speedPlayer;
}

if keyboard_check(vk_left)&& place_free(x-1,y) && place_snapped(20, 20){
direction = 180;
speed = speedPlayer;
}

if keyboard_check(vk_up) && place_free(x,y-1) && place_snapped(20, 20){
direction = 90;
speed = speedPlayer;
}

if keyboard_check(vk_down) && place_free(x,y + 1) && place_snapped(20, 20){
direction = 270;
speed = speedPlayer;
}

// Verificar dirección y velocidad (cambio de sprite

if speed > 0{
image_speed = 1;
}else{
image_speed = 0;
image_index = 0;
}

switch(direction){
	case 0:
	sprite_index = sPlayerRight;
	break;
	
	case 90:
	sprite_index = sPlayerUp;
	break;
	
	case 180:
	sprite_index = sPlayerLeft;
	break;
	
	case 270:
	sprite_index = sPlayerDown;
	break;
}
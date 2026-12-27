/// @description Termina el powerUP

global.powerUp = false;
with(oEnemy){
	if(sprite_index == sScaredGhost)
	image_speed = 1;
}

alarm[1] = game_get_speed(gamespeed_fps) * 3;
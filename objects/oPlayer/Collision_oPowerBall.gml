/// @description Obtener powerUP
audio_play_sound(sndFruit,10, false);

alarm[0] = game_get_speed(gamespeed_fps) * 5;
global.points += 50;
global.powerUp = true;

with (oEnemy){
	sprite_index = sScaredGhost;
	enemySpeed  = 2;
	speed = 2;
}; 

with (other){
	instance_destroy();
}
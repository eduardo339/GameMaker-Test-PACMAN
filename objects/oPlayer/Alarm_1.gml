/// @description Finalizar el powerUp

if (global.powerUp) exit;
with(oEnemy){
	image_speed = 0;
	sprite_index = sGhost;
	image_index = col;
	speed = 4;
	enemySpeed = 4;
}
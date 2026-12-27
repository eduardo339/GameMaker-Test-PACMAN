/// @description colisión con enemigos y atacar

if (other.sprite_index == sScaredGhost){
	global.points +=200;
	audio_play_sound(sndEatGhost,10, false);
	
	with(other){
		x = xstart;
		y = ystart;
		enemySpeed = 4;
		speed = enemySpeed;
		sprite_index = sGhost;
		image_index = col;
	}
}else {
	if(global.damage == false){
		audio_stop_all();
		audio_play_sound(sndDeath,10, false);
		
		speed = 0;
		global.lifes -=1;
		sprite_index = sPlayerDead;
		image_speed = 1;
		global.damage = true;
	}
}
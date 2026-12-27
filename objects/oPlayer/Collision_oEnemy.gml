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
	if(global.damage == false && x = other.x || y = other.y){
		audio_stop_all();
		audio_play_sound(sndDeath,10, false);
		
		// reiniciar velocidad del nivel
		game_set_speed(55, gamespeed_fps);
		oControl.alarm[1] = game_get_speed(gamespeed_fps) * 15;
		
		speed = 0;
		global.lifes -=1;
		sprite_index = sPlayerDead;
		image_speed = 1;
		global.damage = true;
		
		with(oBonus){
			instance_destroy();
		};
	}
}
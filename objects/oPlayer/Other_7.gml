/// @description reinicia despues de morir

if (sprite_index == sPlayerDead){
	direction = 0;
	image_speed = 0;
	x = xstart;
	y= ystart;
	sprite_index = sPlayerRight;
	image_index = 0;
	global.damage = false;
	
	audio_play_sound(sndIntro,10,false);
	instance_deactivate_object(oEnemy);
}
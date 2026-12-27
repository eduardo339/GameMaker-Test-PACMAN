/// @description Iniciar todos los objetos y manterner puntos y vidas

if(room == rLevel1) exit;

audio_play_sound(sndIntro,10,false);
instance_deactivate_object(oEnemy);

global.damage = false;
global.powerUp = false;
global.bonusItem = false;

alarm[0] = game_get_speed(gamespeed_fps) * 10;
alarm[1] = game_get_speed(gamespeed_fps) * 20
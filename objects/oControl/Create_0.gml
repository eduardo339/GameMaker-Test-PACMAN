/// @description variables y controles del juego
instance_deactivate_object(oEnemy);
audio_play_sound(sndIntro,10, false);

global.points = 0;
global.lifes = 3;
global.powerUp = false;
global.bonusItem = false;
global.damage = false;

alarm[0] = game_get_speed(gamespeed_fps)*10; // crear el bono en cada nivel
alarm[1] = game_get_speed(gamespeed_fps)*40; // cambiar la velocidad del nivel

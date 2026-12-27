/// @description cambiar la velocidad del nivel

if(game_get_speed(gamespeed_fps) >= 90) exit;

game_set_speed(game_get_speed(gamespeed_fps) + 15, gamespeed_fps);
alarm[1]  = game_get_speed(gamespeed_fps)*20;
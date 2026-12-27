/// @description Crear el bonus
if(global.lifes == 0) exit;

instance_create_layer(oPlayer.xstart,oPlayer.ystart,"ly_top",oBonus);
alarm[0] = game_get_speed(gamespeed_fps)*30;
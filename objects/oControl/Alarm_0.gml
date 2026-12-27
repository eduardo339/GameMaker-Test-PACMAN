/// @description Crear el bonus

instance_create_layer(oPlayer.xstart,oPlayer.ystart,"ly_top",oBonus);
alarm[0] = game_get_speed(gamespeed_fps)*30;
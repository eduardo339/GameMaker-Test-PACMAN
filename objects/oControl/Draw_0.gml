/// @description dibujar el tablero

//dibujar puntos
draw_set_colour(c_white);
draw_set_halign(fa_left);
draw_set_font(RetroPixel);
draw_text(20,10, "SCORE:" + string(global.points));

//dibujar vidas
draw_text((room_width/4) + 5,10,"LIFES: ");
for(var i = 0; i < global.lifes; i++){
	draw_sprite_stretched(sPlayerRight,2, ((room_width/4)+string_width("LIFES: ")+(i*26)), 12, 25, 25);
}

// dibuJar Inicio
if(audio_is_playing(sndIntro)){
	draw_set_colour(c_yellow);
	draw_set_halign(fa_center);
	draw_set_valign(fa_top);
	draw_set_font(ReadyText);
	draw_text(room_width/2,room_height/2,"Ready!")
}

// dibujar bonus
if(global.bonusItem){
	draw_sprite(sCherry,0,room_width-40,0);
}

// Dibujar game over

if(global.lifes == 0){
	draw_set_colour(c_yellow);
	draw_set_halign(fa_center);
	draw_set_valign(fa_top);
	draw_set_font(GameOver);
	draw_text(room_width/2,room_height/2,"GAME OVER");
}
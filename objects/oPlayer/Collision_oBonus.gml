/// @description Evento de colision con el bonus

global.points += 500;
global.bonusItem = true;

audio_play_sound(sndFruit, 10, false);

with(other){
	instance_destroy();
}
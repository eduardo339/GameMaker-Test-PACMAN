/// @description control del nivel

#region //Activar enemigos
if!(audio_is_playing(sndIntro)){
	instance_activate_object(oEnemy);
}
#endregion

#region// Reiniciar al terminar vidas
if(global.lifes == 0){
	with(oEnemy){
	instance_destroy();
	};
	
	with(oPlayer){
	instance_destroy();
	};
	
	with(oBall){
	instance_destroy();
	};
	
	with(oPowerBall){
	instance_destroy();
	};
	
	with(oBonus){
	instance_destroy();
	};
}
#endregion

// Siguiente nivel o fin de la partida

if(instance_number(oBall) == 0 and instance_number(oPowerBall) == 0  && global.lifes != 0){
	if(room_next(room) != -1){
		audio_stop_all();
		room_goto_next();
	}else{
		audio_stop_all();
		room_goto(rGameOver);
		instance_destroy();
	}
}
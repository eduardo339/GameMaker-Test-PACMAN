/// @description Inteligencia del enemigo
// REiniciar enemigo si se puerde una vida
if(global.damage){
	speed = 0;
	vspeed = 0;
	hspeed = 0;
	visible = false;
	
	x = xstart;
	y = ystart;
	exit;
}else{
	visible = true;
}

if place_snapped(40,40){
	if hspeed == 0{
		if random(3) < 1 && place_free(x-1, y){ // Izquierda
			hspeed = -enemySpeed;
			vspeed = 0;
		}
		if random(3) < 1 && place_free(x+1, y){ //Derecha
			hspeed = enemySpeed;
			vspeed = 0;
		}
	}else{
		if random(3) < 1 && place_free(x, y-1){ //Arriba
			hspeed = 0;
			vspeed = -enemySpeed;
		}
		if random(3) < 1 && place_free(x, y+1){ // Abajo
			hspeed = 0;
			vspeed = enemySpeed;
		}
	}
}
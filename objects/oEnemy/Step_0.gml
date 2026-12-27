/// @description Inteligencia del enemigo

if place_snapped(40,40){
	if hspeed == 0{
		if random(3) < 1 && place_free(x-1, y){
			hspeed = -enemySpeed;
			vspeed = 0;
		}
		if random(3) < 1 && place_free(x+1, y){
			hspeed = enemySpeed;
			vspeed = 0;
		}
	}
}
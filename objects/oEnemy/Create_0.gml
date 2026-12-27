/// @description Iniciar el Sprite del enemigo
randomise();
sprite_index = sGhost;
image_index = 0;

// iniciar movimiento aleatorio
enemySpeed = 4;
direction = choose(0, 90, 180, 270);
motion_set(direction, enemySpeed);
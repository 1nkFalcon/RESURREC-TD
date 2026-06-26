wheelRotation += wheelSpeed;
wheelBaseSpeed += 0.001
wheelSpeed -= 0.02;

obj_ex.evilProgress += abs(wheelSpeed) / 40000;

if global.interactionLayer == InteractionLayers.Game && mouse_check_button_pressed(mb_left) && point_distance(wheelx,wheely,mouse_x,mouse_y) < 128 {
	wheelSpeed = max(-wheelBaseSpeed,wheelSpeed);
}

while basicCooldown <= 0 {
	spawn_enemy(obj_enemy_a);
	basicCooldown += 60;
}
while tankCooldown <= 0 {
	spawn_enemy(obj_enemy_b);
	tankCooldown += 300;
}
while summonerCooldown <= 0 {
	spawn_enemy(obj_enemy_c);
	summonerCooldown += 600;
}

enemyHealth = 1+sqr(healthLevel-1)/8
enemySpeed = 1+sqr(speedLevel-1)/8

basicCooldown -= sqrt(basicLevel) * ((spawnBoost > 0) ? 4 : 1)
tankCooldown -= sqrt(tankLevel) * ((spawnBoost > 0) ? 4 : 1)
summonerCooldown -= sqrt(summonerLevel) * ((spawnBoost > 0) ? 4 : 1)

spawnBoost --;
spawnBoost = max(0,spawnBoost);
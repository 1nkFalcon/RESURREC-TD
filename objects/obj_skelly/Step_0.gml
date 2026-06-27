if obj_controller.gainEvilSpeed {
	wheelRotation += wheelSpeed;
	wheelSpeed -= 0.02;
}
if obj_controller.gainEvilPower {
	wheelBaseSpeed += 0.0005
	obj_game.evilProgress += abs(wheelSpeed) / 40000;
}

if global.interactionLayer == InteractionLayers.Game && mouse_check_button_pressed(mb_left) && point_distance(wheelx,wheely,mouse_x,mouse_y) < 128 {
	wheelSpeed = max(-wheelBaseSpeed,wheelSpeed);
}

while basicCooldown <= 0 {
	spawn_enemies(obj_enemy_a,3,32);
	basicCooldown += 300;
}
while tankCooldown <= 0 {
	spawn_enemies(obj_enemy_b,2,32);
	tankCooldown += 700;
}
while swarmerCooldown <= 0 {
	spawn_enemies(obj_enemy_d,5,32);
	swarmerCooldown += 400;
}

while bossCooldown <= 0 {
	spawn_enemy(obj_enemy_c);
	bossCooldown += 7200;
}

enemyHealth = 1+sqr(healthLevel-1)/8
enemySpeed = 1+sqr(speedLevel-1)/8

if obj_controller.enemiesMove {
	basicCooldown -= sqrt(basicLevel) * ((spawnBoost > 0) ? 4 : 1)
	tankCooldown -= sqrt(tankLevel) * ((spawnBoost > 0) ? 4 : 1)
	swarmerCooldown -= sqrt(swarmerLevel) * ((spawnBoost > 0) ? 4 : 1)
	bossCooldown --;

	spawnBoost --;
	spawnBoost = max(0,spawnBoost);
}
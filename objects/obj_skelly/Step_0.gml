if obj_helper.gainEvilSpeed {
	wheelRotation += wheelSpeed;
	wheelSpeed -= 0.02;
}
if obj_helper.gainEvilPower {
	wheelBaseSpeed += 0.001
	obj_game.evilProgress += abs(wheelSpeed) / 40000;
}

if global.interactionLayer == InteractionLayers.Game && mouse_check_button_pressed(mb_left) && point_distance(wheelx,wheely,mouse_x,mouse_y) < 128 {
	wheelSpeed = max(-wheelBaseSpeed,wheelSpeed);
}

while basicCooldown <= 0 {
	spawn_enemies(obj_enemy_a,3,32);
	basicCooldown += 600;
}
while tankCooldown <= 0 {
	spawn_enemies(obj_enemy_a,2,32);
	tankCooldown += 1200;
}
while swarmerCooldown <= 0 {
	spawn_enemies(obj_enemy_d,5,32);
	swarmerCooldown += 500;
}

enemyHealth = 1+sqr(healthLevel-1)/8
enemySpeed = 1+sqr(speedLevel-1)/8

if obj_helper.enemiesMove {
	basicCooldown -= sqrt(basicLevel) * ((spawnBoost > 0) ? 4 : 1)
	tankCooldown -= sqrt(tankLevel) * ((spawnBoost > 0) ? 4 : 1)
	swarmerCooldown -= sqrt(swarmerLevel) * ((spawnBoost > 0) ? 4 : 1)

	spawnBoost --;
	spawnBoost = max(0,spawnBoost);
}
// Inherit the parent event
event_inherited();

wheelBaseSpeed = 0.5;
wheelRotation = 0;
wheelSpeed = 0;

wheelx = x + 128;
wheely = y - 64;

speedLevel = 1;
healthLevel = 1;
basicLevel = 1;
tankLevel = 0;
summonerLevel = 0;

basicCooldown = 0;
tankCooldown = 1;
summonerCooldown = 1;

spawnBoost = 0;

enemySpeed = 1;
enemyHealth = 1;

function spawn_enemy(_type) {
	instance_create_depth(0,0,0,_type)
}
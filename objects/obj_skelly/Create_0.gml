// Inherit the parent event
event_inherited();

wheelBaseSpeed = 0.5;
wheelRotation = 0;
wheelSpeed = 0;

wheelx = x - 64;
wheely = y - 128;

speedLevel = 1;
healthLevel = 1;
basicLevel = 1;
tankLevel = 0;
swarmerLevel = 0;

basicCooldown = 0;
tankCooldown = 1;
swarmerCooldown = 1;

bossCooldown = 7200;

spawnBoost = 0;

enemySpeed = 1;
enemyHealth = 1;

function spawn_enemy(_type,_offset = 0) {
	with instance_create_depth(0,0,0,_type) {
		path_position += _offset / path_get_length(path_index)
	}
}

function spawn_enemies(_type,_count,_offset) {
	for (var _i = 0; _i < _count; _i ++) {
		spawn_enemy(_type,_i*_offset);
	}
}
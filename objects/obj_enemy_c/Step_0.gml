// Inherit the parent event
event_inherited();

if cooldown <= 0 {
	var _pathPosition = path_position
	with instance_create_depth(0,0,0,obj_enemy_d) {
		path_position = _pathPosition;
		dropsOrb = false;
		generatesPower = false;
	}
	cooldown = 120;
}

cooldown --;
// Inherit the parent event
event_inherited();

if cooldown <= 0 {
	instance_create_depth(0,0,0,obj_enemy_d).path_position = path_position;
	cooldown = 120;
}

cooldown --;
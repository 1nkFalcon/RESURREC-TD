// Inherit the parent event
event_inherited();

maxCooldown = 300;

damageRadius = 4;

attackFunction = function() {
	if array_length(enemiesInRange) <= 0 return;
	if obj_ex.energy_modify(-5) {
		image_blend = c_white;
		var _target = random_choice(enemiesInRange);
		with instance_create_depth(anchorx,anchory,depth,obj_spear) {
			target = _target;
		}
	} else {
		image_blend = c_gray;
	}
}

range = 12;
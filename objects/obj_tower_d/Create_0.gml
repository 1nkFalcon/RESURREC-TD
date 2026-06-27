// Inherit the parent event
event_inherited();

maxCooldown = 300;

damageRadius = 4;

attackFunction = function() {
	if array_length(enemiesInRange) <= 0 return;
	if obj_game.energy_modify((boostDuration > 0) ? -6 : -3) {
		image_blend = c_white;
		var _target = random_choice(enemiesInRange);
		with instance_create_depth(anchorx,anchory,depth,obj_spear) {
			target = _target;
		}
		audio_play_sound(snd_tower_d_a,0,false,,,PITCH);
	} else {
		image_blend = c_gray;
	}
}

range = 12;
// Inherit the parent event
event_inherited();

maxCooldown = 600;

damageRadius = 4;

attackFunction = function() {
	if array_length(enemiesInRange) <= 0 return;
	if obj_ex.energy_modify(-5) {
		image_blend = c_white;
		var _holeTiles = [];
		var _radius = damageRadius;
		with enemiesInRange[0] {
			_holeTiles = find_tiles_radius(round(tilex),round(tiley),_radius);
		}
		for (var _i = 0; _i < array_length(_holeTiles); _i++) {
			var _tile = _holeTiles[_i];
			with instance_create_depth(0,0,0,obj_hole) {
				x = _tile.x;
				y = _tile.y;
				depth = _tile.depth - 1;
			}
		}
	} else {
		image_blend = c_gray;
	}
}

range = 12;
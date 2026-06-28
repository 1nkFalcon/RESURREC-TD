// Inherit the parent event
event_inherited();

maxCooldown = 600;

damageRadius = 4;

attackFunction = function() {
	if array_length(enemiesInRange) <= 0 return;
	if obj_game.energy_modify(-2) {
		image_blend = c_white;
		var _holeTiles = [];
		var _radius = damageRadius;
		var _selection = random_choice(enemiesInRange);
		/*
		with enemiesInRange[_selection] {
			_holeTiles = find_tiles_radius(round(tilex),round(tiley),_radius);
		}
		for (var _i = 0; _i < array_length(_holeTiles); _i++) {
			var _tile = _holeTiles[_i];
			if _tile.tileType == 1 {
				with instance_create_depth(0,0,0,obj_hole) {
					x = _tile.x;
					y = _tile.y;
					depth = _tile.depth - 1;
				}
			}
		}*/
		
		var _tilex = round(_selection.tilex);
		var _tiley = round(_selection.tiley)-1;
		var _tileTarget = noone;
		while !instance_exists(_tileTarget) {
			_tiley ++;
			_tileTarget = get_block_tile(_tilex,_tiley)
			
			if _tiley - _selection.tiley >= 4 {
				break;
			}
		}
		
		if instance_exists(_tileTarget) {
			var _startx = x;
			var _starty = y;
			var _startDepth = depth;
			with instance_create_depth(_startx,_starty,0,obj_tower_c_projectile) {
				startx = _startx;
				starty = _starty;
				
				endx = _tileTarget.x;
				endy = _tileTarget.y;
				
				targetTilex = _tileTarget.tilex;
				targetTiley = _tileTarget.tiley;
				
				startDepth = _startDepth;
				endDepth = _tileTarget.depth;
			}
			
			audio_play_sound(snd_tower_c,0,false,,,PITCH);
		}
	} else {
		image_blend = c_gray;
	}
}

range = 12;
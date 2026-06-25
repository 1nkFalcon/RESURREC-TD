if array_length(obj_ex.pathElevationChanges) > elevationIndex {
	if obj_ex.pathElevationChanges[elevationIndex][0] <= path_position {
		elevation = obj_ex.pathElevationChanges[elevationIndex][1];
		elevationIndex++;
	}
}

tilex = x / global.TileWidth + 0.5;
tiley = (y + elevation) / global.TileLength + 0.5;

//var _tile = get_block_tile(tilex,tiley);
//if instance_exists(_tile) _tile.image_blend = c_blue;

if step % 30 == 0 {
	
}

step++;
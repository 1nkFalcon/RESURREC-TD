anchorx = x;
anchory = y - 16;

if array_length(obj_ex.pathElevationChanges) > elevationIndex {
	if obj_ex.pathElevationChanges[elevationIndex][0] <= path_position {
		elevation = obj_ex.pathElevationChanges[elevationIndex][1];
		elevationIndex++;
	}
}

if array_length(obj_ex.pathDepthChanges) > depthIndex {
	if obj_ex.pathDepthChanges[depthIndex][0] <= path_position {
		depth = obj_ex.pathDepthChanges[depthIndex][1];
		depthIndex++;
	}
}

tilex = x / global.TileWidth + 0.5;
tiley = (y + elevation) / global.TileLength + 0.5;

if !slowed && place_meeting(x,y,obj_hole) {
	path_speed /= 2;
	slowed = true;
}
if slowed && !place_meeting(x,y,obj_hole) {
	path_speed *= 2;
	slowed = false;
}

//var _tile = get_block_tile(tilex,tiley);
//if instance_exists(_tile) _tile.image_blend = c_blue;

image_blend = make_color_hsv(0,0,100+155*hp/maxHp);

if hp <= 0 {
	instance_create_depth(x,y,depth,obj_drop);
	instance_destroy();
}

step++;
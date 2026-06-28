anchorx = x;
anchory = y - 16;

if array_length(global.PathElevationChanges) > elevationIndex {
	if global.PathElevationChanges[elevationIndex][0] <= path_position {
		elevation = global.PathElevationChanges[elevationIndex][1];
		elevationIndex++;
	}
}

if array_length(global.PathDepthChanges) > depthIndex {
	if global.PathDepthChanges[depthIndex][0] <= path_position {
		depth = global.PathDepthChanges[depthIndex][1];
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

var _vulnerable = vulnerableDuration > 0

if _vulnerable {
	image_blend = merge_color(image_blend,0xFF0000,0.5);
}

if _vulnerable && !vulnerable {
	image_speed *= 4;
	path_speed *= 0.75;
	damageModifier = 1.5;
}
if !_vulnerable && vulnerable {
	image_speed /= 4;
	path_speed /= 0.75;
	damageModifier = 1;
}

vulnerable = _vulnerable;

if hp <= 0 {
	if dropsOrb instance_create_depth(x,y,depth,obj_drop);
	instance_destroy();
}

var _stopped = !obj_controller.enemiesMove
if _stopped && !stopped {
	oldSpeed = path_speed;
	path_speed = 0;
} else if !_stopped && stopped {
	path_speed = oldSpeed;
}

if path_position >= 1 {
	obj_game.playerLives --;
	obj_ui_timer.lifeShake = 1;
	audio_play_sound(snd_damage,2,0)
	instance_destroy();
}

if !_stopped {
	step++;
	vulnerableDuration --;
	vulnerableDuration = max(0,vulnerableDuration);
}

if orientedSprite {
	var _prevPos = max(0,path_position - 1/path_get_length(pth_enemy))

	var _xprev = path_get_x(pth_enemy,_prevPos)
	var _yprev = path_get_y(pth_enemy,_prevPos)

	var _moveDir = point_direction(_xprev,_yprev,x,y);

	sprite_index = _moveDir < 180 ? backSprite : frontSprite;

	show_debug_message(path_positionprevious,_moveDir);

	image_xscale = _moveDir > 90 && _moveDir < 270 ? basexScale : -basexScale;
}

stopped = _stopped;
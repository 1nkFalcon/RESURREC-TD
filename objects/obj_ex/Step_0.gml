var _mouseTilex = -1;
var _mouseTiley = -1;

//with obj_block_base {
//	sprite_index = spr_block_base
//}

var _highlightedBlocks = [];

var _coords = get_grid_coords(mouse_x,mouse_y);
if instance_exists(_coords[2]) {
	with _coords[2] {
		_mouseTilex = tilex;
		_mouseTiley = tiley;
		array_push(_highlightedBlocks,id);
	}
}

var _highlightRadius = 10;
for (var _i = - _highlightRadius; _i <= _highlightRadius; _i++) {
	for (var _j = - _highlightRadius; _j <= _highlightRadius; _j++) {
		if (_i * _i + _j * _j > _highlightRadius * _highlightRadius) continue;
		var _block = get_block_tile(_mouseTilex+_i,_mouseTiley+_j);
		if !instance_exists(_block) continue;
		array_push(_highlightedBlocks,_block);
	}
}

for (var _i = 0; _i < array_length(_highlightedBlocks); _i++) {
	_highlightedBlocks[_i].image_blend = c_red;
}

for (var _i = 0; _i < array_length(highlightedBlocks); _i++) {
	if !array_contains(_highlightedBlocks,highlightedBlocks[_i]) {
		highlightedBlocks[_i].image_blend = c_white;
	}
}

if mouse_check_button_pressed(mb_left) {
	with instance_create_depth(0,0,0,obj_tower_a) {
		tilex = _mouseTilex;
		tiley = _mouseTiley;
		event_user(0);
	}
}

highlightedBlocks = _highlightedBlocks;

var _mouseRelativex = device_mouse_x_to_gui(0) / display_get_gui_width();
var _mouseRelativey = device_mouse_y_to_gui(0) / display_get_gui_height();

var _cameraWidth = camera_get_view_width(view_camera[0])
var _cameraHeight = camera_get_view_height(view_camera[0])

var _camerax = camera_get_view_x(view_camera[0])
var _cameray = camera_get_view_y(view_camera[0])

var _targetCamerax;

if _mouseRelativex >= enemyMouseBuffer {
	_targetCamerax = room_width - _cameraWidth;
} else {
	_mouseRelativex *= 1/enemyMouseBuffer;
	_targetCamerax = _mouseRelativex * (room_width - enemyWorldBuffer/2 - _cameraWidth);
}

var _targetCameray = _mouseRelativey * (room_height - _cameraHeight);

camera_set_view_pos(view_camera[0],
	_camerax+(_targetCamerax-_camerax)/8,
	_cameray+(_targetCameray-_cameray)/8);

if step % 30 == 0 {
	instance_create_depth(0,0,0,obj_enemy)
}

step++;
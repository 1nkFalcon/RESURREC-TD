mouseTilex = -1;
mouseTiley = -1;

//with obj_block_base {
//	sprite_index = spr_block_base
//}

var _highlightedBlocks = [];

var _coords = get_grid_coords(mouse_x,mouse_y);
if instance_exists(_coords[2]) {
	with _coords[2] {
		array_push(_highlightedBlocks,id);
		image_blend = c_red;
	}
}

for (var _i = 0; _i < array_length(highlightedBlocks); _i++) {
	if !array_contains(_highlightedBlocks,highlightedBlocks[_i]) {
		highlightedBlocks[_i].image_blend = c_white;
	}
}

highlightedBlocks = _highlightedBlocks;

var _mouseRelativex = device_mouse_x_to_gui(0) / display_get_gui_width();
var _mouseRelativey = device_mouse_y_to_gui(0) / display_get_gui_height();

var _cameraWidth = camera_get_view_width(view_camera[0])
var _cameraHeight = camera_get_view_height(view_camera[0])

var _camerax = camera_get_view_x(view_camera[0])
var _cameray = camera_get_view_y(view_camera[0])

var _targetCamerax = 0 + _mouseRelativex * (room_width - _cameraWidth);
var _targetCameray = 0 + _mouseRelativey * (room_height - _cameraHeight);

camera_set_view_pos(view_camera[0],
	_camerax+(_targetCamerax-_camerax)/8,
	_cameray+(_targetCameray-_cameray)/8);

if step % 30 == 0 {
	instance_create_depth(0,0,0,obj_enemy)
}

step++;
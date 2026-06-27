var _guiWidth = display_get_gui_width();
var _guiHeight = display_get_gui_height();

if mouse_check_button_pressed(mb_left) {
	var _mouseDist = point_distance(truex,truey,global.guiMousex,global.guiMousey)
	if !active && _mouseDist < scale * clickRadius && global.interactionLayer == InteractionLayers.Game {
		active = true;
		global.interactionLayer = InteractionLayers.Wheel
	} else if active && _mouseDist > scale * clickRadius && global.interactionLayer == InteractionLayers.Wheel {
		active = false;
		global.interactionLayer = InteractionLayers.Game
	}
}

var _targetRv = -0.5;
var _decceleration = 16;

if active {
	var _mouseAngle = point_direction(truex,truey,global.guiMousex,global.guiMousey)
	if mouse_check_button_pressed(mb_left) {
		prevAngle = _mouseAngle;
	}
	if mouse_check_button(mb_left) {
		_targetRv = angle_difference(_mouseAngle,prevAngle);
		_decceleration = 4;
	}
	prevAngle = _mouseAngle;
}

Rv += (_targetRv - Rv) / _decceleration;

image_angle += Rv;

if obj_controller.gainTowerPower {
	progress += sqrt(abs(Rv));
}

while (progress > progressThreshold) {
	var _dir = random(360);
	var _len = random(scale * 64);
	progress -= progressThreshold;
	instance_create_depth(truex+lengthdir_x(_len,_dir),truey+lengthdir_y(_len,_dir),0,obj_drop_tower) 
}

//global.interactionLayer = active ? InteractionLayers.Wheel : InteractionLayers.Game;

var _targetScale = active ? 4 : 1;

var _targetx = _guiWidth/2;
var _targety = active ? _guiHeight/2 : basey;

scale += (_targetScale - scale) / 16
image_xscale = scale;
image_yscale = scale;

truex += (_targetx - truex) / 16;
truey += (_targety - truey) / 16;
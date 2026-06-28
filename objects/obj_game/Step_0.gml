global.guiMousex = device_mouse_x_to_gui(0)
global.guiMousey = device_mouse_y_to_gui(0)

var _clickWheel = point_distance(obj_ui_spinwheel.truex,obj_ui_spinwheel.truey,global.guiMousex,global.guiMousey) <= obj_ui_spinwheel.scale * 96;

var _mouseTilex = -1;
var _mouseTiley = -1;
var _mouseTileBlock = noone;

//with obj_block_base {
//	sprite_index = spr_block_base
//}

var _placementBlocks = [];
var _highlightedBlocks = [];

var _placeable = false;

var _hasTower = array_length(global.TowerQueue) >= 1;
var _hasSpell = array_length(global.SpellQueue) >= 1;

if global.interactionLayer == InteractionLayers.Game && mouse_x < room_width - enemyWorldBuffer {
	var _coords = get_grid_coords(mouse_x,mouse_y);
	if instance_exists(_coords[2]) {
		instance_destroy(obj_tower_ghost)
		instance_destroy(obj_spell_ghost)
		
		var _ghostBlock = _hasTower ? global.TowerQueue[0].sprite : -1;
		var _ghostSpell = _hasSpell ? global.SpellQueue[0].sprite : -1;
		
		var _placementTiles;
		var _placementElevation;
		
		with _coords[2] {
			_mouseTilex = tilex;
			_mouseTiley = tiley-1;
			_mouseTileBlock = id;
			_placeable = placeable;
			array_push(_placementBlocks,id);
			array_push(_highlightedBlocks,id);
			if _hasTower {
				with instance_create_depth(x,y,depth-1,obj_tower_ghost) {
					sprite_index = _ghostBlock;
				}
			}
			if _hasSpell {
				with instance_create_depth(x,y-64,depth-1,obj_spell_ghost) {
					sprite_index = _ghostSpell;
				}
			}
			_placementElevation = tilez;
		}
		
		array_push(_placementBlocks,get_block_tile(_mouseTilex-1,_mouseTiley))
		array_push(_placementBlocks,get_block_tile(_mouseTilex+1,_mouseTiley))
		array_push(_placementBlocks,get_block_tile(_mouseTilex,_mouseTiley-1))
		
		for (var _i = 0; _i < array_length(_placementBlocks); _i++) {
			if !instance_exists(_placementBlocks[_i]) {
				_placeable = false;
				array_delete(_placementBlocks,_i,1);
				_i--;
				return;
			}
			_placeable = _placeable && _placementBlocks[_i].placeable;
			_placeable = _placeable && (_placementBlocks[_i].tilez == _placementElevation);
			_placeable = _placeable && !instance_exists(_placementBlocks[_i].attachedTower);
		}
	}

	_highlightedBlocks = array_union(_highlightedBlocks,find_tiles_radius(_mouseTilex,_mouseTiley,10))

	for (var _i = 0; _i < array_length(_highlightedBlocks); _i++) {
		_highlightedBlocks[_i].image_blend = _placeable ? colorRangeGood : colorRangeBad;
	}
	for (var _i = 0; _i < array_length(_placementBlocks); _i++) {
		_placementBlocks[_i].image_blend = _placeable ? colorFootprintGood : colorFootprintBad;
	}
}

for (var _i = 0; _i < array_length(highlightedBlocks); _i++) {
	if !array_contains(_highlightedBlocks,highlightedBlocks[_i]) {
		highlightedBlocks[_i].image_blend = c_white;
	}
}

var _placeTower = mouse_check_button_pressed(mb_left) && _hasTower && obj_controller.canPlaceTowers && _placeable;
var _placeSpell = mouse_check_button_pressed(mb_right) && _hasSpell && obj_controller.canPlaceTowers;

if instance_exists(_mouseTileBlock) && global.interactionLayer == InteractionLayers.Game && !_clickWheel && (_placeTower || _placeSpell) {
	if !instance_exists(_mouseTileBlock.attachedTower) {
		var _type = _placeTower
		with instance_create_depth(0,0,0,_type ? global.TowerQueue[0].object : global.SpellQueue[0].object) {
			tilex = _mouseTilex;
			tiley = _mouseTiley + (_type ? 0 : 1);
			event_user(0);
			if _type {
				for (var _i = 0; _i < 4; _i++) {
					_placementBlocks[_i].attachedTower = id;
				}
			}
		}
		if _type == 1 {
			array_shift(global.TowerQueue)
			audio_play_sound(snd_place,1,false,,,PITCH);
		} else {
			array_shift(global.SpellQueue)
		}
	}
}

highlightedBlocks = _highlightedBlocks;

var _mouseRelativex = global.guiMousex / display_get_gui_width();
var _mouseRelativey = global.guiMousey / display_get_gui_height();

if global.interactionLayer == InteractionLayers.Tutorial {
	_mouseRelativex = 1;
}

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

if global.interactionLayer == InteractionLayers.Game || global.interactionLayer == InteractionLayers.Tutorial
	camera_set_view_pos(view_camera[0],
		_camerax+(_targetCamerax-_camerax)/8,
		_cameray+(_targetCameray-_cameray)/8);

playerEnergyMax = 100 * (1 + sqrt(instance_number(obj_tower_a)))

if obj_controller.gainSpellPower {
	spellProgress += 1/(60*30)
}

if !instance_exists(obj_tutorial) && !gameEnd {
	gameTime += 1/60;
}

if playerLives <= 0 || gameTime >= 600 {
	gameEnd = true;
	
	obj_controller.canPlaceTowers = false;
	obj_controller.enemiesMove = false;
	obj_controller.gainEvilPower = false;
	obj_controller.gainEvilSpeed = false;
	obj_controller.gainSpellPower = false;
	obj_controller.gainTowerPower = false;
	obj_controller.orbsDespawn = false;
	obj_controller.towersShoot = false;
	
	if playerLives <= 0 {
		deathcard += (display_get_gui_height()/2 - deathcard) / 16
	} else {
		wincard += (display_get_gui_height()/2 - wincard) / 16
	}
}

step++;
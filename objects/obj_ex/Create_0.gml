global.TileWidth = 16;
global.TileLength = 8;
global.TileHeight = 14;

global.WorldTileWidth = ceil(room_width / global.TileWidth)
global.WorldTileLength = ceil(room_height / global.TileLength)

enemyMouseBuffer = 0.8;
enemyWorldBuffer = 512;

global.BlockTextureGroups = [
	[spr_block_a_0,spr_block_a_1],
	[spr_block_c_0],
	[spr_block_b_0],
	[spr_block_d_0]
]

global.SpriteShadow = spr_block_shadow;

for (var _i = 0; _i <= global.WorldTileWidth; _i += 2) {
		for (var _j = 0; _j <= global.WorldTileLength; _j += 2) {
		with instance_create_depth(0,0,0,obj_block_base) {
			tilex = _i;
			tiley = _j;
		};
		with instance_create_depth(0,0,0,obj_block_base) {
			tilex = _i + 1;
			tiley = _j + 1;
		}
	}
}

with obj_block_base {
	event_user(0)
}

var _invisibleLayers = ["Tiles_Type","Tiles_Elevation","Decals"]
for (var _i = 0; _i < array_length(_invisibleLayers); _i++) {
	layer_set_visible(layer_get_id(_invisibleLayers[_i]),false)
}

mouseTilex = -1;
mouseTiley = -1;

//show_debug_message(layer_get_all_elements(layer_get_id("Decals")))

var _decalsLayer = layer_get_id("Decals")
var _decals = layer_get_all_elements(_decalsLayer);

for (var _i = 0; _i < array_length(_decals); _i++) {
	with instance_create_depth(0,0,0,obj_decal) {
		x = layer_sprite_get_x(_decals[_i])
		y = layer_sprite_get_y(_decals[_i])
		y -= grid_elevation_get_point(x,y);
		sprite_index = layer_sprite_get_sprite(_decals[_i])
	}
}

with obj_decal {
	event_user(0)
}

var _pathCount = path_get_number(pth_enemy);

var _lay_id = layer_get_id("Tiles_Elevation");
var _map_id = layer_tilemap_get_id(_lay_id);

var _pathLength = path_get_length(pth_enemy)

pathElevationChanges = [];
var _lastElevation = -1;

for (var _i = 0; _i < _pathLength; _i += 4;) {
	var _progress = _i/_pathLength
	var _x = path_get_x(pth_enemy,_progress);
	var _y = path_get_y(pth_enemy,_progress);
	var _currentElevation = grid_elevation_get_point(_x,_y);
	if _lastElevation != _currentElevation {
		array_push(pathElevationChanges,[_progress,_currentElevation]);
	}
	_lastElevation = _currentElevation;
}

for (var _i = 0; _i < _pathCount; _i++) {
	var _x = path_get_point_x(pth_enemy,_i)
	var _y = path_get_point_y(pth_enemy,_i)
	_y -= grid_elevation_get_point(clamp(_x,0,room_width),clamp(_y,0,room_height));
	var _spd = path_get_point_speed(pth_enemy,_i)
	path_change_point(pth_enemy,_i,_x,_y,_spd)
}

highlightedBlocks = [];
highlightedColor = c_white;

playerEnergy = 0;
playerEnergyMax = 100;

function energy_modify(_amount) {
	if _amount > 0 {
		playerEnergy += _amount;
		playerEnergy = min(playerEnergyMax,playerEnergy);
	}
}

/*
global.ParticleSystem = part_system_create(prt_main)

//prt_main
var _ps = global.ParticleSystem;

//Emitter
global.ParticleTypeElectric = part_type_create();
part_type_shape(global.ParticleTypeElectric, pt_shape_disk);
part_type_size(global.ParticleTypeElectric, 0.1, 0.1, 0, 0);
part_type_scale(global.ParticleTypeElectric, 0.2, 0.2);
part_type_speed(global.ParticleTypeElectric, 5, 5.5, -0.2, 0);
part_type_direction(global.ParticleTypeElectric, 70, 110, 0, 30);
part_type_gravity(global.ParticleTypeElectric, 0.5, 270);
part_type_orientation(global.ParticleTypeElectric, 90, 270, 0, 0, false);
part_type_colour3(global.ParticleTypeElectric, $00D8FF, $FFE500, $00B2FF);
part_type_alpha3(global.ParticleTypeElectric, 1, 1, 0);
part_type_blend(global.ParticleTypeElectric, true);
part_type_life(global.ParticleTypeElectric, 10, 20);
*/

step = 0;
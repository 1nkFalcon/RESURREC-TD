global.TileWidth = 16;
global.TileLength = 8;
global.TileHeight = 14;

global.WorldTileWidth = ceil(room_width / global.TileWidth)
global.WorldTileLength = ceil(room_height / global.TileLength)

global.BlockTextureGroups = [
	[spr_block_base,spr_block_base_2],
	[spr_block_path],
	[spr_block_base_b]
]

global.SpriteShadow = spr_block_shadow;

for (var _i = 0; _i < global.WorldTileWidth; _i += 2) {
		for (var _j = 0; _j < global.WorldTileLength; _j += 2) {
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

for (var _i = 0; _i < _pathCount; _i++) {
	var _x = path_get_point_x(pth_enemy,_i)
	var _y = path_get_point_y(pth_enemy,_i)
	_y -= grid_elevation_get_point(clamp(_x,0,room_width),clamp(_y,0,room_height));
	var _spd = path_get_point_speed(pth_enemy,_i)
	path_change_point(pth_enemy,_i,_x,_y,_spd)
}

highlightedBlocks = [];
highlightedColor = c_white;

step = 0;
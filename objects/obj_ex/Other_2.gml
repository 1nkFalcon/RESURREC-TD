global.TileWidth = 16;
global.TileLength = 8;
global.TileHeight = 14;

global.WorldTileWidth = ceil(room_width / global.TileWidth)
global.WorldTileLength = ceil(room_height / global.TileLength)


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
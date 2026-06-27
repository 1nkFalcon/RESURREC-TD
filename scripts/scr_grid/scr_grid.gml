function get_block_tile(_x,_y) {
	static blockList = [];
	
	if _x == -4 && _y == -4 {
		blockList = [];
		return;
	}
	
	if !instance_exists(obj_block_base) return noone;
	else if array_length(blockList) == 0 {
		var _blockList = [];
		for (var _i = 0; _i < global.WorldTileWidth; _i++) {
			array_push(_blockList,array_create(global.WorldTileLength,noone))
		}
		with obj_block_base {
			_blockList[tilex][tiley] = id;
		}
		blockList = _blockList;
	}
	if _x < 0 || _x >= global.WorldTileWidth return noone;
	if _y < 0 || _y >= global.WorldTileLength return noone;
	return blockList[_x][_y];
}

function get_grid_coords(_x,_y){
	static tileList = [];
	
	if _x == -4 && _y == -4 {
		tileList = [];
		return;
	}
	
	if array_length(tileList) == 0 {
		var _tileList = [];
		with obj_block_base {
			array_push(_tileList,id);
		}

		array_sort(_tileList,function(_a,_b) {
			return _b.tiley - _a.tiley;
		})

		tileList = _tileList
	}
	
	for (var _i = 0; _i < array_length(tileList); _i++) {
		var _t = tileList[_i]
		if (abs(_x - _t.x) > global.TileWidth) continue;
			if (_y - _t.y + global.TileLength < 0.5 * abs(_x - _t.x)) continue;
		return [_t.tilex,_t.tiley,_t]
	}
	return [-1,-1,noone]
}

function grid_get_depth(_x,_y) {
	return -_y*global.WorldTileWidth+(_x-global.WorldTileWidth)
}

function grid_elevation_get(_x,_y) {
	var _layid = layer_get_id("Tiles_Elevation");
	var _mapid = layer_tilemap_get_id(_layid);
	_x = clamp(_x,0,tilemap_get_width(_mapid)-1)
	_y = clamp(_y,0,tilemap_get_height(_mapid)-1)
	return tilemap_get( _mapid, _x, _y) & tile_index_mask;
}

function grid_elevation_get_point(_x,_y) {
	return grid_elevation_get(floor(_x/global.TileWidth),floor(_y/global.TileLength)) * global.TileHeight;
}

function find_tiles_radius(_tilex,_tiley,_radius) {
	var _tiles = [];
	for (var _i = - _radius; _i <= _radius; _i++) {
		for (var _j = - _radius; _j <= _radius; _j++) {
			if (_i * _i + _j * _j > _radius * _radius) continue;
			var _block = get_block_tile(_tilex+_i,_tiley+_j);
			if !instance_exists(_block) continue;
			array_push(_tiles,_block);
		}
	}
	return _tiles;
}
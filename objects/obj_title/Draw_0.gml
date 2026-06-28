var _tileLength = 8;
var _tileWidth = 32;

var _polarity = 0;

var _ybuffer = 16 * _tileLength

var _layid = layer_get_id("Tiles_Type");
var _mapid = layer_tilemap_get_id(_layid);

var _mapWidth = tilemap_get_width(_mapid) * tilemap_get_tile_width(_mapid);
var _mapHeight = tilemap_get_height(_mapid) * tilemap_get_tile_height(_mapid);

var _sprites = [spr_block_a_0,spr_block_c_0,spr_block_d_0]

for (var _i = -_ybuffer; _i <= room_height+_ybuffer; _i+= _tileLength) {
	var _blocky = _i;
	for (var _j = 0; _j <= room_width+_tileWidth; _j+= _tileWidth) {
		var _blockx = _j + (_polarity ? _tileWidth/2 : 0);
		
		var _offset = 64*sin((animation/10 + _blocky/_tileLength + _blockx/_tileWidth)/20)
		
		var _tilex = clamp(_blockx,0,_mapWidth-1);
		var _tiley = clamp(_blocky,0,_mapHeight-1);
		
		var _spriteIndex = tilemap_get_at_pixel( _mapid, _tilex, _tiley) & tile_index_mask;
		
		draw_sprite(_sprites[_spriteIndex],0,_blockx,_blocky + _offset);
	}
	_polarity = !_polarity;
}
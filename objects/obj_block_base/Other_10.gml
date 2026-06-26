var _layid = layer_get_id("Tiles_Elevation");
var _mapid = layer_tilemap_get_id(_layid);

tilez = grid_elevation_get(tilex,tiley);

var _layid = layer_get_id("Tiles_Type");
var _mapid = layer_tilemap_get_id(_layid);
var _mapwidth = tilemap_get_width(_mapid);
var _mapheight = tilemap_get_height(_mapid);

var _tilex = clamp(tilex,0,_mapwidth-1);
var _tiley = clamp(tiley,0,_mapheight-1);

tileType = tilemap_get( _mapid, _tilex, _tiley) & tile_index_mask;

if (tileType == 0) {
	placeable = true;
}

var _tiles = global.BlockTextureGroups[tileType];
base_sprite = _tiles[round(perlin_choice(tilex,tiley) * (array_length(_tiles)-1))];

x = tilex * global.TileWidth;
y = tiley * global.TileLength - tilez * global.TileHeight;

depth = grid_get_depth(tilex,tiley);
var _layid = layer_get_id("Tiles_Elevation");
var _mapid = layer_tilemap_get_id(_layid);

tilez = grid_elevation_get(tilex,tiley);

var _layid = layer_get_id("Tiles_Type");
var _mapid = layer_tilemap_get_id(_layid);
var _mapwidth = tilemap_get_width(_mapid);
var _mapheight = tilemap_get_height(_mapid);
var _tiles = global.BlockTextureGroups[tilemap_get( _mapid, clamp(tilex,0,_mapwidth-1), tiley) & tile_index_mask];
base_sprite = _tiles[perlin_choice(tilex,tiley)];

x = tilex * global.TileWidth;
y = tiley * global.TileLength - tilez * global.TileHeight;

depth = grid_get_depth(tilex,tiley);
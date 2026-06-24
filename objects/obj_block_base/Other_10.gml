var _layid = layer_get_id("Tiles_Elevation");
var _mapid = layer_tilemap_get_id(_layid);

tilez = grid_elevation_get(tilex,tiley);

var _layid = layer_get_id("Tiles_Type");
var _mapid = layer_tilemap_get_id(_layid);
base_sprite = random_choice(global.BlockTextureGroups[tilemap_get( _mapid, tilex, tiley) & tile_index_mask]);

x = tilex * global.TileWidth;
y = tiley * global.TileLength - tilez * global.TileHeight;

depth = grid_get_depth(tilex,tiley);
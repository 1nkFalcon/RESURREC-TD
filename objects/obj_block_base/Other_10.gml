x = tilex * global.TileWidth;
y = tiley * global.TileLength - tilez * global.TileHeight;

var _lay_id = layer_get_id("Tiles_Elevation");
var _map_id = layer_tilemap_get_id(_lay_id);

tilez = tilemap_get( _map_id, tilex, tiley) & tile_index_mask;

var _lay_id = layer_get_id("Tiles_Type");
var _map_id = layer_tilemap_get_id(_lay_id);
sprite_index = random_choice(global.BlockTextureGroups[tilemap_get( _map_id, tilex, tiley) & tile_index_mask]);

//depth = -tiley*global.WorldTileWidth-tilex;
depth = -tiley*global.WorldTileWidth+(tilex-global.WorldTileWidth);
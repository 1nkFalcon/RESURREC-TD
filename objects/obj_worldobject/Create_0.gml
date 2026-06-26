tilex = round(x / global.TileWidth)
tiley = round(y / global.TileLength)

y -= grid_elevation_get(tilex,tiley)

depth = grid_get_depth(tilex,tiley)-1;
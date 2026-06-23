for (var _i = tilez - ceil(tilez); _i <= tilez; _i++) {
	//draw_sprite(global.SpriteShadow,0,x+ _i * 32,y - _i * 16);
}

for (var _i = tilez - ceil(tilez); _i <= tilez; _i++) {
	y = tiley * global.TileLength - _i * global.TileHeight;
	draw_self();
}
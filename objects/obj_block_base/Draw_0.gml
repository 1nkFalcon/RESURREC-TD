/*for (var _i = tilez - ceil(tilez); _i <= tilez; _i++) {
	//draw_sprite(global.SpriteShadow,0,x+ _i * 32,y - _i * 16);
}*/

sprite_index = base_sprite;
for (var _i = tilez - ceil(tilez); _i <= tilez; _i++) {
	y = tiley * global.TileLength - _i * global.TileHeight;
	


	var _col = make_color_hsv(0,0,255-20*_i-1*tiley);
	var _red = 0xFF0000 & (_col + (10) << 16);
	var _green = 0x00FF00 & (_col + 0 << 8);
	var _blue = 0x0000FF & (_col + 0 << 0);
	image_blend = _red | _green | _blue

	
	//image_blend = make_color_hsv(0,0,255-20*_i-1*tiley);
	draw_self();
}
/*
if tiley == 10 {
	for (var _i = -32; _i <= 32; _i++) {
		var _x = x + _i;
		for (var _j = -32; _j <= 32; _j++) {
			var _y = y + _j;
			if (abs(_x - x) > global.TileWidth) continue;
			if (_y - y + global.TileLength < 0.5 * abs(_x - x)) continue;
			draw_point(_x,_y);
		}
	}
}*
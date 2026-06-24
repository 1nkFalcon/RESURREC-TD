/*for (var _i = tilez - ceil(tilez); _i <= tilez; _i++) {
	//draw_sprite(global.SpriteShadow,0,x+ _i * 32,y - _i * 16);
}*/

if !sprite_exists(spr_custom) {
	spr_custom = grid_sprites(base_sprite,tilez)
	sprite_index = spr_custom;
}

draw_self();

//draw_circle(x,y,3,true)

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
function spriteStorage(_baseSprite,_elevation,_finalSprite) constructor {
	baseSprite = _baseSprite;
	elevation = _elevation;
	finalSprite = _finalSprite;
}

function grid_sprites(_baseSprite,_elevation){
	static drawingSprites = [];
	
	if _elevation == 0 return _baseSprite;
	
	for (var _i = 0; _i < array_length(drawingSprites); _i++) {
		if (drawingSprites[_i].baseSprite == _baseSprite && drawingSprites[_i].elevation == _elevation) {
			return drawingSprites[_i].finalSprite;
		}
	}
	
	var _spriteWidth = sprite_get_width(_baseSprite);
	var _spriteHeight = sprite_get_height(_baseSprite);
	var _spriteOriginx = sprite_get_xoffset(_baseSprite);
	var _spriteOriginy = sprite_get_yoffset(_baseSprite);
	
	var _surfWidth = _spriteWidth;
	var _surfHeight = _spriteHeight+_elevation*global.TileHeight
	
	if _surfWidth > 16000 || _surfHeight > 16000 {
		show_debug_message("{0} {1} {2}",_surfHeight,_surfWidth,sprite_get_name(_baseSprite));
	}
	
	var _surf = surface_create(_surfWidth,_surfHeight);
	surface_set_target(_surf)
	draw_clear_alpha(c_white,0);
	
	for (var _i = _elevation - ceil(_elevation); _i <= _elevation; _i++) {
		var _x = _spriteOriginx;
		//var _y = _spriteOriginy * global.TileLength - _i * global.TileHeight;
		var _y = _surfHeight - _spriteHeight + _spriteOriginy - _i * global.TileHeight;

		var _blend = make_color_hsv(0,0,255-20*(_i-1));
	
		draw_sprite_ext(_baseSprite,0,_x,_y,1,1,0,_blend,1);
	}
	
	surface_reset_target()
	
	var _spr = sprite_create_from_surface(_surf,0,0,_surfWidth,_surfHeight,false,false,_spriteOriginx,_spriteOriginy)
	
	array_push(drawingSprites,new spriteStorage(_baseSprite,_elevation,_spr));
	
	return _spr;
}

function draw_text_box(_x,_y,_text,_worldcoords=false) {
	if _useworld {
		var _coords = get_gui_coords(_x,_y)
		_x = _coords[0];
		_y = _coords[1];
	}
}
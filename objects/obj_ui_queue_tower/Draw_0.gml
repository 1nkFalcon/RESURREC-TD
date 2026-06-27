draw_self();

draw_set_font(fnt_main);


draw_set_color(c_black);
for (var _i = 1; _i < array_length(global.TowerQueue) && _i <= 4; _i++) {
	var _xpos = bbox_right - _i * 96;
	draw_sprite(global.TowerQueue[_i].sprite,0,_xpos+14,y-8)
	draw_text(_xpos,y+8,global.TowerQueue[_i].name)
}
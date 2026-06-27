draw_self();

draw_set_font(fnt_main);
draw_set_color(c_black);

for (var _i = 1; _i < array_length(global.SpellQueue) && _i <= 4; _i++) {
	draw_sprite(global.SpellQueue[_i].sprite,0,x+8,y+8+(_i-1)*64)
	draw_text(x+8,y+8+(_i-1)*64,global.SpellQueue[_i].name)
}
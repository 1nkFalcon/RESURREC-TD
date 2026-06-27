draw_self();

draw_set_font(fnt_main);
draw_set_color(c_black);

if array_length(global.SpellQueue) > 0 {
	draw_sprite(global.SpellQueue[0].sprite,0,x+8,y+16)
	draw_text(x+32,y,global.SpellQueue[0].name)
	draw_text_ext(bbox_left+16,y+32,global.SpellQueue[0].description,12,bbox_right-bbox_left-32)
}
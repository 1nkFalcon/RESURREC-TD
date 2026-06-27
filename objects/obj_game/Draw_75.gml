var _guiWidth = display_get_gui_width();
var _guiHeight = display_get_gui_height();

if gameEnd {
	draw_set_color(c_black);
	draw_set_alpha(0.8);
	draw_rectangle(0,0,_guiWidth,_guiHeight,false);
	draw_set_alpha(1);
}

draw_sprite(spr_deathcard,0,_guiWidth/2,deathcard);
draw_sprite(spr_deathcard,0,_guiWidth/2,wincard);
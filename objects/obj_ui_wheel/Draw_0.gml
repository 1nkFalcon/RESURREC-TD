draw_self();

for (var _i = 0; _i < options; _i++) {
	var _angle = image_angle + _i * 360 / options;
	var _x = x + lengthdir_x(iconSpacing,_angle);
	var _y = y + lengthdir_y(iconSpacing,_angle);
	draw_sprite_ext(optionsList[_i],0,_x,_y,1,1,_angle-90,c_white,1);
	
	draw_set_color(c_white);
	
	var _x2 = x + lengthdir_x(64,_angle+180/options);
	var _y2 = y + lengthdir_y(64,_angle+180/options);
	
	draw_line(x,y,_x2,_y2);
}

draw_sprite(spr_ui_selection,0,x,y-48)
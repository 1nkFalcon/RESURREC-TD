draw_set_color(c_white);

if layout == BarLayouts.horizontal {
	draw_rectangle(x,y-4,x+barProgress*(bbox_right-bbox_left),y+4,false);
} else {
	draw_rectangle(x-4,bbox_bottom+barProgress*(bbox_top-bbox_bottom),x+4,bbox_bottom,false);
}

draw_self();
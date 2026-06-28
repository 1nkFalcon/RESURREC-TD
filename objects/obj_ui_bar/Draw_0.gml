draw_set_color(c_white);

if layout == BarLayouts.horizontal {
	draw_rectangle(bbox_left,bbox_top,bbox_right,bbox_top + barWidth,false);
} else {
	draw_rectangle(bbox_left,bbox_top,bbox_left + barWidth,bbox_bottom,false);
}

draw_set_color(c_black);

var _barLength;
if layout == BarLayouts.horizontal {
	_barLength = bbox_right - bbox_left - 2 * barBuffer;
	draw_rectangle(bbox_left+barBuffer,bbox_top+barBuffer,bbox_left + barBuffer + _barLength * barProgress,bbox_top+barWidth-barBuffer,false);
} else {
	_barLength = bbox_bottom - bbox_top - 2 * barBuffer;
	draw_rectangle(bbox_left+barBuffer,bbox_bottom-barBuffer-_barLength*barProgress,bbox_left+barWidth-barBuffer,bbox_bottom-barBuffer,false);
}

draw_set_color(c_white);
draw_self();

var _minutes = floor(obj_game.gameTime/60)
var _timeStr = string("{0}:{1}{2}",_minutes,(obj_game.gameTime - 60 * _minutes < 10 ? "0" : ""),obj_game.gameTime - 60 * _minutes)

draw_set_halign(fa_right);
draw_set_color(c_black);

draw_text(x,y,_timeStr);

draw_set_halign(fa_left);
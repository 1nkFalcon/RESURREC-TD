draw_self();

var _minutes = floor(obj_game.gameTime/60)
var _timeStr = string("{0}:{1}{2}",_minutes,(obj_game.gameTime - 60 * _minutes < 10 ? "0" : ""),obj_game.gameTime - 60 * _minutes)

draw_set_halign(fa_right);
draw_set_color(c_black);

draw_text_transformed(x,y-32,_timeStr,2,2,0);

var _lifeShakex = random_range(-lifeShake*16,lifeShake*16)
var _lifeShakey = random_range(-lifeShake*16,lifeShake*16)
draw_text_transformed(x+_lifeShakex,y+0+_lifeShakey,string("{0} LIVES REMAINING",obj_game.playerLives),2,2,0);

draw_set_halign(fa_left);
direction = point_direction(x,y,obj_ui_bar_tower.x,obj_ui_bar_tower.y)
speed += 0.2;
if point_distance(x,y,obj_ui_bar_tower.x,obj_ui_bar_tower.y) <= speed {
	obj_game.towerProgress += 0.02 / (1 + sqrt(obj_game.towerCount));
	audio_play_sound(snd_absorb,0,false,,,PITCH);
	instance_destroy();
}
image_alpha = 1;
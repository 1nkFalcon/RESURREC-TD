direction = point_direction(x,y,obj_ui_bar_tower.x,obj_ui_bar_tower.y)
speed += 0.2;
if point_distance(x,y,obj_ui_bar_tower.x,obj_ui_bar_tower.y) <= speed {
	obj_ex.towerProgress += 0.005;
	instance_destroy();
}
image_alpha = 1;
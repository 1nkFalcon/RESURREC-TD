if irandom(20) == 0 {
	var _dir = 270 + random_range(-20,20);
	var _dist = 64;
	var _time = 8;
	var _x = x + random_range(-8,8) + lengthdir_x(-_dist,_dir);
	var _y = y + lengthdir_y(-_dist,_dir);
	with instance_create_depth(_x,_y,depth,obj_damagezone_effect) {
		direction = _dir;
		speed = _dist / _time;
		image_angle = _dir;
		lifespan = _time;
		fadeIn = 2 / _time;
	}
}

if lifespan == 0 {
	instance_destroy();
}

lifespan --;
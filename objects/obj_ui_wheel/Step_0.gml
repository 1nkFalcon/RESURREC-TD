if spins > 0 && spinning == SpinPhases.Idle {
	roll = roll_value();
	spins--;
	spinning = SpinPhases.Spinup
}

if spinning == SpinPhases.Spinup {
	Rv += 1;
	if Rv >= 90 {
		spinning = SpinPhases.Spindown
		image_angle = - roll * 360 / options - 40;
	}
} else if spinning == SpinPhases.Spindown {
	Rv -= 0.5;
	if (Rv <= 0) {
		spinning = SpinPhases.Idle
		var _spr = optionsList[roll]
		with instance_create_depth(x,y-128,0,obj_ui_notif) {
			sprite_index = _spr;
		}
		finishAction(roll);
	}
} else {
	Rv = (1 - Rv) / 16
}

image_angle -= Rv;
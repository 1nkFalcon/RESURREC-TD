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
		Rv = 90;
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
		audio_play_sound(winSound,1,0)
	}
} else {
	Rv = (1 - Rv) / 16
}

while spins > 2 {
	var _roll = roll_value();
	finishAction(_roll);
	spins--;
}

if spinning != SpinPhases.Idle {
	if soundCooldown <= 0 {
		audio_play_sound(spinSound,0,0,,,power(SEMITONE,[0,4,7][spinNote]))
		soundCooldown += 4;
	}
	spinNote = (spinNote + 1) % 3
	soundCooldown -= 1;
}

image_angle -= Rv;
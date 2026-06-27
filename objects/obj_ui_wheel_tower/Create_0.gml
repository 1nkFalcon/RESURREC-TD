// Inherit the parent event
event_inherited();

optionsList = [
	spr_tower_a_icon,
	spr_tower_b_icon,
	spr_tower_c_icon,
	spr_tower_d_icon
]

options = 4;

forceQueue = [0,1]

finishAction = function(_roll) {
	obj_game.add_tower(_roll)
}

event_user(0);
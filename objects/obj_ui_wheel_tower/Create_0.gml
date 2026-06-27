// Inherit the parent event
event_inherited();

optionsList = [
	spr_tower_a,
	spr_tower_b,
	spr_tower_c,
	spr_tower_d
]

options = 4;

forceQueue = [0,1]

finishAction = function(_roll) {
	obj_game.add_tower(_roll)
}

event_user(0);
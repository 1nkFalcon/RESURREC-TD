// Inherit the parent event
event_inherited();

optionsList = [
	spr_spell_a,
	spr_spell_b
]

options = 2;

finishAction = function(_roll) {
	obj_ex.add_spell(_roll)
}

event_user(0);
// Inherit the parent event
event_inherited();

optionsList = [
	spr_spell_a,
	spr_spell_b,
	spr_spell_c,
	spr_spell_d
]

options = 4;

finishAction = function(_roll) {
	obj_game.add_spell(_roll)
}

forceQueue = [1]

spinSound = snd_spin2;
winSound = snd_win2;

event_user(0);
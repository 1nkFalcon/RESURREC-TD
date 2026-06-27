// Inherit the parent event
event_inherited();

while (obj_game.towerProgress >= 1) {
	obj_game.towerProgress --;
	spins ++;
	obj_game.towerCount++;
}
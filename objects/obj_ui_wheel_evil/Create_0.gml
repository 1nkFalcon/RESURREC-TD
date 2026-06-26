// Inherit the parent event
event_inherited();

optionsList = [
	spr_evil_basic,
	spr_evil_tank,
	spr_evil_summoner,
	spr_evil_hp,
	spr_evil_speed,
	spr_evil_wave
]

options = 6;

pity = 10;

finishAction = function(_roll) {
	with obj_skelly {
		switch _roll {
			case 0:
				basicLevel ++;
				break;
			case 1:
				tankLevel ++;
				break;
			case 2:
				summonerLevel ++;
				break;
			case 3:
				healthLevel ++;
				break;
			case 4:
				speedLevel ++;
				break;
			case 5:
				spawnBoost += 300;
				break;
		}
	}
}

event_user(0);
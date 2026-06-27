options = 0;

iconSpacing = 32;

optionsList = []

timeSinceLast = [];

pity = 8;

roll = -1;

Rv = 0.1;

finishAction = function(_roll) {};

forceQueue = [];

function roll_value() {
	var _selection = irandom(options-1)
	for (var _i = 0; _i < options; _i++) {
		if timeSinceLast[_i] >= pity {
			_selection = _i;
		}
	}
	if array_length(forceQueue) > 0 {
		_selection = array_shift(forceQueue);
	}
	for (var _i = 0; _i < options; _i++) {
		timeSinceLast[_i]++;
	}
	timeSinceLast[_selection] = 0;
	return _selection;
}

spins = 0;

enum SpinPhases {
	Idle,
	Spinup,
	Spindown
}
spinning = SpinPhases.Idle;

soundCooldown = 0;
spinNote = 0;
spinSound = snd_spin1;
winSound = snd_win1;
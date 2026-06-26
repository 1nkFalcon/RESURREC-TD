options = 0;

optionsList = []

timeSinceLast = [];

pity = 8;

rollValue = function() {
	var _selection = irandom(options-1)
	for (var _i = 0; _i < options; _i++) {
		if timeSinceLast[_i] >= pity {
			_selection = _i;
		}
	}
	for (var _i = 0; _i < options; _i++) {
		timeSinceLast[_i]++;
	}
	timeSinceLast[_selection] = 0;
	return _selection;
}
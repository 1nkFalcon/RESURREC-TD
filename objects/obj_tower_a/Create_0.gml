// Inherit the parent event
event_inherited();

maxCooldown = 30;

attackFunction = function() {
	var _attackOriginx = anchorx;
	var _attackOriginy = anchory;
	var _eligible = 0;
	for (var _i = 0; _i < array_length(enemiesInRange) && _eligible < 10; _i++) {
		var _enemy = enemiesInRange[_i]
		if !_enemy.generatesPower continue;
		_eligible++;
		var _xdiff = _enemy.anchorx - _attackOriginx;
		var _ydiff = _enemy.anchory - _attackOriginy;
		var _dist = sqrt(_xdiff * _xdiff + _ydiff * _ydiff);
		for (var _j = 0; _j < 1; _j += 1/64) {
			var _px = _attackOriginx + _j * _xdiff;
			var _py = _attackOriginy + _j * _ydiff;
			part_particles_create(global.ParticleSystem,_px,_py,global.ParticleTypeElectric,1);
		}
		obj_game.energy_modify(1/10)
	}
	if _eligible > 0 {
		audio_play_sound(snd_zap,0,false,,,PITCH);
	}
}

range = 12;
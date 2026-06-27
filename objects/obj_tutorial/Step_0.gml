var _guiWidth = display_get_gui_width();
var _guiHeight = display_get_gui_height();

var _targetFocusx;
var _targetFocusy;
var _targetFocusWidth;
var _targetFocusHeight;

var _current = phases[phase];

switch _current.focus {
	case Foci.Textbox:
		_targetFocusx = (textboxx1 + textboxx2) / 2;
		_targetFocusy = (textboxy1 + textboxy2) / 2;
		_targetFocusWidth = textboxWidth + 32;
		_targetFocusHeight = textboxHeight + 32;
		break;
	case Foci.Wheel:
		_targetFocusx = obj_ui_spinwheel.truex;
		_targetFocusy = obj_ui_spinwheel.truey;
		_targetFocusWidth = obj_ui_spinwheel.scale * 140;
		_targetFocusHeight = obj_ui_spinwheel.scale * 140;
		break;
	case Foci.Game:
		_targetFocusx = _guiWidth/2;
		_targetFocusy = _guiHeight/2;
		_targetFocusWidth = _guiWidth;
		_targetFocusHeight = _guiHeight;
		break;
	case Foci.Orbs:
		var _orbx1 = room_width;
		var _orby1 = room_height;
		var _orbx2 = 0;
		var _orby2 = 0;
		
		var _exists = false;
		
		with obj_drop {
			if !collected {
				_orbx1 = min(x,_orbx1)
				_orby1 = min(y,_orby1)
				_orbx2 = max(x,_orbx2)
				_orby2 = max(y,_orby2)
				_exists = true;
			}
		}
		
		if _exists {
			var _coords1 = get_gui_coords(_orbx1,_orby1)
			var _coords2 = get_gui_coords(_orbx1,_orby2)
		
			_targetFocusx = (_coords2[0] + _coords1[0]) / 2;
			_targetFocusy = (_coords2[1] + _coords1[1]) / 2;
			_targetFocusWidth = _coords2[0] - _coords1[0] + 32;
			_targetFocusHeight = _coords2[1] - _coords1[1] + 32;
		} else {
			_targetFocusx = _guiWidth/2;
			_targetFocusy = _guiHeight/2;
			_targetFocusWidth = _guiWidth;
			_targetFocusHeight = _guiHeight;
		}
		break;
}

var _continue = false;

switch _current.continueCondition {
	case ContinueConditions.Click:
		if mouse_check_button(mb_left) {
			holdProgress ++;
			if holdProgress >= 300 {
				_continue = true;
			}
		} else {
			holdProgress = 0;
		}
		break;
	case ContinueConditions.OpenWheel:
		if global.interactionLayer == InteractionLayers.Wheel {
			_continue = true;
		}
		break;
	case ContinueConditions.GetTowers:
		if array_length(global.TowerQueue) >= 2 {
			_continue = true;
		}
		break;
	case ContinueConditions.GameLayer:
		if global.interactionLayer == InteractionLayers.Game {
			_continue = true;
		}
		break;
	case ContinueConditions.PlaceTower1:
		if array_length(global.TowerQueue) <= 1 {
			_continue = true;
		}
		break;
	case ContinueConditions.PlaceTower2:
		if array_length(global.TowerQueue) < 1 {
			_continue = true;
		}
		break;
	case ContinueConditions.Orbs:
		obj_game.spellProgress = 0.99;
		if instance_number(obj_drop) >= 3 {
			_continue = true;
		}
		break;
	case ContinueConditions.OrbsPickup:
		if instance_number(obj_drop) == 0 {
		}
		if array_length(global.SpellQueue) > 0 {
			_continue = true;
		}
		break;
	case ContinueConditions.Spell:
		if array_length(global.SpellQueue) == 0 {
			_continue = true;
			obj_skelly.wheelSpeed = -5;
		}
		break;
	case ContinueConditions.Slowdown:
		if obj_skelly.wheelSpeed > -5 {
			_continue = true;
		}
		break;
}

if keyboard_check_pressed(vk_f2) {
	phase = array_length(phases);
	_continue = true;
}

if _continue {
	phase ++;
	holdProgress = -infinity;
	textProgress = 0;
	if phase < array_length(phases) {
		var _layer = phases[phase].startLayer;
		if _layer != -1 {
			global.interactionLayer = _layer;
		}
	} else {
		_current = endPhase;
		if global.interactionLayer == InteractionLayers.Tutorial global.interactionLayer = InteractionLayers.Game;
		instance_destroy();
	}
}

obj_controller.gainTowerPower = _current.gainTowerPower
obj_controller.gainSpellPower = _current.gainSpellPower
obj_controller.gainEvilPower = _current.gainEvilPower
obj_controller.gainEvilSpeed = _current.gainEvilSpeed
obj_controller.orbsDespawn = _current.orbsDespawn
obj_controller.towersShoot = _current.towersShoot
obj_controller.enemiesMove = _current.enemiesMove
obj_controller.canPlaceTowers = _current.canPlaceTowers

focusx += (_targetFocusx - focusx) / 16
focusy += (_targetFocusy - focusy) / 16
focusWidth += (_targetFocusWidth - focusWidth) / 16
focusHeight += (_targetFocusHeight - focusHeight) / 16

if textProgress < string_length(_current.text) {
	textProgress++;
	if textProgress % 5 == 0 {
		audio_play_sound(snd_tick,0,false,,,PITCH);
	}
}
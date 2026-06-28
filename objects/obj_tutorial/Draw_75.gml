var _current = phases[phase];

var _guiWidth = display_get_gui_width();
var _guiHeight = display_get_gui_height();

draw_set_color(c_black);
draw_set_alpha(0.5);

var _focusx1 = focusx - focusWidth/2;
var _focusy1 = focusy - focusHeight/2;
var _focusx2 = focusx + focusWidth/2;
var _focusy2 = focusy + focusHeight/2;

draw_rectangle(0,0,_guiWidth,_focusy1,false);
draw_rectangle(0,_focusy1,_focusx1,_focusy2,false);
draw_rectangle(_focusx2,_focusy1,_guiWidth,_focusy2,false);
draw_rectangle(0,_focusy2,_guiWidth,_guiHeight,false);

draw_set_alpha(1);

draw_sprite_ext(spr_textbox, 0, textboxx1, textboxy1, textboxScalex, textboxScaley, 0, c_white, 1)

var _continueCondition = "";

switch _current.continueCondition {
	case ContinueConditions.Click:
		_continueCondition = string("CLICK AND HOLD LMB FOR {0} SECONDS TO CONTINUE",(300-holdProgress)/60)
		break;
	case ContinueConditions.OpenWheel:
		_continueCondition = "CLICK THE WHEEL AT THE BOTTOM"
		break;
	case ContinueConditions.GetTowers:
		_continueCondition = "GET SOME TOWERS BY SPINNING THE WHEEL"
		break;
	case ContinueConditions.GameLayer:
		_continueCondition = "CLICK OFF THE WHEEL TO RETURN TO THE MAP"
		break;
	case ContinueConditions.PlaceTower1:
	case ContinueConditions.PlaceTower2:
		_continueCondition = "CLICK ON A VALID LOCATION TO PLACE THE TOWER"
		break;
	case ContinueConditions.Orbs:
		_continueCondition = "WAIT FOR YOUR TOWERS TO KILL ENEMIES"
		break;
	case ContinueConditions.OrbsPickup:
		_continueCondition = "HOVER YOUR MOUSE OVER ORBS TO PICK THEM UP"
		break;
	case ContinueConditions.Spell:
		_continueCondition = "PRESS RMB TO CAST A SPELL"
		break;
	case ContinueConditions.Slowdown:
		_continueCondition = "PRESS LMB ON SKELLY DAN'S WHEEL TO SLOW IT DOWN"
		break;
	case ContinueConditions.None:
		_continueCondition = "TO END TUTORIAL (AND SKIP ON FUTURE RUNS), PRESS F2"
		break;
}

draw_text_ext(textboxx1 + 16, textboxy1 + 16, string_copy(_current.text,0,textProgress) + "\n[" + _continueCondition + "]",16,textboxWidth - 32);

//draw_rectangle(textboxx1,textboxy1,textboxx2,textboxy2,false)
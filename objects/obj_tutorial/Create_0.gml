enum ContinueConditions {
	Click,
	OpenWheel,
	GetTowers,
	GameLayer,
	PlaceTower1,
	PlaceTower2,
	Orbs,
	OrbsPickup,
	Spell,
	Slowdown
}
enum Foci {
	Textbox,
	Wheel,
	Game,
	Orbs
}

focusx = room_width/2;
focusy = room_height/2;

focusWidth = room_width;
focusHeight = room_height;

phase = 0;

phases = [
	{
		text: "Oh my god, it is the evil dr skelly dan! I knew you'd be up to no good.",
		continueCondition: ContinueConditions.Click,
		focus: Foci.Textbox,
		startLayer: InteractionLayers.Tutorial,
		gainTowerPower: false,
		gainSpellPower: false,
		gainEvilPower: false,
		gainEvilSpeed: false,
		orbsDespawn: false,
		towersShoot: false,
		enemiesMove: false,
		canPlaceTowers: false
	},
	{
		text: "We have to build up our defenses. Click the wheel at the top to spin it.",
		continueCondition: ContinueConditions.OpenWheel,
		focus: Foci.Wheel,
		startLayer: InteractionLayers.Game,
		gainTowerPower: false,
		gainSpellPower: false,
		gainEvilPower: false,
		gainEvilSpeed: false,
		orbsDespawn: false,
		towersShoot: false,
		enemiesMove: false,
		canPlaceTowers: false
	},
	{
		text: "As the wheel spins, you get the ability to place more towers. The wheel spins passively, but you can CLICK + DRAG to spin it faster. Get 2 towers at least.",
		continueCondition: ContinueConditions.GetTowers,
		focus: Foci.Wheel,
		startLayer: -1,
		gainTowerPower: true,
		gainSpellPower: false,
		gainEvilPower: false,
		gainEvilSpeed: false,
		orbsDespawn: false,
		towersShoot: false,
		enemiesMove: false,
		canPlaceTowers: false
	},
	{
		text: "Click off of the wheel to go back to the map.",
		continueCondition: ContinueConditions.GameLayer,
		focus: Foci.Wheel,
		startLayer: -1,
		gainTowerPower: false,
		gainSpellPower: false,
		gainEvilPower: false,
		gainEvilSpeed: false,
		orbsDespawn: false,
		towersShoot: false,
		enemiesMove: false,
		canPlaceTowers: false
	},
	{
		text: "Defensive towers need POWER to operate. The first tower you have will generate power from nearby enemies. Press [LMB] to place it in a valid location. I recommend placing it close to the front line.",
		continueCondition: ContinueConditions.PlaceTower1,
		focus: Foci.Game,
		startLayer: -1,
		gainTowerPower: false,
		gainSpellPower: false,
		gainEvilPower: false,
		gainEvilSpeed: false,
		orbsDespawn: false,
		towersShoot: false,
		enemiesMove: false,
		canPlaceTowers: true
	},
	{
		text: "The next tower you have is a basic artillery tower. I recommend placing it after the power generating tower, somewhere where it can see the enemy's path.",
		continueCondition: ContinueConditions.PlaceTower2,
		focus: Foci.Game,
		startLayer: -1,
		gainTowerPower: false,
		gainSpellPower: false,
		gainEvilPower: false,
		gainEvilSpeed: false,
		orbsDespawn: false,
		towersShoot: false,
		enemiesMove: false,
		canPlaceTowers: true
	},
	{
		text: "Wait for the enemies to get killed by the tower. You can keep an eye on your power in the top left.",
		continueCondition: ContinueConditions.Orbs,
		focus: Foci.Game,
		startLayer: InteractionLayers.Tutorial,
		gainTowerPower: false,
		gainSpellPower: false,
		gainEvilPower: false,
		gainEvilSpeed: false,
		orbsDespawn: false,
		towersShoot: true,
		enemiesMove: true,
		canPlaceTowers: false
	},
	{
		text: "Some killed enemies will drop ORBS. Picking up orbs will let you use a SPELL, a powerful instant-use ability. Hover your mouse around an orb to pick it up.",
		continueCondition: ContinueConditions.OrbsPickup,
		focus: Foci.Orbs,
		startLayer: InteractionLayers.Game,
		gainTowerPower: false,
		gainSpellPower: false,
		gainEvilPower: false,
		gainEvilSpeed: false,
		orbsDespawn: false,
		towersShoot: false,
		enemiesMove: false,
		canPlaceTowers: false
	},
	{
		text: "Press RMB to cast the spell you just rolled.",
		continueCondition: ContinueConditions.Spell,
		focus: Foci.Game,
		startLayer: InteractionLayers.Game,
		gainTowerPower: false,
		gainSpellPower: false,
		gainEvilPower: false,
		gainEvilSpeed: false,
		orbsDespawn: false,
		towersShoot: false,
		enemiesMove: false,
		canPlaceTowers: true
	},
	{
		text: "One more thing. You see the meter on the right? When that fills up, dr skelly dan's army gets stronger. Click on his wheel to the right to slow it down.",
		continueCondition: ContinueConditions.Slowdown,
		focus: Foci.Game,
		startLayer: -1,
		gainTowerPower: false,
		gainSpellPower: false,
		gainEvilPower: false,
		gainEvilSpeed: true,
		orbsDespawn: false,
		towersShoot: false,
		enemiesMove: false,
		canPlaceTowers: false
	},
	{
		text: "One more thing. You see the meter on the right? When that fills up, dr skelly dan's army gets stronger. Click on his wheel to the right to slow it down.",
		continueCondition: ContinueConditions.Slowdown,
		focus: Foci.Game,
		startLayer: -1,
		gainTowerPower: false,
		gainSpellPower: false,
		gainEvilPower: false,
		gainEvilSpeed: true,
		orbsDespawn: false,
		towersShoot: false,
		enemiesMove: false,
		canPlaceTowers: false
	},
	{
		text: "That's about it. I hope you're ready. Survive 10 minutes. Remember to juggle towers, spells, and making sure dan doesn't get too powerful!",
		continueCondition: ContinueConditions.Click,
		focus: Foci.Game,
		startLayer: -1,
		gainTowerPower: false,
		gainSpellPower: false,
		gainEvilPower: false,
		gainEvilSpeed: false,
		orbsDespawn: false,
		towersShoot: false,
		enemiesMove: false,
		canPlaceTowers: false
	}
]

endPhase = {
	text: "",
	continueCondition: ContinueConditions.Click,
	focus: Foci.Game,
	startLayer: -1,
	gainTowerPower: true,
	gainSpellPower: true,
	gainEvilPower: true,
	gainEvilSpeed: true,
	orbsDespawn: true,
	towersShoot: true,
	enemiesMove: true,
	canPlaceTowers: true
}

global.interactionLayer = InteractionLayers.Tutorial;

textProgress = 0;

holdProgress = 0;

var _guiWidth = display_get_gui_width();
var _guiHeight = display_get_gui_height();
textboxx1 = _guiWidth*1/2;
textboxy1 = _guiHeight - 128

textboxx2 = _guiWidth * 7/8;
textboxy2 = _guiHeight - 32;

textboxWidth = textboxx2 - textboxx1;
textboxHeight = textboxy2 - textboxy1;

textboxScalex = textboxWidth / sprite_get_width(spr_textbox);
textboxScaley = textboxHeight / sprite_get_width(spr_textbox);
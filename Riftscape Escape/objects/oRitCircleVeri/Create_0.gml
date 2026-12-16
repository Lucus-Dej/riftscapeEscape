event_inherited();

roomType = "rune";
confirmTxt = "Increased Chance For Rune Chambers";
if (global.meta.roomLvl.pure <= 1) {
	instance_destroy();
}
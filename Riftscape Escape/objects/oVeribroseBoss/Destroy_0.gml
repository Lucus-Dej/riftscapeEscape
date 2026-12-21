// Inherit the parent event
event_inherited();

if (!tempEnem) {
	for (var i = 0; i < array_length(laserArray); i++) {
		var laser = laserArray[i];
		laser.enraged = false;
		laser.setPower(false);	
	}
}
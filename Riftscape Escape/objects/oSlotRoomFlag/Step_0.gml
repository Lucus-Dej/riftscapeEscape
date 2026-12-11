if (instance_exists(oTruePlayer) && distance_to_object(oTruePlayer) < 320 && !gaveHint) {
	oPlayerManager.displayRuneDuration = 240;
	oPlayerManager.runeTxt = "CHAOS BRINGS FREEDOM! SPIN, SPIN, SPIN!";
	gaveHint = true;
}
if (displayDuration > 0) {
	displayDuration--;
	displayText(txt, true);
}
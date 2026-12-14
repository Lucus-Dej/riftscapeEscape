function enhancedArenaConsumableRoll(_mngr, _xBon = 0, _yBon = 0){
	var consumableArray = [oPowerUpLuck, oPowerUpXP];
	var i = irandom(array_length(consumableArray)-1);
	var powerUp = consumableArray[i];
	if (oPlayerManager.hasPowerUpRune) {
		powerUp = oDust;
	}
	with (_mngr) {
		instance_create_layer(x+_xBon, y+_yBon, "Instances", powerUp);
	}
}
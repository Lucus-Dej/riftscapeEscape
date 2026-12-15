function enableEncore(_mngr){
	with (_mngr) {
		show_debug_message("TEST 3");
		active = true;
		powerDoor(RoomID);
		waveLimit += encoreWaves;
		state = waveState.spawning
		startingWeight *= 1.45;
		waveWeight = startingWeight;
		roundsTillBoss = encoreWaves-1;
	}
}
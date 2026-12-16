if (instance_exists(oFloorManager)) {
	if (oFloorManager.floorState == genState.done) {
		if (global.meta.roomLvl.pure <= 1) {
			instance_destroy();
		}
	}
}
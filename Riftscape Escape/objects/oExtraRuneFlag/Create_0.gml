if (global.meta.roomLvl.rune > 1) {
	var spwner = instance_create_layer(x, y, "Instances", oRuneSpawner);
	spwner.RoomID = RoomID;
}
if (ds_exists(damagedList, ds_type_map)) {
    ds_map_destroy(damagedList);
    damagedList = -1;
}
show_debug_message("EXPLOSION ENDING")
if (oPlayerManager.hasCrystalFate && !child) {
	var fateBomb = oChildCrystal;
	if (blood) {
		fateBomb = oChildCrystalEssence
	} 
	var ran1 = instance_create_layer(x+irandom_range(-96, 96), y+irandom_range(-96, 96), "Instances", fateBomb)
	var ran2 = instance_create_layer(x+irandom_range(-96, 96), y+irandom_range(-96, 96), "Instances", fateBomb)
	var ran3 = instance_create_layer(x+irandom_range(-96, 96), y+irandom_range(-96, 96), "Instances", fateBomb)
	var ran4 = instance_create_layer(x+irandom_range(-96, 96), y+irandom_range(-96, 96), "Instances", fateBomb)
	
}

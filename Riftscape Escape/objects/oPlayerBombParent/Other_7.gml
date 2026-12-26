var boom = noone;
switch (type) {
	case bombTypes.basic:
	boom = instance_create_layer(x, y, "Instances", oCrystalBoom);
	break;
	
	case bombTypes.basicChild:
	boom = instance_create_layer(x, y, "Instances", oChildCrystalBoom);
	break;
	
	case bombTypes.blood:
	boom = instance_create_layer(x, y, "Instances", oEssenceCrystalBoom);
	break;
	
	case bombTypes.bloodChild:
	boom = instance_create_layer(x, y, "Instances", oChildCrystalBoomEssence);
	break;
	
	
}
if (boom != noone) {
	boom.damage = damage;
}
if (oItemManager.hasBloodCharm) {
	for (var r = 0; r < 12; r++) {
		var spill = instance_create_layer(x+random_range(-128, 128), y+random_range(-128, 128), "Items", oBloodSpill)
		spill.dmg = damage*0.05;
		var scale = random_range(0.5, 2);
		scale = (image_xscale*0.5)*scale;
		spill.image_xscale = scale;
		spill.image_yscale = scale;
	
	}
}
if (oItemManager.hasIceCharm) {
	var startAng = 0;
	var inc = 60;
	for (var i = 0; i < 6; i++) {
		var snow = instance_create_layer(x, y, "Items", oSnowStorm)
		snow.direction = inc*i;
		snow.speed = 6;
	}
}
if (oPlayerManager.hasCrystalLife) {
	instance_create_layer(x, y, "Items", oCrystalLifeEffect)
}
audio_play_sound_at(aPlayerBoom, x, y, 0, 1, 1, 1, false, 0, global.sfxAudio)
show_debug_message("BOMB ENDING, EXPLOSION STARTING")
instance_destroy();
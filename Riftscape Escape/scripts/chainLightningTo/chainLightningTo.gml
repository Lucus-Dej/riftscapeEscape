function chainLightningAt(_dmg, _from, _dist = 64+global.playerReality*16 ,preserveDmg = true){
	if (instance_exists(_from)) {
		var coll = ds_list_create();
		with (_from) {
			collision_circle_list(_from.x, _from.y, _dist, oEnemy, false, true, coll, false);
		}
		if (ds_list_size(coll) > 0) {
			audio_play_sound_at(aZap, x, y, 0, 0, 0, 0, 0, 2, global.sfxAudio);
			for (var f = 0; f < ds_list_size(coll); f++) {
				var enem = coll[| f];
				if (!instance_exists(_from)) {
					continue;	
				}
				var arc = instance_create_layer(_from.x, _from.y, "Items", oLightningArc);
				arc.host = _from;
				arc.connector = enem;
				if (preserveDmg == damageType.playerLightning) {
					arc.dmg = _dmg*0.5;
				} else {
					arc.dmg = _dmg;
				}
			}
		}
		ds_list_destroy(coll);
	}
}
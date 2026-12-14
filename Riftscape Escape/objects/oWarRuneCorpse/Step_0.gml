if (oPlayerManager.hasWarRune) {
	
	if (shootTimer > 0) {
		shootTimer--;
	} else {
		bulletFireAt(x, y, oTruePlayer, 6, 20, oBadBullet, id);
		shootTimer = shootCooldown;
	}
	if (linkTimer > 0) {
		linkTimer--;
	} else {
		linkTimer = linkCooldown;
		ds_list_clear(warRuneList);
		collision_circle_list(x, y, 256, oEnemy, false, true, warRuneList, true);
		for (var i = 0; i < ds_list_size(warRuneList); i++) {
			var b = warRuneList[| i];
			if (b.sub) {
				continue;
			}
			var makeLink = true;
			var len = array_length(links);
			for (var j = 0; j < len; j++) {
				var l = links[j];
				
				if (!instance_exists(l)) {
					continue;
				}
				
				if (l.host == b || l.connector == b) {
					makeLink = false;
					break;
				}
			}
			
			if (array_length(links) > maxLinks) {
				makeLink = false;
			}
			if (makeLink) {
				//other.connected = true;
				var link = instance_create_layer(x, y, "Instances", oWarRuneConnector);
				array_push(links, link)
				array_push(b.links, link)
				link.host = id;
				link.connector = b;
			}
		}
	}
}
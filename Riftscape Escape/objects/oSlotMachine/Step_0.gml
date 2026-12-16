if (collisionTimer > 0) {
	collisionTimer--;
	displayDuration = collisionTimer;
	
	displayText(txt, true);
}
if (instance_exists(oTruePlayer)) {
	
	var dist = point_distance(x, y, oTruePlayer.x, oTruePlayer.y);
	
	if (dist < 96 && keyboard_check_pressed(vk_space) && !exploded && collisionTimer <= 0) {
		if (!clearedRoom) {
			clearedRoom = true;
			with (oRoomManager) {
				if (RoomID == other.RoomID) {
					revealFlag = true;
					discovered = true;
					unpowerDoor(RoomID, true)
					//hinted = true;
				}
			}
		}
		if (global.healthPenalty > 0.1) {
			global.healthPenalty -= 0.025;
		} else if (!global.meta.challenges.gotItemSacDagger) {
			global.meta.challenges.gotItemSacDagger = true;
			showChallenge("gotItemSacDagger")
		}
		
	
		doSlotEffect(id);
		var t = irandom_range(1, 100);
		if (failChance > t) {
				audio_play_sound_at(aPlayerBoom, x, y, 0, global.maxHearingDist, global.dropOffStarting, global.audioMultiplier, false, 1, global.sfxAudio)
			if (global.meta.roomLvl.slots >= 2 && !savedFromExplosion) {
				savedFromExplosion = true;
				failChance = 50;
			} else {
				exploded = true;
				sprite_index = sSlotMachineExploded;
				switch (global.difficulty) {
					case 1:
					global.lifestats.slotsProgressed += 0.5;
					break;
		
					case 2:
					global.lifestats.slotsProgressed++;
					break;
		
					case 3:
					global.lifestats.slotsProgressed += 1.5;
					break;
		
					case 4:
					global.lifestats.slotsProgressed += 2;
					break
				}
				checkRoomLevelProg("slots");
				doSlotEffect(id);
			}
			
		} else {
			failChance += 10;
		}
	}
}

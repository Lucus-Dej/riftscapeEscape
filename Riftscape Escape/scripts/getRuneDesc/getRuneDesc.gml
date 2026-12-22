function getRuneDesc(_rune){
	//if (array_contains(oPlayerManager.activeRuneArray, _rune)) {
	//	sprite_index = sNullRune;
	//	return "Dull Rune: No Effect; No Reward";
	//}
	var runeDesc = "";
	switch (_rune) {
		case oWarRune:
		desc = "War Rune: Enemies Enemies Drop Linking Crystal On Death";
		break;
		case oPestRune:
		desc = "Pestilence Rune: Enemies Spawn Homing Flies On Death";
		break;
		case oFamineRune:
		desc = "Famine Rune: Blood Heals For Less And Decays Faster";
		break;
		case oDeathRune: 
		desc = "Death Rune: Summon A Persistent Specter That Will Deal Half Your Health On Contact";
		break;
		case oConquestRune:
		desc = "Conquest Rune: Gain The Effects Of All Runes";
		break;
		case oBloodRune:
		desc = "Blood Rune: Leave A Trail Of Acidic Blood That Damages You On Contact";
		break;
		case oFirstPRune:
		desc = "First Person Rune: An Adjustment To Your View";
		break;
		case oItemDenyRune:
		desc = "Denial Rune:  Two Random Rare+ Items Are Disabled At Start Of Room";
		break;
		case oPowerUpRune:
		desc = "Power Up Rune: Power Ups No Longer Spawn";
		break;
		case oVeribroseRune:
		desc = "Verirbose's Rune: Boss Door Is Locked Until Floor Completion. Minimap Is Disabled";
		break;
		case oTorzolRune:
		desc = "Torzol's Rune: Up To 40% Of Health Is Drained Over Time";
		break;
		case oVirstRune:
		desc = "Virst's Rune: All Items Are Randomized At Start Of Floor";
		break;
		case oBossRune:
		desc = "Boss Rune: Chance For Bosses To Spawn In Normal Rooms";
		break;
		case oTrapRune:
		desc = "Trap Rune: Traps Activate And Fire Much Quicker";
		break;
		case oKrostRune:
		desc = "Krost's Rune: Movement Speed Is Reduced Inside Combat";
		break;
		case oDullRune:
		desc = "Dull Rune: No Effect; No Reward";
		break;
		case oAlextraRune:
		desc = "Alextra's Rune: Your Vision Is Reduced";
		break;
		case oBossDropRune:
		desc = "Poor Man's Rune: Bosses No Longer Drop Items";
		break;
		case oBulletRangeRune:
		desc = "Decay Rune: Bullet Existance Time Is Halved";
		break;
		case oExplosiveRune:
		desc = "Explosive Rune: Enemies Drop An Explosive On Death";
		break;
		case oLifestealRune:
		desc = "Lifesteal Rune: Bullet Lifesteal Is Disabled";
		break;
		case oLuckRune:
		desc = "Luck Rune: Luck Is Massively Reduced";
		break;
		case oOverhealthRune:
		desc = "Overhealth Rune: Overhealth No Longer Regens Over Time";
		break;
		case oXPReducedRune:
		desc = "XP Rune: XP Gain Is Halved";
		break;
		case oSifterRune:
		desc = "Sifter's Rune: Ability Charge Drains Over Time. Absorb Rift Puddles To Charge Them";
		break;
	}
	return desc;
}

function enableRune(_rune){
	switch (_rune) {
		case oWarRune:
		oPlayerManager.hasWarRune = true;
		break;
		case oPestRune:
		oPlayerManager.hasPestRune = true;
		break;
		case oFamineRune:
		oPlayerManager.hasFamineRune = true;
		break;
		case oDeathRune: 
		oPlayerManager.hasDeathRune = true;
		break;
		case oConquestRune:
		oPlayerManager.hasConquestRune = true;
		for (var i = array_length(oPlayerManager.validRuneArray)-1; i > 0; i--) {
			enableRune(oPlayerManager.validRuneArray[i]);
		}
		array_resize(oPlayerManager.validRuneArray, 0);
		break;
		case oBloodRune:
		oPlayerManager.hasBloodRune = true;
		break;
		case oFirstPRune:
		oPlayerManager.hasFirstPRune = true;
		with (oCamera) {
			window_mouse_set_locked(true);
			cam = camera_create_view(0, 0, global.resW, global.resH);
			view_enabled = true;
			view_visible[0] = true;
			view_camera[0] = cam;

			projMat = matrix_build_projection_perspective_fov(80, -global.resW/global.resH, 3, 3000);
			camera_set_proj_mat(cam, projMat);
			draw_clear_alpha(c_black, 0);
		}
		start3d()
		break;
		case oItemDenyRune:
		oPlayerManager.hasItemDenyRune = true;
		break;
		case oPowerUpRune:
		oPlayerManager.hasPowerUpRune = true;
		break;
		case oVeribroseRune:
		oPlayerManager.hasVeribroseRune = true;
		break;
		case oTorzolRune:
		oPlayerManager.hasTorzolRune = true;
		break;
		case oVirstRune:
		oPlayerManager.hasVirstRune = true;
		break;
		case oBossRune:
		oPlayerManager.hasBossRune = true;
		break;
		case oTrapRune:
		oPlayerManager.hasTrapRune = true;
		break;
		case oKrostRune: 
		oPlayerManager.hasKrostRune = true;
		oPlayerManager.krostRuneDebuff = 1.4;
		break;
		case oAlextraRune:
		oPlayerManager.hasAlextraRune = true;
		oLightManager.darkLevel = 1;
		break;
		case oBossDropRune:
		oPlayerManager.hasBossDropRune = true;
		break;
		case oBulletRangeRune:
		oPlayerManager.hasBulletRangeRune = true;
		break;
		case oExplosiveRune:
		oPlayerManager.hasExplosiveRune = true;
		break;
		case oLifestealRune:
		oPlayerManager.hasLifestealRune = true;
		break;
		case oLuckRune:
		oPlayerManager.hasLuckRune = true;
		oItemManager.luckBonus -= 15;
		break;
		case oOverhealthRune:
		oPlayerManager.hasOverhealthRune = true;
		break;
		case oXPReducedRune:
		oPlayerManager.hasXPRune = true;
		oPlayerManager.xpRuneReduction = 2;
		break;
		case oSifterRune:
		oPlayerManager.hasSifterRune = true;
		break;
	}
}
function disableRune(_rune){
	switch (_rune) {
		case oDeathRune:
		oPlayerManager.hasDeathRune = false;
		if (instance_exists(oDeathRuneSpecter)) {
			instance_destroy(oDeathRuneSpecter);
		}
		break;
		case oWarRune:
		oPlayerManager.hasWarRune = false;
		break;
		case oPestRune:
		oPlayerManager.hasPestRune = false;
		break;
		case oFamineRune:
		oPlayerManager.hasFamineRune = false;
		break;
		case oBloodRune:
		oPlayerManager.hasBloodRune = false;
		break;
		case oFirstPRune:
		oPlayerManager.hasFirstPRune = false;
		break;
		case oItemDenyRune:
		oPlayerManager.hasItemDenyRune = false;
		break;
		case oPowerUpRune:
		oPlayerManager.hasPowerUpRune = false;
		break;
		case oSifterRune:
		oPlayerManager.hasSifterRune = false;
		case oVeribroseRune:
		oPlayerManager.hasVeribroseRune = false;
		break;
		case oTorzolRune:
		oPlayerManager.hasTorzolRune = false;
		break;
		case oVirstRune:
		oPlayerManager.hasVirstRune = false;
		break;
		case oBossRune:
		oPlayerManager.hasBossRune = false;
		break;
		case oTrapRune:
		oPlayerManager.hasTrapRune = false;
		break
		case oKrostRune:
		oPlayerManager.hasKrostRune = false;
		oPlayerManager.krostRuneDebuff = 1;
		break;
		case oAlextraRune:
		oPlayerManager.hasAlextraRune = false;
		oLightManager.darkLevel = 0.5;
		break;
		case oBossDropRune:
		oPlayerManager.hasBossDropRune = false;
		break;
		case oBulletRangeRune:
		oPlayerManager.hasBulletRangeRune = false;
		break;
		case oExplosiveRune:
		oPlayerManager.hasExplosiveRune = false;
		break;
		case oLifestealRune:
		oPlayerManager.hasLifestealRune = false;
		break;
		case oLuckRune:
		oPlayerManager.hasLuckRune = false;
		oItemManager.luckBonus += 15;
		break;
		case oOverhealthRune:
		oPlayerManager.hasOverhealthRune = false;
		break;
		case oXPReducedRune:
		oPlayerManager.hasXPRune = false;
		break;
	}
}
	
function searchAndSpawnRune(_posX, _posY, _caller) {
	var rune = noone;
	if (array_length(oPlayerManager.validRuneArray) > 0) {
		show_debug_message("valid runes are: ", oPlayerManager.validRuneArray)
		show_debug_message("spawned runes are: ", oPlayerManager.spawnedRuneArray)
		var runeIndex = irandom(array_length(oPlayerManager.validRuneArray)-1);
		var tempRune = oPlayerManager.validRuneArray[runeIndex];
		rune = instance_create_layer(_posX, _posY, "Instances", tempRune);
		show_debug_message(tempRune)
		rune.host = _caller;
		rune.index = runeIndex;
		rune.RoomID = _caller.RoomID;
		array_delete(oPlayerManager.validRuneArray, runeIndex, 1);
		array_push(oPlayerManager.spawnedRuneArray, tempRune);
	}
	
	if (rune == noone) {
		rune = instance_create_layer(_posX, _posY, "Instances", oDullRune);
	}
	return rune;
}
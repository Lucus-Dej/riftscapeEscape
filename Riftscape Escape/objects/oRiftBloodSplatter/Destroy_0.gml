if (canHeal) {
	oItemManager.rifterBugCheck = true;
	if (oPlayerManager.hasSifterRune) {
		sifterRuneAbilityUpdate();
	}
	var heal = global.lifesteal*9*image_xscale*0.8;
	healPlayer(heal, true);
	if (oPlayerManager.inOverhealth) {
		if (oPlayerManager.overhealthTimer < 100) {
			oPlayerManager.overhealthTimer += 6*image_xscale+global.playerEssence*0.3;
		} else {
			oPlayerManager.overhealthTimer += 2*image_xscale+global.playerEssence*0.1;
		}	
	} else if (oPlayerManager.overHealthOverheated) {
		oPlayerManager.overhealthSuperTimer -= 3*image_xscale+global.playerEssence+45;
	}
	if (oItemManager.hasVeribroseEssence) {
		oPlayerManager.trueCrit = true;
	}
	if (oItemManager.hasKrostEssence) {
		if (oPlayerManager.krostEssenceSpeedBouns <= 2) {
			oPlayerManager.krostEssenceSpeedBouns += 0.45;
		}
		
	}
}
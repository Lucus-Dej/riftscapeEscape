function useChargeItem(){
	if (global.currentCharges >= global.itemCharges && global.chargeItem != noone) {
		
	switch (global.chargeItem.object_index) {
		
			case oFreedom:
			global.playerCanFly = true;
			oItemManager.freedomFlyFlag = true;
			break;
			
			case oFreedomPage:
			global.playerCanFly = true;
			oItemManager.freedomFlyFlag = true;
			global.chargeItem = noone;
			break;
			
			case oDictionaryCharge:
			global.itemCharges += 3;
			var i = irandom_range(1, 6);
			switch (i) {
				case 1:
				realityUp();
				break;
			
				case 2:
				lifeUp();
				break;
			
				case 3:
				essenceUp();
				break;
			
				case 4:
				timeUp();
				break;
			
				case 5:
				fateUp();
				break;
			
				case 6:
				thoughtUp();
				break;
			}
			break;
			
			case oDictionaryPage:
			var f = irandom_range(1, 6);
			switch (f) {
				case 1:
				realityUp();
				break;
			
				case 2:
				lifeUp();
				break;
			
				case 3:
				essenceUp();
				break;
			
				case 4:
				timeUp();
				break;
			
				case 5:
				fateUp();
				break;
			
				case 6:
				thoughtUp();
				break;
			}
			global.chargeItem = noone;
			break;
			
			case oConductivityDummies:
			with (oEnemy) {
				if (!sub) {
					instance_create_layer(x, y, "Instances", oLightningBolt);
				}
			}
			break;
			
			case oConductivityDummiesPage:
			with (oEnemy) {
				var l = irandom_range(1, 2)
				if (!sub && l == 2) {
					instance_create_layer(x, y, "Instances", oLightningBolt);
				}
			}
			global.chargeItem = noone;
			break;
			
			case oThePathForward:
			//dropID = instance_create_layer(x, y, "Instances", oItemFlag);
			var newItem = rollItem(true,,,10);
			instance_create_layer(oTruePlayer.x, oTruePlayer.y, "Instances", newItem);
			global.itemCharges += 6;
			break;
			
			case oPathForwardPage:
			//dropID = instance_create_layer(x, y, "Instances", oItemFlag);
			var newerItem = rollItem(true,,,2);
			instance_create_layer(oTruePlayer.x, oTruePlayer.y, "Instances", newerItem);
			global.chargeItem = noone;
			break;
		
			case oDeathBook:
			with (oEnemy) {
				enemyTakeDamage(15, id, , true, damageType.playerBlood)
			}
			break;
			
			case oDeathPage:
			with (oEnemy) {
				enemyTakeDamage(5, id, , true, damageType.playerBlood)
			}
			global.chargeItem = noone;
			break;
			
			case oHarvestBook:
			for (var fq = 0; fq < 8; fq++) {
				var summon = instance_create_layer(oTruePlayer.x, oTruePlayer.y, "Instances", oMinionHarvestBlocker);
				summon.orbitAngle = fq*45;
			}
			with (oMinionHarvestBlocker) {
				init = true;
			}
			break;
			
			case oHarvestPage:
			for (var fe = 0; fe < 4; fe++) {
				var summon = instance_create_layer(oTruePlayer.x, oTruePlayer.y, "Instances", oMinionHarvestBlocker);
				summon.orbitAngle = fe*90;
			}
			with (oMinionHarvestBlocker) {
				init = true;
			}
			global.chargeItem = noone;
			break;
		
			case oDreamsBook:
			room_goto(hordeSurvival);
			global.chargeItem = noone;
			break;
			
			case oDreamsPage:
			room_goto(room);
			global.chargeItem = noone;
			break;
		
			case oBlackHoleCharge:
			instance_create_layer(oTruePlayer.x, oTruePlayer.y, "Items", oChargeBlackHole);
			break;
			case oCriminalRecord:
			oItemManager.flagNextShopItemFree = true;
			break;
			
			case oFlipsideBook:
			oItemManager.luckBonus *= -1;
			break;
			
			case oFlipsidePage:
			oItemManager.luckBonus *= -1;
			global.chargeItem = noone;
			break;
			
			case oCriminalRecordPage:
			oItemManager.flagNextShopItemDiscount = true;
			global.chargeItem = noone;
			break;
			
			case oBlackHolePage:
			instance_create_layer(oTruePlayer.x, oTruePlayer.y, "Items", oChargeBlackHole);
			global.chargeItem = noone;
			break;
		
			case oFoolsGold:
			if (oItemManager.foolsGoldItem != noone) {
				itemRemove(oItemManager.foolsGoldItem);
			}
			var foolsItem = rollItem(true, itemSearchType.foolsGold);
			itemAdd(foolsItem);
			oItemManager.foolsGoldItem = foolsItem;
			oItemManager.foolsGoldTimer = 1;
			show_debug_message(oItemManager.foolsGoldItem)
			break;
			
			case oFoolsGoldPage:
			if (oItemManager.foolsGoldItem != noone) {
				itemRemove(oItemManager.foolsGoldItem);
			}
			var foolsItem1 = rollItem(true, itemSearchType.foolsGold);
			itemAdd(foolsItem1);
			oItemManager.foolsGoldItem = foolsItem1;
			oItemManager.foolsGoldTimer = 1;
			show_debug_message(oItemManager.foolsGoldItem)
			global.chargeItem = noone;
			break;
			
			case oPocketCasino:
			doSlotEffect(oTruePlayer)
			break;
			case oPocketCasinoPage:
			doSlotEffect(oTruePlayer)
			global.chargeItem = noone;
			break;
			
			case oPortalBook:
			var num = instance_number(oPortalBookPortal)
			if (!instance_exists(oItemManager.portalbook.portal1)) {
				oItemManager.portalbook.portal1 = instance_create_layer(oTruePlayer.x, oTruePlayer.y, "Items", oPortalBookPortal);
				oItemManager.portalbook.portal1.portalId = 1; 
			} else if (!instance_exists(oItemManager.portalbook.portal2)) {
				oItemManager.portalbook.portal2 = instance_create_layer(oTruePlayer.x, oTruePlayer.y, "Items", oPortalBookPortal);
				oItemManager.portalbook.portal2.portalId = 2; 
			}
		
			break;
		
		}
		global.currentCharges = 0;
	}
}
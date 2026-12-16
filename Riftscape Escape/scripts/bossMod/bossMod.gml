function bossMod(_enem){
	with _enem {
		if (_enem.isBoss) {
			return;
		} else {
			_enem.isBoss = true;
		}
		switch object_index {
			case oEnemBat:
			dmgMult = 2;
			speedMult = 3;
			hpMult = 2;
			cooldownMult = 2.5;
			baseXscale += 1;
			baseYscale += 1;
			break;
			case oEnemCavesSludger:
			dmgMult = 2;
			speedMult = 2.2;
			hpMult = 1.2;
			cooldownMult = 1.25;
			baseXscale += 1;
			baseYscale += 1;
			break;
			case oEnemSpider:
			dmgMult = 1.3;
			speedMult = 3;
			hpMult = 2;
			cooldownMult = 1.2;
			baseXscale += 1;
			baseYscale += 1;
			break;
			case oEnemExplosiveSpider:
			dmgMult = 1.3;
			speedMult = 1.3;
			hpMult = 3;
			cooldownMult = 2;
			baseXscale += 1;
			baseYscale += 1;
			break;
			case oEnemExplosiveBat:
			dmgMult = 1.3;
			speedMult = 1.3;
			hpMult = 3;
			cooldownMult = 2;
			baseXscale += 1;
			baseYscale += 1;
			break;
			case oEnemCaveSpider:
			dmgMult = 1.3;
			speedMult = 2;
			hpMult = 2;
			cooldownMult = 1.2;
			baseXscale += 1;
			baseYscale += 1;
			break;
			case oEnemDesertSanke:
			dmgMult = 1.3;
			speedMult = 2
			hpMult = 2;
			cooldownMult = 1.2;
			baseXscale += 1;
			baseYscale += 1;
			break;
			case oEnemDesertBiter:
			dmgMult = 2.3;
			speedMult = 2
			hpMult = 2;
			cooldownMult = 2;
			baseXscale += 1;
			baseYscale += 1;
			break;
			case oEnemDesertWasp:
			dmgMult = 1.1;
			speedMult = 0.7
			hpMult = 3;
			cooldownMult = 2.5;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oCavesStoneGolem:
			dmgMult = 1.3;
			speedMult = 1.2;
			hpMult = 4.5;
			rageBreak *= hpMult*0.6;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oEnemMiniMummy:
			dmgMult = 2;
			speedMult = 1.3;
			hpMult = 3;
			cooldownMult = 2;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oWastelandFireSpirit:
			hpMult = 2;
			cooldownMult = 2;
			speedMult = 1.5;
			dmgMult =  2;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oWaspHive:
			speedMult = 2;
			hpMult = 2;
			phasePoint1 *= hpMult;
			baseXscale += 1;
			baseYscale += 1;
			
			break;
			
			case oEnemMotherCaveSpider:
			dmgMult = 2;
			speedMult = 1.7;
			hpMult = 3.1;
			count *= 2;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oEnemSnakeJoke:
			break;
			case oEnemCentiHead:
			dmgMult = 2;
			speedMult = 1.1;
			hpMult = 4;
			bodyCount *= 12;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oEnemBigBat:
			dmgMult = 2;
			speedMult = 2.5;
			hpMult = 3;
			cooldownMult = 2;
			baseXscale += 2;
			baseYscale += 2;
			break;
			
			case oWastelandBurner:
			dmgMult = 4;
			speedMult = 1.2;
			baseXscale += 1.5;
			baseYscale += 1.5;
			break;
			
			case oWastelandSpitter:
			dmgMult = 1.2;
			hpMult = 5;
			speedMult = 1.2;
			cooldownMult = 3;
			baseXscale += 1.5;
			baseYscale += 1.5
			break;
			
			case oEnemSandSniper:
			dmgMult = 1.5;
			speedMult = 1.8;
			hpMult = 3;
			cooldownMult = 3;
			baseXscale += 1.5;
			baseYscale += 1.5;
			break;
			
			case oEnemTurret:
			dmgMult = 2;
			speedMult = 1.8;
			hpMult = 3;
			cooldownMult = 2;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oEnemBig:
			baseXscale += 2;
			baseYscale += 2;
			dmgMult = 2;
			speedMult = 1.1;
			hpMult = 3;
			cooldownMult = 2;
			break;
			
			case oWastelandFireRunner:
			hpMult = 1.6;
			dmgMult = 2.5;
			phasePoint1 *= hpMult;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oBoss:
			hpMult = 1.7;
			dmgMult = 1.2;
			cooldownMult = 2;
			phasePoint1 *= hpMult;
			baseXscale += 2;
			baseYscale += 2;
			break;
			
			case oBoss2:
			hpMult = 2.4;
			dmgMult = 1.1;
			cooldownMult = 1.7;
			phasePoint1 *= hpMult;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oBoss3:
			hpMult = 2.5;
			dmgMult = 1.3;
			phasePoint1 *= hpMult;
			cooldownMult = 2;
			break;
			
			case oDesertSlammer:
			hpMult = 3;
			dmgMult = 1.5;
			cooldownMult = 4;
			phasePoint1 *= hpMult;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oMiniBoss:
			hpMult = 1.3;
			dmgMult = 1.3;
			cooldownMult = 3.6;
			speedMult = 1.4;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oMiniBoss2:
			hpMult = 1.5;
			dmgMult = 1.35;
			cooldownMult = 2.2;
			speedMult = 1.1;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oMiniBoss3:
			hpMult = 1.7;
			dmgMult = 2.3;
			cooldownMult = 1.2;
			phasePoint1 *= hpMult;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oRifterTank:
			hpMult = 2.5;
			dmgMult = 1.2;
			cooldownMult = 5;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oMummy:
			hpMult = 1.25;
			dmgMult = 1.1;
			phasePoint1 *= hpMult;
			phasePoint2 *= hpMult;
			break;
			
			case oWastelandDestroyer:
			hpMult *= 1.25;
			phasePoint1 *= hpMult;
			phasePoint2 *= hpMult;
			baseXscale += 0.5;
			baseYscale += 0.5;
			break;
			
			case oPlainsShooter:
			dmgMult = 1.5;
			baseXscale += 0.5;
			baseYscale += 0.5;
			break;
			
			case oRifterSlammer:
			hpMult = 2.5;
			dmgMult = 1.3;
			cooldownMult = 2;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oRifterSpitter:
			hpMult = 2.5;
			dmgMult = 1.3;
			cooldownMult = 4;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oRifterSniper:
			hpMult = 2;
			dmgMult = 1.3;
			cooldownMult = 1.3;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oEnemRifterSpider:
			hpMult = 2;
			dmgMult = 1.3;
			speedMult = 2;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oRifterDrone:
			hpMult = 7;
			dmgMult = 2;
			speedMult = 2;
			cooldownMult = 1.5;
			baseXscale += 1;
			baseYscale += 1;
			break;
			case oEnemLibraryBookGhost:
			hpMult = 5;
			dmgMult = 2;
			speedMult = 2;
			cooldownMult = 1.5;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oEnemLibraryExplosivneBook:
			hpMult = 2;
			dmgMult = 2;
			speedMult = 2;
			cooldownMult = 1.5;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oEnemLibraryPaperGunner:
			hpMult = 2;
			dmgMult = 2;
			speedMult = 0.8;
			cooldownMult = 1.2;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oEnemLibraryFatedSoul:
			hpMult = 3;
			dmgMult = 2;
			speedMult = 4;
			cooldownMult = 1.2;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oEnemVerirboseCultist:
			hpMult = 3;
			dmgMult = 2;
			speedMult = 1.5;
			cooldownMult = 1.3;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oPlainsFly:
			hpMult = 2;
			speedMult = 1.2;
			cooldownMult = 1.3;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oTinyPlainsFly:
			speedMult = 2;
			cooldownMult = 2;
			break;
			
			case oTorzling:
			speedMult = 1.2;
			hpMult = 3;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oEnemPlainsCrawler:
			hpMult = 2;
			dmgMult = 2;
			baseXscale += 1;
			baseYscale += 1;
			break;
			
			case oEnemPlainsFloralTrap:
			hpMult = 1.5;
			dmgMult = 1.2;
			baseXscale += 1;
			baseYscale += 1;
			maxScaleBonus += 3;
			break;
			
			case oRifterKing:
			break;
			
		}
		//event_user(13);
	}
}

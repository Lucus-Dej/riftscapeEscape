function checkRoomLevelProg(_room){
	switch (_room) {
		case "rune":
		switch (global.meta.roomLvl.rune) {
			case 0: // testing to get to first upgrade
			if (global.lifestats.runeProgressed >= 25) {
				global.meta.roomLvl.rune = 1;
			}
			break;
			
			case 1: // testing to get to second upgrade
			if (global.lifestats.runeProgressed >= 50) {
				global.meta.roomLvl.rune = 2;
			}
			break;
			
			case 2: // testing to get to third upgrade
			if (global.lifestats.runeProgressed >= 100) {
				global.meta.roomLvl.rune = 3;
			}
			break;
			
		}
		break;
		
		case "shop":
			switch (global.meta.roomLvl.shop) {
			case 0: // testing to get to first upgrade
			if (global.lifestats.shopProgressed >= 100) {
				global.meta.roomLvl.shop = 1;
			}
			break;
			
			case 1: // testing to get to second upgrade
			if (global.lifestats.shopProgressedProgressed >= 250) {
				global.meta.roomLvl.shop = 2;
			}
			break;
			
			case 2: // testing to get to third upgrade
			if (global.lifestats.shopProgressedProgressed >= 500) {
				global.meta.roomLvl.shop = 3;
			}
			break;
			
		}
		break;
		
		case "arena":
		switch (global.meta.roomLvl.arena) {
			case 0: // testing to get to first upgrade
			if (global.lifestats.arenaProgressed >= 10) {
				global.meta.roomLvl.arena = 1;
			}
			break;
			
			case 1: // testing to get to second upgrade
			if (global.lifestats.arenaProgressed >= 25) {
				global.meta.roomLvl.arena = 2;
			}
			break;
			
			case 2: // testing to get to third upgrade
			if (global.lifestats.arenaProgressed >= 50) {
				global.meta.roomLvl.arena = 3;
			}
			break;
			
		}
		break;
		
		case "ritual":
		switch (global.meta.roomLvl.ritual) {
			case 0: // testing to get to first upgrade
			if (global.lifestats.ritualProgressed >= 25) {
				global.meta.roomLvl.ritual = 1;
			}
			break;
			
			case 1: // testing to get to second upgrade
			if (global.lifestats.ritualProgressed >= 50) {
				global.meta.roomLvl.ritual = 2;
			}
			break;
			
			case 2: // testing to get to third upgrade
			if (global.lifestats.ritualProgressed >= 100) {
				global.meta.roomLvl.ritual = 3;
			}
			break;
			
		}
		break;
		
		case "pure":
		switch (global.meta.roomLvl.pure) {
			case 0: // testing to get to first upgrade
			if (global.lifestats.purificationProgressed >= 25) {
				global.meta.roomLvl.pure = 1;
			}
			break;
			
			case 1: // testing to get to second upgrade
			if (global.lifestats.purificationProgressed >= 50) {
				global.meta.roomLvl.pure = 2;
			}
			break;
			
			case 2: // testing to get to third upgrade
			if (global.lifestats.purificationProgressed >= 100) {
				global.meta.roomLvl.pure = 3;
			}
			break;
			
		}
		break;
		
		case "slots":
		switch (global.meta.roomLvl.slots) {
			case 0: // testing to get to first upgrade
			if (global.lifestats.slotsProgressed >= 25) {
				global.meta.roomLvl.slots = 1;
			}
			break;
			
			case 1: // testing to get to second upgrade
			if (global.lifestats.slotsProgressed >= 50) {
				global.meta.roomLvl.slots = 2;
			}
			break;
			
			case 2: // testing to get to third upgrade
			if (global.lifestats.slotsProgressed >= 100) {
				global.meta.roomLvl.slots = 3;
			}
			break;
			
		}
		break;
		
		
	}
}
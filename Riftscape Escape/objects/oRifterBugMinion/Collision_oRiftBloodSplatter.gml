other.decayRate = 0.1;

if (!array_contains(bloodArray, other.id)) {
	if (oItemManager.hasLostCrown) {
		healNum += (global.lifesteal*9*image_xscale*0.8)*0.85;
	} else {
		healNum += (global.lifesteal*9*image_xscale*0.8)*0.6;
	}
	
	array_push(bloodArray, other.id);
	array_push(timeArray, 0);
}
if (healNum > 1) {
	if (oPlayerManager.inOverhealth) {
		oPlayerManager.overhealthTimer++;
	} else { 
		oPlayerManager.overhealthSuperTimer -= 2;
		healPlayer(1);
	}
	healNum--;
}
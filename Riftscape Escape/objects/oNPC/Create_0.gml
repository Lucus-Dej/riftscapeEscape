enum npcList {
	krostNPC,
	sifterNPC,
	alextraNPC,
	veriNPC,
	virstNPC,
	torzNPC,
	connor,
	keys,
	
	blank,
}
maxAlpha = 1;
isLightExcluded = false;
identity = npcList.blank;
index = 0;
maxDist = 256;
dialArray = [];
newToSay = true;
sprs = {
	idle: sBars,
	talking: sBars,
}
image_xscale = 2;
image_yscale = 2;


runDial = function (_index) {
	if (_index < array_length(dialArray)) {
		var txt = dialArray[_index];
		index++;
		oPlayerManager.runeTxt = txt;
		oPlayerManager.displayRuneDuration = 180;
	}
	
}
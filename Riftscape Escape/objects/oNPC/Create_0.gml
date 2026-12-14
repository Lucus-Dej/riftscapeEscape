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
isLightExcluded = false;
identity = npcList.blank;
index = 0;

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
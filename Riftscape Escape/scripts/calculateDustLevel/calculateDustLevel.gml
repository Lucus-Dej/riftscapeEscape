function calculateDustLevel(_dustNum){
	var dustStart = 10;
	var level = 1;
	var mult = 1.3;
	var dustCopy = 0
	while (_dustNum > 0) {
		if (_dustNum >= dustStart) {
			level++;
			dustStart*=mult;
		}
		_dustNum --;
	}
	show_debug_message("ACCOUNT LEVEL: "+string(level));
	show_debug_message("LEFTOVER: "+string(_dustNum));
}
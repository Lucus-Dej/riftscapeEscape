level = 1;
veriRuneCheck = false;
challengeDoorID = -2;
retryCount = 0;
doorList = ds_list_create();
doorCount = 1;
IDCount = 1;
bossRoomSlain = false;
debugFloorGrids = [];
global.roomQueue = ds_queue_create();
global.roomStack = ds_stack_create();
currentRequest = noone;
doorTimer = 12;

fakeRooms = [];
validForLong = [];
validForTall = [];
validForNormal = [];

enum genState {
	idle, 
	generating, 
	complete, 
	checkingDoors,
	buildingSpecialRooms,
	runRoomManagers,
	done
}
evilRoomFlag = false;
floorState = genState.idle;
bossDoorArray = [];
bossRoomID = -1;
done = false;
doorStart = false;
levelArray = [caves0, caves01, f3]
startingIndex = 0;
nextLevel = levelArray[startingIndex];
initGenComplete = false;
switch (room) {
	case desert0:
	//changeTrack(desertTemples)
	break;
	
	case d1:
	//changeTrack(aDesertTheme2)
	
	case kingdom0:
	//changeTrack(aLongDrawnBreath)
	break;
}
floorCompleteFlag = false;
roomManagerArray = [];
veribroseLockArray = [];
reflectiveGemUnlockCheck = true;
if (!global.meta.challenges.gotItemSwordConquest && room == desert0 && oPlayerManager.hasConquestRune) {
	showChallenge("gotItemSwordConquest");
	global.meta.challenges.gotItemSwordConquest = true;
}
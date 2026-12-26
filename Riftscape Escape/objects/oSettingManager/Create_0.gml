global.do3d = false;
global.musicAudio = 0.2;
global.sfxAudio = 0.5;
global.difficulty = 2;
global.gameSteps = 0;
global.inCombat = false;
global.resH = 720;
global.resW = 1280;
global.gameSeconds = 0;
global.gameMinutes = 0;
global.gameHours = 0;
enum dustBuyType {
	roomUpgrades, 
	upgrades
}
restartRunKey = keyboard_check(ord("L"));
restartRunTime = 30;
restartRunCurrent = 0;
global.lifestats = {
	xp: 0,
	timePlayedInSeconds: 0,
	
	dust: 0,
	coverBroken: 0,
	simpleSkipped: 0,
	enemKilledHoming: 0,
	
	
	// room leveling stuff
	slotsProgressed: 0,
	purificationProgressed: 0,
	runeProgressed: 0,
	ritualProgressed: 0,
	arenaProgressed: 0,
	shopProgressed: 0,
	confluxProgressed: 0,
	
	hintsBought: {},
}
queueEvilRuneAdd = false;
extendRun = false;
runeLivesLimit = 1;

// audio stuff
global.maxHearingDist = 1024;
global.dropOffStarting = 20;
global.audioMultiplier = 15;

audio_falloff_set_model(audio_falloff_exponent_distance_scaled);
audio_listener_orientation(0,1,0,  0,0,1)

// meta challenge progrssion
password = "CONQUEST";
inputIndex = 0;
global.runConquest = false;
global.meta = {
	challenges: {
		// veribrose unlock
		beatKingWithFullCircle: false,
		beatBossWhileInisdeCircle: false,
		beatRunWithVeriRune: false,
		slainVeri: false,
		
		// torzol unlock
		beatKingWithFullMinion: false,
		beatBossWithOnlyMinion: false,
		beatRunWithTorzRune: false,
		slainTorzol: false,
		
		// krost unlock
		beatKingWithFullDodge: false,
		beatBossWithOnlyDodge: false,
		beatRunWithKrostRune: false,
		slainKrost: false,
		
		// virst unlock
		beatKingWithFullBomb: false,
		beatBossWithOnlyBomb: false,
		beatRunWithVirstRune: false,
		slainVirst: false,
		
		// alextra unlock
		beatKingWithFullHusk: false,
		beatBossWithOnlyHusk: false,
		beatRunWithAlextraRune: false,
		slainAlextra: false,
		
		// sifter unlock
		beatKingWithFullSword: false,
		beatBossWithOnlySword: false,
		beatRunWithSifterRune: false,
		slainSifter: false,
		
		
		// item unlocks
		
		gotItemFlipside: false, 
		
		gotItemGoldCoin: false,
		
		gotItemItemsPlus: false,
		
		gotItemGenStone: false,
		
		gotItemHammer: false,
		
		gotItemHollowedDice: false,
		
		gotItemPaychecks: false,
		
		gotItemRareseed: false,
		
		gotItemRifterBug: false,
		
		gotItemReflectiveGem: false,
		
		gotItemFoolsGold: false,
		
		gotItemPiggyBank: false,
		
		gotItemWaterdamagedNote: false,
		
		gotItemLilFurnace: false,
		
		gotItemFallenCrown: false,
		
		gotItemPathForward: false,
		
		gotItemDictionary: false,
		
		gotItemSingularity: false,
		
		gotItemSacDagger: false,
		
		gotItemTetheredSoul: false,
		
		gotItemPestDagger: false,
		
		gotItemScytheDeath: false,
		
		gotItemSickleFamine: false,
		
		gotItemJavelinWar: false,
		
		gotItemSwordConquest: false,
	},
	
	levels: {
		unlockedLibrary: false,
		unlockedPlains: false,
		unlockedAbyss: false,
		unlockedTaiga: false,
		unlockedChaoslands: false,
		unlockedAtlantis: false
	},
	roomLvl: {
		shop: 0,
		
		pure: 0,
		
		arena: 0,
		
		ritual: 0,
		
		rune: 0,
		
		slots: 0,
		
		conflux: 0,
		
	}
}

//resetSave();
loadGame();
unlockChallenges();
//calculateDustLevel(global.lifestats.dust)
// challenge checking;
if (global.meta.levels.unlockedLibrary || 
	global.meta.levels.unlockedPlains || 
	global.meta.levels.unlockedAbyss || 
	global.meta.levels.unlockedTaiga || 
	global.meta.levels.unlockedChaoslands || 
	global.meta.levels.unlockedAtlantis) {
		extendRun = true;
	}
if (global.meta.roomLvl.rune > 2) {
	runeLivesLimit = 2;
}
global.currentTrack = aChimingCrystals;
init = false;
audio_group_load(agMusic);
audio_group_load(agSFX);
if (audio_group_is_loaded(agMusic)) {
	audio_play_sound(global.currentTrack, 1000, true, global.musicAudio);
	control = true;
}
//window_set_fullscreen(true);


sfxLoaded = false;
control = false;
global.enemBulletCount = 0;
var tempIndex = 1;
global.metaChallengeArray = {	
	challenges: {
		// special room unlocks first
		
		// veribrose unlock
		beatKingWithFullCircle: {
			title: "Veribrose's Will",
			spr: sChallengeMenu,
			sprIndex: 1,
			arIndex: tempIndex++,
			hint: "Show Devotion To The Wing Of Fate", 
			desc: "Complete A Run With A Fully Upgraded Fate Circle", 
		}, 
		beatBossWhileInisdeCircle: {
			title: "Veribrose's Power",
			spr: sChallengeMenu,
			sprIndex: 1,
			arIndex: tempIndex++,
			hint: "Defy The Odds With Only The Power Of Fate",
			desc: "Kill A Boss Without Ever Leaving The Fate Circle",
		},
		beatRunWithVeriRune: {
			title: "Veribrose's Test",
			spr: sVeribroseRune,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Finish The Gauntlet While Under The Curse Of Fate",
			desc: "Complete A Run With The Rune Of Veribrose Active",
		},
		slainVeribrose: {
			title: "Fate Clipper",
			spr: sVeribroseNPC,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Prove Yourself To The Wing Of Fate", 
			desc: "Slay The Wing Of Fate",
		},
		// torzol unlock
		beatKingWithFullMinion: {
			title: "Torzol's Will",
			spr: sChallengeMenu,
			sprIndex: 3,
			arIndex: tempIndex++,
			hint: "Show Devotion To The Wing Of Life", 
			desc: "Complete A Run With A Fully Upgraded Life Minion", 
		},
		beatBossWithOnlyMinion: {
			title: "Torzol's Power",
			spr: sChallengeMenu,
			sprIndex: 3,
			arIndex: tempIndex++,
			hint: "Defy The Odds With Only The Power Of Life",
			desc: "Kill A Boss With Only Damage Dealt With Your Life Minion",
		},
		beatRunWithTorzRune: {
			title: "Torzol's Test",
			spr: sTorzolRune,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Finish The Gauntlet While Under The Curse Of Life",
			desc: "Complete A Run With The Rune Of Torzol Active",
		},
		slainTorzol: {
			title: "Life Clipper",
			spr: sTorzolNPC,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Prove Yourself To The Wing Of Life", 
			desc: "Slay The Wing Of Life",
		},
		// krost unlock
		beatKingWithFullDodge: {
			title: "Krost's Will",
			spr: sChallengeMenu,
			sprIndex: 5,
			arIndex: tempIndex++,
			hint: "Show Devotion To The Wing Of Reality", 
			desc: "Complete A Run With A Fully Upgraded Reality Dodge", 
		},
		beatBossWithOnlyDodge: {
			title: "Krost's Power",
			spr: sChallengeMenu,
			sprIndex: 5,
			arIndex: tempIndex++,
			hint: "Defy The Odds With Only The Power Of Reality",
			desc: "Kill A Boss With Only Damage Dealt With Your Reality Dodge",
		},
		beatRunWithKrostRune: {
			title: "Krost's Test",
			spr: sKrostRune,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Finish The Gauntlet While Under The Curse Of Reality",
			desc: "Complete A Run With The Rune Of Krost Active",
		},
		slainKrost: {
			title: "Reality Clipper",
			spr: sKrostNPC,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Prove Yourself To The Wing Of Reality", 
			desc: "Slay The Wing Of Reality",
		},
		// virst unlock
		beatKingWithFullBomb: {
			title: "Virst's Will",
			spr: sChallengeMenu,
			sprIndex: 9,
			arIndex: tempIndex++,
			hint: "Show Devotion To The Wing Of Time", 
			desc: "Complete A Run With A Fully Upgraded Time Bomb", 
		},
		beatBossWithOnlyBomb: {
			title: "Virst's Power",
			spr: sChallengeMenu,
			sprIndex: 9,
			arIndex: tempIndex++,
			hint: "Defy The Odds With Only The Power Of Time",
			desc: "Kill A Boss With Only Damage Dealt With Your Time Bomb",
		},
		beatRunWithVirstRune: {
			title: "Virst's Test",
			spr: sVirstRune,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Finish The Gauntlet While Under The Curse Of Time",
			desc: "Complete A Run With The Rune Of Virst Active",
		},
		slainVirst: {
			title: "Time Clipper",
			spr: sVirstNPC,
			sprIndex: 12,
			arIndex: tempIndex++,
			hint: "Prove Yourself To The Wing Of Time", 
			desc: "Slay The Wing Of Time",
		},
		// alextra unlock
		beatKingWithFullHusk: {
			title: "Alextra's Will",
			spr: sChallengeMenu,
			sprIndex: 7,
			arIndex: tempIndex++,
			hint: "Show Devotion To The Wing Of Thought",  
			desc: "Complete A Run With A Fully Upgraded Thought Husk", 
		},
		beatBossWithOnlyHusk: {
			title: "Alextra's Power",
			spr: sChallengeMenu,
			sprIndex: 7,
			arIndex: tempIndex++,
			hint: "Defy The Odds With Only The Power Of Thought",
			desc: "Kill A Boss With Only Damage Dealt With Your Thought Husk",
		},
		beatRunWithAlextraRune: {
			title: "Alextra's Test",
			spr: sAlextraRune,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Finish The Gauntlet While Under The Curse Of Thought",
			desc: "Complete A Run With The Rune Of Alextra Active",
		},
		slainAlextra: {
			title: "Thought Clipper",
			spr: sAlextraNPC,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Prove Yourself To The Wing Of Thought", 
			desc: "Slay The Wing Of Thought",
		},
		// sifter unlock
		beatKingWithFullSword: {
			title: "Sifter's Will",
			spr: sChallengeMenu,
			sprIndex: 11,
			arIndex: tempIndex++,
			hint: "Show Devotion To The Wing Of Essence", 
			desc: "Complete A Run With A Fully Upgraded Essence Sword", 
		},
		beatBossWithOnlySword: {
			title: "Sifter's Power",
			spr: sChallengeMenu,
			sprIndex: 11,
			arIndex: tempIndex++,
			hint: "Defy The Odds With Only The Power Of Essence",
			desc: "Kill A Boss With Only Damage Dealt With Your Essence Sword",
		},
		beatRunWithSifterRune: {
			title: "Sifter's Test",
			spr: sSifterRune,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Finish The Gauntlet While Under The Curse Of Essence",
			desc: "Complete A Run With The Rune Of Sifter Active",
		},
		slainSifter: {
			title: "Essence Clipper",
			spr: sSifterNPC,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Prove Yourself To The Wing Of Essence", 
			desc: "Slay The Wing Of Essence",
		},
		
		// horsemen unlocks next
		gotItemPestDagger: {
			title: "Dagger's Of Pestilence",
			spr: sDaggerPestPickup,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Survive The Curse Of Pestilence",
			desc: "Complete A Run With The Rune Of Pestilence",
		},
		
		gotItemScytheDeath: {
			title: "Scythe Of Death",
			spr: sScytheDeath,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Survive The Curse Of Death",
			desc: "Complete A Run With The Rune Of Death",
		},
		
		gotItemSickleFamine: {
			title: "Sickle's Of Famine",
			spr: sSickleFaminePickup,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Survive The Curse Of Famine",
			desc: "Complete A Run With The Rune Of Famine",
		},
		
		gotItemJavelinWar: {
			title: "Javelin Of War",
			spr: sJavelinWar,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Survive The Curse Of War",
			desc: "Complete A Run With The Rune Of War",
		},
		
		gotItemSwordConquest: {
			title: "Sword Of Conquest",
			spr: sSwordConquest,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Reach A New Land While Under Conquest's Curse",
			desc: "Reach The Desert In Nightmare Difficulty",
		},
		
		
		gotItemGoldCoin: {
			title: "Gold Coin",
			spr: sGoldCoin,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Gambler's Hubris",
			desc: "Die To The Slots",
		}, 
		
		gotItemItemsPlus: {
			title: "Items Plus",
			spr: sItemsPlus,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Consumerism",
			desc: "Buy Eight Items In One Run",
		},
		
		gotItemGenStone: {
			title: "???",
			spr: sGenStone,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Round The World Without Looking Back",
			desc: "Finish A Floor Without Entering The Same Door Twice",
		},
		
		gotItemHammer: {
			title: "Hammer",
			spr: sHammer,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Mine, Mine, Mine", 
			desc: "Destroy 100 Pieces Of Cover",
		},
		
		gotItemHollowedDice: {
			title: "Hollowed Dice",
			spr: sHollowedDice,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Leave The Riches To The Poor", 
			desc: "Skip 30 Simple items",
		},
		
		gotItemPaychecks: {
			title: "Ice Soup/Weekly Paycheck",
			spr: sIceSoup,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Fly High And Lose It All",
			desc: "Gain A Luck Of 10 And End A Run In The Negatives",
		},
		
		gotItemRareseed: {
			title: "Rare Seed",
			spr: sRareSeed,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Reach Fortitude Beyond Reward",
			desc: "Gain A Life Stat Of 10",
		},
		
		gotItemRifterBug: {
			title: "Rifter Bug",
			spr: sRifterBug,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "None For Me",
			desc: "Slay The Mummy Without Ever Drinking Rifter Blood",
		},
		
		
		
		gotItemReflectiveGem: {
			title: "Reflective Gem",
			spr: sReflectiveGem,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Reach The Finish Line, Untouched And Unphased", 
			desc: "Complete A Procedural Floor Without Taking Damage",
		},
		
		gotItemFoolsGold: {
			title: "Fool's Gold",
			spr: sFoolsGold,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Abandon Riches",
			desc: "Skip A Mythic Item",
		},
		
		gotItemPiggyBank: {
			title: "Piggy Bank",
			spr: sPiggyBank,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "For A Rainy Day...",
			desc: "Store More Than 99,999XP In Your Vault",
		},
		
		gotItemFlipside: {
			title: "Flipside",
			spr: sFlipside,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Burn The Witch!",
			desc: "Try To Harm Alextra With Fire",
		},
		
		gotItemWaterdamagedNote: {
			title: "Water Damaged Note",
			spr: sWaterDamagedNote,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Overcome A Challenge With A Single Strike",
			desc: "Defeat A Boss With A Single Attack",
		},
		
		gotItemLilFurnace: {
			title: "Lil Furnace",
			spr: sMiniDestroyer,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Avenge The Wasteland",
			desc: "Defeat The Wasteland Destroyer",
		},
		
		gotItemFallenCrown: {
			title: "Broken Crown",
			spr: sBrokenCrown,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Kingslayer",
			desc: "Defeat The Rifter King",
		},
		
		gotItemPathForward: {
			title: "Path Forward",
			spr: sPathForward,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Topple The Kingdown Using Only Your Own Hands", 
			desc: "Defeat The Rifter King Without Any Item Above Simple Rarity",
		},
		
		gotItemDictionary: {
			title: "Dictionary",
			spr: sDictionary,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Topple The Kingdom Without The Power Of Your Bargin",
			desc: "Defeat The Rifter King With A Maximum Of 1 In Every Stat",
		},
		
		gotItemSingularity: {
			title: "Singularity",
			spr: sSingularity,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Overcome Your Enemies With Their Own Strength",
			desc: "Kill 6 Enemies With Their Own Homing Bullets",
		},
		
		gotItemSacDagger: {
			title: "Sacrifical Dagger",
			spr: sSacDagger,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Bleed Until There Is Nothing Left To Bleed", 
			desc: "Reach The Minumum HP Softcap",
		},
		
		gotItemTetheredSoul: {
			title: "Tethered Soul",
			spr: sTetheredSoul,
			sprIndex: 0,
			arIndex: tempIndex++,
			hint: "Fumble At The Easiest Finish Line",
			desc: "Die To The Rifter King In Easy Mode",
		},
		
		
		
		
			
	},
	textBoxArray: [],
}
show_debug_message("AMOUNT OF CHALLENGES: "+string(tempIndex));
maxChallenges = tempIndex;
//draw challenge stuff	
drawChallenge = false;

roomProgressMenu = {
	rune: {
		howTo: "Rune Items Skipped: ",
		title: "Rune Room",
		threshHolds: [15, 30, 60],
		tier: global.meta.roomLvl.rune,
		amount: global.lifestats.runeProgressed,
		descs: ["Runes Grant 5% XP Multiplier", "Three Extra Runes Spawn", "Can Grab Up To Two Runes"],
	},
	
	pure: {
		howTo: "Max Health Percent Sacrificed: ",
		title: "Purification Chamber",
		threshHolds: [6, 12, 24],
		tier: global.meta.roomLvl.pure,
		amount: global.lifestats.purificationProgressed,
		descs: ["Can Hold Alt To Shatter Runes", "Can Interact With Focus Circles", "Purification Spikes Drain Less"],
	},
	
	ritual: {
		howTo: "Items Sacrificed: ",
		title: "Ritual Chamber",
		threshHolds: [25, 50, 100],
		tier: global.meta.roomLvl.ritual,
		amount: global.lifestats.ritualProgressed,
		descs: ["Shattering An Item Grants Item Luck Bonus", "Can Hold Alt To Reroll Items", "Shattering An Item Grants XP Bonus"],
	},
	
	slots: {
		howTo: "Slots Broken: ",
		title: "Slots Room",
		threshHolds: [25, 50, 100],
		tier: global.meta.roomLvl.slots,
		amount: global.lifestats.slotsProgressed,
		descs: ["Two More Slots Spawn", "Prevents Explosion Once Per Machine", "Minor Boost To Slot Luck"],
	},
	
	shop: {
		howTo: "Item Luck Sacrificed: ",
		title: "Shop Room",
		threshHolds: [60, 120, 240],
		tier: global.meta.roomLvl.shop,
		amount: global.lifestats.shopProgressed,
		descs: ["Minimum Luck Reduced to -6", "Expanded Shop Offers", "Can Reroll The Shop Once"],
	},
	
	arena: {
		howTo: "XP Multiplier Sacrificed: ",
		title: "Arena Room",
		threshHolds: [8, 16, 32],
		tier: global.meta.roomLvl.arena,
		amount: global.lifestats.arenaProgressed,
		descs: ["Optional Encore Waves", "Better Powerups", "More Reward Choices"],
	},
	
	
}

var roomKey = variable_struct_get_names(roomProgressMenu);

roomMenu = {
	returnButton: noone,
    roomData: roomProgressMenu,
    roomKeys: roomKey,
    roomCount: array_length(roomKey),
	buyBox: noone,
    buttons: array_create(array_length(roomKey), noone),
    activeIndex: -1,
    infoBox: noone
};
drawRoomProgress = false;
challengeMenu = {
	challengeKeys: variable_struct_get_names(global.metaChallengeArray.challenges),
	
	challengeSize: array_length(variable_struct_get_names(global.metaChallengeArray.challenges)),
	currentIndex: 0,
	scrollTarget: 0,
	scrollPosition: 96,
	challengeSpacing: 96,
	titleText: "??????",
	currentImg: sBloodySkull,
	hintText: "Find The Man In The Field. Slay Him",
	
	activeBox: noone,
	imageBox: noone,
	hintBox: noone,
	buyBox: noone,
	returnButton: noone,
	
	//completedCurrentChallenge: false,
	visibleChallenges: 2,
}
maxScroll = (challengeMenu.challengeSize - challengeMenu.visibleChallenges) * challengeMenu.challengeSpacing;
dustBox = noone;
var tempUnsortedArray = [];
array_copy(tempUnsortedArray, 0, challengeMenu.challengeKeys, 0, array_length(challengeMenu.challengeKeys))
array_delete(challengeMenu.challengeKeys, 0, array_length(challengeMenu.challengeKeys));
for (var i = maxChallenges; i > 0; i--) {
	var huntingID = i-1;
	for (var j = 0; j < array_length(tempUnsortedArray); j++) {
		var key = tempUnsortedArray[j];
		var challenge = global.metaChallengeArray.challenges[$ key];
		var currnetID = challenge.arIndex;
		if (currnetID == huntingID) {
			array_push(challengeMenu.challengeKeys, tempUnsortedArray[j])
			continue;
		}
	}
	
}
var rmArray = ["rune", "pure", "shop", "slots", "ritual", "arena"];
for (var i = 0; i < 6; i++) {
	var rm = rmArray[i];
	checkRoomLevelProg(rm);
}
function quickRestart() {
	room_goto(hordeSurvival);
	instance_destroy(oLightManager);
	instance_create_layer(x, y, "Instances", oLightManager);
	var diffLayer = "difficultyMenu";
	layer_set_visible(diffLayer, false);
	if (global.difficulty == 4) {
		oSettingManager.queueEvilRuneAdd = true;
	}
	instance_destroy(oPlayerManager);
	instance_destroy(oItemManager);
}
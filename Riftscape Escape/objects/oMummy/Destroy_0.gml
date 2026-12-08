// Inherit the parent event
event_inherited();
show_debug_message("I JUST DIED AND MY VALUE IS: "+string(global.metaChallengeArray.challenges.gotItemRifterBug))
if (!global.meta.challenges.gotItemRifterBug && !oItemManager.rifterBugCheck) {
	showChallenge("gotItemRifterBug")
	global.metaChallengeArray.challenges.gotItemRifterBug = true;
}
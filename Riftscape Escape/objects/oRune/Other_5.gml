var spawnedIndex = array_get_index(oPlayerManager.spawnedRuneArray, object_index);
if (!grabbed && spawnedIndex != -1) {
	array_delete(oPlayerManager.spawnedRuneArray, spawnedIndex, 1);
	array_push(oPlayerManager.validRuneArray, object_index);
	show_debug_message(oPlayerManager.validRuneArray)
	show_debug_message(oPlayerManager.spawnedRuneArray)
}
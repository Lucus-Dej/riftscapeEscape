if (!array_contains(damageArray, other.id)) {
	array_push(damageArray, other.id)
	other.obHP -= damage*5;
}
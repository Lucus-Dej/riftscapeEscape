oPlayerManager.essenceMinionCount--
if (ds_exists(targetList, ds_type_list)) {
    ds_list_destroy(targetList);
    targetList = -1;
}
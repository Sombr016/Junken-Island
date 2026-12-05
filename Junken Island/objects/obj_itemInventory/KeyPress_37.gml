///@description Backs up on item usage.

if(ds_list_size(currentPlayerInventory) > 0 && showInventory) {
	if(confirmUseItem <= 0) {
		//Insert use item script here.
		confirmUseItem = 0;
	}
	else {
		confirmUseItem--;
		GUIErrorMessage = "";
	}
}
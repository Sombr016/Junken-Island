///@description > Navigates the inventory menu.
if(showInventory) {
	if(confirmUseItem < 1) {
		if(hoveredItem >= ds_list_size(currentPlayerInventory)) {
			hoveredItem = ds_list_size(currentPlayerInventory)-1;
		}
		else {
			hoveredItem++;
			GUIErrorMessage = "";
		}
	}
	//Chooses which player to target.
	else {
		if(ds_list_find_value(currentPlayerInventory,hoveredItem).targetsOthers) {
			if(targetedPlayer <= 1) {
				targetedPlayer = 1;
			}
			else {
				targetedPlayer--;
			}
		}
	}
}
///@description > Navigates the inventory menu.
if(showInventory) {
	//Navigates the item inventory.
	if(confirmUseItem < 1) {
		if(hoveredItem < 0) {
			GUIErrorMessage = "";
			hoveredItem = 0;
		}
		else {
			hoveredItem--;
			GUIErrorMessage = "";
		}
	}
	//Chooses which player to target.
	else {
		if(ds_list_find_value(currentPlayerInventory,hoveredItem).targetsOthers) {
			if(targetedPlayer >= 4) {
				targetedPlayer = 4;
			}
			else {
				targetedPlayer++;
			}
		}
	}
}
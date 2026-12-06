///@description Draws the Inventory in a text format.
if(showInventory == true) {
	draw_set_halign(fa_left);
	draw_set_halign(fa_left);
	draw_set_color(c_white);
	var prevFont1 = draw_get_font();
	//show_debug_message("OPEN!!");
	//Displays all items in the current player's inventory.
	if(ds_list_size(currentPlayerInventory) > 0) {
		//Draws inventory background.
		draw_set_alpha(inventoryBackgroundOpacity)
		draw_set_color(inventoryBackgroundColor)
		draw_rectangle(debugTextX,(debugTextY - 30),700,(debugTextY + ds_list_size(currentPlayerInventory)*spaceBetweenText),false)
		draw_set_alpha(1)
		draw_set_color(c_white);
		draw_set_font(ItemDescriptionFont);
		draw_text(debugTextX,debugTextY-22,"Navigate using up and down. Select/deselect with left and right. Confirm Player Target with up/down.")
		
		//Draws text for all inventory items.
		for(var i = 0; i < ds_list_size(currentPlayerInventory); i++) {
			
			var prevFont = draw_get_font();
			draw_set_font(itemTitleFont);
			
			//If current item is the hovered item, change color.
			if(hoveredItem == i){
				if(confirmUseItem < 1) {
					//If item isn't currently being used, set to hovered color.
					draw_set_color(hoveredItemColor); 
				}
				else {
					//If item is currently being used, set to useItemColor.
					draw_set_color(useItemColor);
				}
			}
			
			draw_text(debugTextX,debugTextY+(i*spaceBetweenText),
			string(ds_list_find_value(currentPlayerInventory,i).name)
			);
			
			if(hoveredItem == i and confirmUseItem > 0 and GUIErrorMessage == "") {
				//Displaying confirmation text.
				//If this item doesn't target other players, run this.
				if(!ds_list_find_value(currentPlayerInventory,hoveredItem).targetsOthers) {
					if(confirmUseItem < 2) {
						draw_set_color(c_white);
					}
					else {
						draw_set_color(c_green)
					}
					draw_text_transformed(debugTextX + 300, debugTextY+(i*spaceBetweenText),
					"Confirm using this item?",0.75,0.75,0);
					targetedPlayer = 1;
					draw_set_color(useItemColor);
				}
				//If this item does target other players, run this.
				else {
					if(confirmUseItem < 2) {
						draw_set_color(c_white);
					}
					else {
						draw_set_color(c_green)
					}
					if(targetedPlayer == global.playerTurn && confirmUseItem == 2) {
						draw_set_color(c_red)
						draw_text_transformed(debugTextX + 300, debugTextY+(i*spaceBetweenText),
						"Targetting self! Continue?",0.75,0.75,0);
						draw_set_color(useItemColor);
					}
					else {
						draw_text_transformed(debugTextX + 300, debugTextY+(i*spaceBetweenText),
						"Target which player? Player "+string(targetedPlayer),0.75,0.75,0);
						var highestTilePosition = 0;
						draw_set_color(useItemColor);
					}
				}
			}
			//If an error message needs to be displayed, then display the error.
			else if (hoveredItem == i and GUIErrorMessage != "") {
				draw_set_color(c_red)
				draw_text_transformed(debugTextX + 300, debugTextY+(i*spaceBetweenText),
				GUIErrorMessage,0.75,0.75,0);
				targetedPlayer = 1;
				confirmUseItem = 0;
				draw_set_color(hoveredItemColor);
			}
			draw_set_font(itemDescriptionFont);
			draw_text_transformed(debugTextX+40,debugTextY+(i*spaceBetweenText)+spaceBetweenText*0.4,
			string(ds_list_find_value(currentPlayerInventory,i).description),
			itemDescriptionScale,itemDescriptionScale,0);
			draw_set_color(c_white);
			draw_set_font(prevFont);
		}
	}
	else {
		draw_text(debugTextX,debugTextY,"No items in inventory.");
	}
	draw_set_font(prevFont1);
}
	
if(debug) {
	draw_set_halign(fa_left);
	draw_text(10,20,string(global.itemsOnBoard));
}
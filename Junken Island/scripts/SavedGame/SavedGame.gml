function Saving_game() {
		//Constructor to grab all the data needed to be saved
		var savedData = {
			playerPosition: global.playerTilePositions,
			currentRoom: room_get_name(room),
			currentPlayerTurn: global.playerTurn,
			maxPlayersHealth: global.maxPlayerHealth,
			playerWeights: global.playerWeights,
			gameSpeed: global.speedMult,
			itemsOnBoard: global.itemsOnBoard,
			gatesActive: global.gatesActive
		}
		
		//Create a saved file type ofjson
		var jsonString = json_stringify(savedData)
		
		//Creates a buffer
		var bufferSave = buffer_create(string_byte_length(jsonString) + 1, buffer_grow, 1)
		
		//Write the date needed  to be aved into a JSON file
		buffer_write(bufferSave,buffer_text, jsonString)
		
		//Write to a textfile that is called Saved Data
		//Type of file: JSON
		buffer_save(bufferSave, "Saved_Data.json")
		
		buffer_delete(bufferSave)
		
		save_inventory();
		show_debug_message("You have save the game")
		
}
//Slot 0: Weighed Die
//Slot 1: Cursed Die
//Slot 2: Spring Board
//Slot 3: Wind Gust
function save_inventory() {
	if(instance_exists(obj_itemInventory)) {
		var p1Items = array_create(ds_list_size(obj_itemInventory.player1Inventory),0);
		for(var i = 0; i < array_length(p1Items); i++) {
			switch(ds_list_find_value(obj_itemInventory.player1Inventory,i).name) {
				case "Weighed Die":
					p1Items[i] = 0;
					break;
				case "Cursed Die":
					p1Items[i] = 1;
					break;
				case "Spring Board":
					p1Items[i] = 2;
					break;
				case "Wind Gust":
					p1Items[i] = 3;
					break;
			}
		}
		var p2Items = array_create(ds_list_size(obj_itemInventory.player2Inventory),0);
		for(var i = 0; i < array_length(p2Items); i++) {
			switch(ds_list_find_value(obj_itemInventory.player1Inventory,i).name) {
				case "Weighed Die":
					p2Items[i] = 0;
					break;
				case "Cursed Die":
					p2Items[i] = 1;
					break;
				case "Spring Board":
					p2Items[i] = 2;
					break;
				case "Wind Gust":
					p2Items[i] = 3;
					break;
			}
		}
		var p3Items = array_create(ds_list_size(obj_itemInventory.player3Inventory),0);
		for(var i = 0; i < array_length(p3Items); i++) {
			switch(ds_list_find_value(obj_itemInventory.player1Inventory,i).name) {
				case "Weighed Die":
					p3Items[i] = 0;
					break;
				case "Cursed Die":
					p3Items[i] = 1;
					break;
				case "Spring Board":
					p3Items[i] = 2;
					break;
				case "Wind Gust":
					p3Items[i] = 3;
					break;
			}
		}
		var p4Items = array_create(ds_list_size(obj_itemInventory.player4Inventory),0);
		for(var i = 0; i < array_length(p4Items); i++) {
			switch(ds_list_find_value(obj_itemInventory.player1Inventory,i).name) {
				case "Weighed Die":
					p4Items[i] = 0;
					break;
				case "Cursed Die":
					p4Items[i] = 1;
					break;
				case "Spring Board":
					p4Items[i] = 2;
					break;
				case "Wind Gust":
					p4Items[i] = 3;
					break;
			}
		}
		var savedData = {
			player1Items : p1Items,
			player2Items : p2Items,
			player3Items : p3Items,
			player4Items : p4Items
		}
		show_debug_message(string(savedData))
		
		//Create a saved file type ofjson
		var jsonString = json_stringify(savedData)
		
		//Creates a buffer
		var bufferSave = buffer_create(string_byte_length(jsonString) + 1, buffer_grow, 1)
		
		//Write the date needed  to be aved into a JSON file
		buffer_write(bufferSave,buffer_text, jsonString)
		
		//Write to a textfile that is called Saved Data
		//Type of file: JSON
		buffer_save(bufferSave, "savedInventory.json")
		
		buffer_delete(bufferSave)
	}
	show_debug_message("Saved Inventory")
}

function Load_game() {
	
	savedFileName = "Saved_data.json"
	
	if (file_exists(savedFileName)) {
		
		//Loads the saved text file if it exists
		var loadBuffer = buffer_load(savedFileName)
		
		//Reads in what the text file holds back into the game
		var jsonString = buffer_read(loadBuffer, buffer_text)
		
		//Deletes the buffer once the file is loaded
		buffer_delete(loadBuffer)
		
		//Load the data back to the game and convert back to the JSON type
		var dataLoad = json_parse(jsonString)
		//show_debug_message("Saved player positions: "+string(dataLoad.playerPosition));
		
		for(var i = 0; i < array_length(global.playerTilePositions); i++) {
			global.playerTilePositions[i] = dataLoad.playerPosition[i];
		}
		
		//global.playerTilePositions = dataLoad.playerPosition
		global.playerTurn = dataLoad.currentPlayerTurn;
		global.playerWeights = dataLoad.playerWeights;
		global.maxPlayerHealth = dataLoad.maxPlayersHealth;
		global.speedMult = dataLoad.gameSpeed;
		global.movePlayersBack = true;
		global.itemsOnBoard = dataLoad.itemsOnBoard;
		global.gatesActive = dataLoad.gatesActive
		
		show_debug_message("Loaded the Game")
	}
	else {
		show_debug_message("No file was save")
	}
}



function load_inventory() {
	
	savedFileName = "SavedInventory.json"
	
	if (file_exists(savedFileName)) {
		if(instance_exists(obj_itemInventory)) {
			//Loads the saved text file if it exists
			var loadBuffer2 = buffer_load(savedFileName)
		
			//Reads in what the text file holds back into the game
			var jsonString2 = buffer_read(loadBuffer2, buffer_text)
		
			//Deletes the buffer once the file is loaded
			buffer_delete(loadBuffer2)
		
			//Load the data back to the game and convert back to the JSON type
			var dataLoad2 = json_parse(jsonString2)
			show_debug_message(string(dataLoad2));
			ds_list_clear(obj_itemInventory.player1Inventory);
			ds_list_clear(obj_itemInventory.player2Inventory);
			ds_list_clear(obj_itemInventory.player3Inventory);
			ds_list_clear(obj_itemInventory.player4Inventory);
			for(var i = 0; i < array_length(dataLoad2.player1Items); i++) {
				scr_addItemToInventory(1,dataLoad2.player1Items[i]);
			}
			for(var i = 0; i < array_length(dataLoad2.player2Items); i++) {
				scr_addItemToInventory(1,dataLoad2.player2Items[i]);
			}
			for(var i = 0; i < array_length(dataLoad2.player3Items); i++) {
				scr_addItemToInventory(1,dataLoad2.player3Items[i]);
			}
			for(var i = 0; i < array_length(dataLoad2.player4Items); i++) {
				scr_addItemToInventory(1,dataLoad2.player4Items[i]);
			}
		}
		else {
			show_debug_message("INVENTORY DOESN'T EXIST!");
		}
	}
	else {
		show_debug_message("No Inventory File")
	}
}
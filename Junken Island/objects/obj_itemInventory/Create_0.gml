#region inventory setup
player1Inventory = ds_list_create();
player2Inventory = ds_list_create();
player3Inventory = ds_list_create();
player4Inventory = ds_list_create();


//Determines what the current player inventory is.
currentPlayerInventory = player1Inventory;

#endregion

//If this string isn't "", then there is an error to display in the inventory GUI.
GUIErrorMessage = "";

visible = true;

#region Inventory Text.
debugTextX = 20;
debugTextY = display_get_gui_height()/3
spaceBetweenText = 50;

#endregion

#region Text Scalars.
itemTitleScale = 1;
itemDescriptionScale = 1;
#endregion


#region Hover Slot Stuff
//The item slot that is hovered over.
hoveredItem = 0;

//The name of the hovered item.
hoveredItemName = "";
#endregion

#region The variable representation of the player target.
targetedPlayer = 2;

#endregion


#region Color Logic
//What color to turn the text when the item is highlighted.
hoveredItemColor = c_yellow;

//What color to turn the text when the item is confirming to be used.
useItemColor = c_fuchsia;

inventoryBackgroundColor = c_black;
inventoryBackgroundOpacity = 0.7;

#endregion

#region Confirming Item Usage
//0 -> Item Not Selected
//1 -> Item Selected, Not Confirmed
//2 -> Item Selected and Confirmed
confirmUseItem = 0;
#endregion

#region All Items
//Slot 0: Weighed Die
//Slot 1: Cursed Die
//Slot 2: Spring Board
//Slot 3: Wind Gust
allItems = [
	{
		name: "Weighed Die",
		description: "A weighed die that increases the chance to roll a higher number on the die.",
		targetsOthers : false
	},
	{
		name: "Cursed Die",
		description: "A weighed die that decreases the chance to roll a higher number on the die",
		targetsOthers : true
	},
	{
		name : "Spring Board",
		description: "A spring board that moves the player up a few squares.",
		targetsOthers : false
	},
	{
		name : "Wind Gust",
		description: "An unfortunate wind gust that pushes a targeted player back a few squares.",
		targetsOthers : true
	}
];
#endregion


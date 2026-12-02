player1Inventory = ds_list_create();
player2Inventory = ds_list_create();
player3Inventory = ds_list_create();
player4Inventory = ds_list_create();


player1ItemInventoryButtons = array_create(maxInventoryItems,noone);

//Slot 0: Weighed Die
//Slot 1: Cursed Die
//Slot 2: Spring Board
//Slot 3: Wind Gust
allItems = [
	{
		name: "Weighed Die",
		description: "A weighed die that increases the chance to roll a higher number on the die.",
		isActive : false
	},
	{
		name: "Cursed Die",
		description: "A weighed die that decreases the chance to roll a higher number on the die",
		isActive : false
	},
	{
		name : "Spring Board",
		description: "A spring board that moves the player up a few squares.",
		isActive : false
	},
	{
		name : "Wind Gust",
		description: "An unfortunate wind gust that pushes a targeted player back a few squares.",
		isActive : false
	}
];
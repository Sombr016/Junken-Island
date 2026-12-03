///@description Takes a player number, the item name, and the target player and changes the game state to account for the item's usage.
///@param INT playerNum: The current player's number.
///@param STRING itemName: The use item's name. Used for switch case.
///@param INT targetPlayer: The numerical representation of the targeted player.
function scr_useItem(playerNum,itemName,targetPlayer){
	switch (itemName) {
		case "Spring Board":
			global.playerTilePositions[playerNum-1] += 4;
			global.movePlayersBack = true;
			break;
		case "Wind Gust":
			global.playerTilePositions[targetPlayer-1] -= 4;
			global.movePlayersBack = true;
			break;
		case "Weighed Die":
			global.isNextDieWeighed = true;
			break;
		case "Cursed Die":
			global.whosCursed[targetPlayer-1] = true;
			break;
			
	}
	show_debug_message("Player "+string(playerNum)+" is using "+itemName+" against player "+string(targetPlayer));
}
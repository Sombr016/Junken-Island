/// @description DICE ROLL
//Checks if it is this player's turn. If so, then roll the dice.
if(global.playerTurn == playerNumber && global.turnReady && isPlayerReady && turnReady) {
	//If there isn't a dice, create one, and start the roll.
	if(diceRef == noone) {
		if(instance_exists(obj_showInventory)) {
			obj_showInventory.show = false;
			obj_itemInventory.showInventory = false;
		}
		/*
			Commented out implementation of weighed dice.
		if(playerNumber < 3) {
			diceRef = instance_create_layer(x,y-40,"Instances",obj_dice, 
			{
				isWeighed: true,
				weights: [0,0,0.5,0.5,0,0]
			});
		}
		else {
			diceRef = instance_create_layer(x,y-40,"Instances",obj_dice);
		}
		*/
		if(global.isNextDieWeighed) {
			global.isNextDieWeighed = false;
			global.whosCursed[playerNumber-1] = false;
			diceRef = instance_create_layer(x,y-40,"Instances", obj_dice,
			{
				isWeighed: true,
				weights: [global.weighedDieWeights[0],
				global.weighedDieWeights[1],
				global.weighedDieWeights[2],
				global.weighedDieWeights[3],
				global.weighedDieWeights[4],
				global.weighedDieWeights[5]],
				diceSprite : spr_goldDice
			});
			diceRef.scale = 1.5;
			diceRef.spinFinal = false;
			diceRef.playerReference = self;
			
		}
		else if(global.whosCursed[playerNumber-1]) {
			global.whosCursed[playerNumber-1] = false;
			diceRef = instance_create_layer(x,y-40,"Instances", obj_dice,
			{
				isWeighed: true,
				weights: [global.cursedWeights[0],
				global.cursedWeights[1],
				global.cursedWeights[2],
				global.cursedWeights[3],
				global.cursedWeights[4],
				global.cursedWeights[5]],
				diceSprite : spr_purpleDice
			});
			diceRef.scale = 1.5;
			diceRef.spinFinal = false;
			diceRef.playerReference = self;
		}
		else {
			diceRef = instance_create_layer(x,y-40,"Instances",obj_dice);
			diceRef.scale = 1;
			diceRef.spinFinal = false;
			diceRef.playerReference = self;
			//show_debug_message("DiceRef is now created.");
			//show_debug_message("DiceValue = "+string(diceRef.diceValue));
		}
	}
	else {
		//If the dice is finished rolling, then set the desired # of positions to move
		//Set the dice reference to destroy, and iterate the player turn.
		if(diceRef.spinFinal) {
			//show_debug_message(diceRef);
			positionsToMove = diceRef.diceValue;
			show_debug_message("obj_playerBase BS 19: DiceValue = "+string(diceRef.diceValue));
			diceRef.alarm[1] = dicePersistenceTimer*(1/global.speedMult);
			diceRef = noone;
			turnReady = false;
		}
	}
}
else {
	//If it isn't the player's turn, destroy any dice reference that may exist.
	if(diceRef != noone) {
		instance_destroy(diceRef);
		diceRef = noone;
	}
	//If the player isn't ready and the playerTurn is on the player, then prompt a spacebar press.
	if(!isPlayerReady && global.playerTurn == playerNumber) {
		if(instance_exists(obj_showInventory)) {
			obj_showInventory.show = true;
		}
		if(keyboard_check_direct(vk_space)) {
			isPlayerReady = true;
			turnReady = true;
		}
	}
	//If the player turn isn't on the player, then their turn is ready.
	if(global.playerTurn != playerNumber) {
		turnReady = true;
	}
}




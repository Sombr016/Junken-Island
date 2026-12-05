///@description Revealing player decisions.

//Sets the shaders for each players descision based on who won and lost, logic copied from Alarm 2
if RPSDecisions[0] == "Rock" && RPSDecisions[1] == "Scissors" { 
	p1Shader = shd_green
	p2Shader = shd_red;
}

if RPSDecisions[0] == "Paper" && RPSDecisions[1] == "Rock" { 
	p1Shader = shd_green
	p2Shader = shd_red;
}
if RPSDecisions[0] == "Scissors" && RPSDecisions[1] == "Paper" { 
	p1Shader = shd_green
	p2Shader = shd_red;
}

if RPSDecisions[1] == "Rock" && RPSDecisions[0] == "Scissors" { 
	p2Shader = shd_green
	p1Shader = shd_red;
}

if RPSDecisions[1] == "Paper" && RPSDecisions[0] == "Rock" { 
	p2Shader = shd_green
	p1Shader = shd_red;
}

if RPSDecisions[1] == "Scissors" && RPSDecisions[0] == "Paper" { 
	p2Shader = shd_green
	p1Shader = shd_red;
}

if  RPSDecisions[0] == RPSDecisions[1]{
	p2Shader = shd_default
	p1Shader = shd_default;
}


revealDecisions = true;
///@description Instructions for the game

var instructions = @"How to Play:
1. Roll Die
2. Players move that many spaces from the die
3. If two players occupy the same space, they move to Battle Room
4. In Battle Room, choose a button in top left in Battle Room (Rock, Paper, Scissors)
5. Best choice wins (Paper beats Rock, Rock beats Scissors, Scissors beat Paper)
6. Play two rounds of Rock, Paper, Scissors in Battle Room
7. Press Q to return to Main Menu"

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_font(TurnTextFont);
draw_set_color(c_white)
draw_text(room_width/2, room_height/4, instructions)
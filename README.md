Components needed to test the game a lot of jumper wires (was not counting), 2 LEDs, 2 Buttons, An LCD Screen of 16 by 2, a potentiometer, 3 resistors of 220 ohms, and the breadboard

How does the RPG work. You have two main buttons to control everything in the game. "Next" and "Select". "Next" basically cycles through the selectable choices in the menu and "Select"
confirms the current displayed choice. 

The game has 4 different stage types story, encounter, puzzle and end. 

Story is essentially just text

Encounter has 3 different outcomes depending on the choice selected thy always follow the same pattern and each with a predefined outcome.
1) face the enemy directly results in a battle 
2) use your surrounding to attempt to start the battle with the enemy hp lowered emphasis in attempt as we can predefine it to fail in that particular stage regardless it starts a battle
3) flee the encounter and avoid the battle 

Puzzle also has 3 different outcomes depending on the choice selected thy always follow the same pattern and each with a predefined outcome
1) use your strength to resolve the event which can either give you a reward or result in player dmg.
2) use you finesse to resolve the event which works the same so either a reward or player dmg.
3) don't interact with the puzzle

End is basically the ending of the game
 
BATTLE

The battle is turn based and you interchange turns with the enemy you are currently facing.

The exact HP and MP from the player is hidden and the player only has general idea of how much they have left by how fast the respective LED is blinking.

Enemy HP is shown always and any healing done takes up a turn which means getting hit next turn.

Enemy always goes after you (next turn).

Battle Design: the idea is for the player to make calculated decision on whether to heal, attack or defend to defeat the enemy before dying while never knowing the exact HP or MP they have.

Battle Commands

1) Attack: attacks the enemy it doesn't cost any mp resource the dmg is calculated against the enemy defense

2) Magic:
    
-Fireball: attacks the enemy it costs mp resource and the dmg is calculated against the enemy m. defense.

-Heal: heals the player it costs mp resource and scales with the player m.atk.

3) Item: 
    
-HP potion: restores player hp.

-MP potion: restores player mp.

4) Defend: increases player defense for the next turn.

------------------------------------------------------------------------------------------------------------------------------- 

Ideas on what to add to the game for your parts of the project in order of importance

-Expand the current number levels meaning adding more story and/or more puzzle or encounter stages to the game as the current game is somewhat short (this should be simple and how to do it
detailed in code comments)

-Add a buzzer component to add some sound feedback to the game.

-Add a lvl system after a battle ends (basically +1 lvl after finishing battle and increasing the player stats) Keep in mind player stats have a cap and HP and MP should not be
tocuhed (incresed or decreased).

-Add different endings for the game depending on different conditions. Like high/max player lvl (basically you didn't avoid battles and leveled up or ending the game at Lvl 1
which could be seen as pacifistic run in which you actively avoided battles. Or any other ending and condition you think of.

-Add game states or spells they would have be simple ones but even simple spells or states like say "Vigorize" or some other name you can think of that effectively adds a 1 or 2 turn
temporary increase in the attack attribute of the the player can increase strategic depth.

-Add any other thing you want or can think of. The ones above are just suggestions.

# Dungeons of Bash

A Classic Dungeon crawler game with rooms and enemies to fight with commands!

![alt text](image.png)

# Features

- Currently there are 10 rooms and enemies
- A Custom HUD for player and enemy health!
- Ten rooms- Entrance, Armoury Treasury, Main hallway, and The Exit Room
- Ten enemies - CHAPTER 1: Rat [5 HP], Goblin [10 HP], Skeleton [15 HP], Knight [20 HP], Ghoul [25 HP] and Dungeon Boss [40 HP] , CHAPTER 2: Warden [25 HP] and Mercenary [20 HP], Wraith [25 HP], and Bat [10 HP].
- The player can send commands to progress the game.
    - `attack` : Fight the enemy. Both the enemy and the player will take damage.
    - `flee` : Go back to the previous room even in between a fight. The enemy`s health will be saved.
    - `use ___ potion` : Use a health/rage potion if the player has found one.
    - `open chest` : Open a loot chest
    - `inv` : Display the inventory
    - `go north` : or any direction like east, to traverse the map.
    - `shop` : Open the shop and buy weapons with coins you collect by defeating enemies.
    - `look` : explain where you are and the ways in which you can go.
    - `map` : Display the whole map and tells you where you are.
    - `help` : List out the available commands.

- In the armoury, after defeating the Goblin, You will get a sword and body armor with a random rarity. Higher rarity means more attack damage / Max Health.
- You will be able to find health potions in certain rooms.
- In the treasury, You will find two chests. In one of those you have a chance to get a helmet with random rarity
- If you defeat the Dungeon Boss, You can escape from the dungeon. 

## How to run it

Play it here!:  https://dungeons-of-bash.vercel.app/  and type in `./main.sh`

Hosted with BrowserPod on Vercel. (If it doesn't load, try reloading the tab)

OR, run it locally:

```
git clone https://github.com/X-Lxg3nd-89/Dungeons-of-Bash.git
cd Dungeons-of-Bash/public
chmod +x main.sh
./main.sh
```

If you want to start from the end of chapter 1 ie, After the Dungeon Boss, run `./main.sh ch2`

## What i learned

This was a very fun project and i plan on expanding this more. I enjoyed making this and learned a lot about using fuctions and better code structure and overall how to use $Bash. I would love to add more features like more custom potions, A second Layer for the dungeons (a 2nd chapter if you will), more player functions etc. 

## Reviewer`s Note

This project has gone through several updates and with each one i add more stuff. the one i shipped may be an older code, but the DEMO URL stays fully updated to latest version. So the project will have more features than whats listed in the ship info. So kindly ignore the parts which arent listed. 

(If you are finding this hard to beat or impossible, you can use the command `hack` to enable **God mode**.)
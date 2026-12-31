#!/bin/bash

R=$'\033[0;31m' 
RB=$'\033[1;31m'  
GL=$'\033[0;32m'  
G=$'\033[1;32m'   
P=$'\033[1;35m'
Y=$'\033[0;33m'
YB=$'\033[1;33m'   
B=$'\033[1;34m' 
C=$'\033[1;36m'   
RE=$'\033[0m'  
red=$'\033[0;41m'
green=$'\033[0;42m'
W=$'\033[1;37m' 

declare -A inv

evaluate() {
    case $1 in
        map)
            if [[ $room -lt 7 ]]; then
                echo "${YB} The Dungeon's Layout:${C}


                     ______________________ 
                    /                      \ 
                    |                      |
                    |    ${P}[ Exit Room ]${C}     |"
                if [[ $room -eq 6 ]]; then

                    echo "                    |   --You are here--   |"
                else
                    echo "                    |                      |"
                fi
                echo "                    \______________________/ 
                                |
                     ___________|__________ 
                    /                      \ 
                    |                      |
                    |    [ Infirmary ]     |"
                if [[ $room -eq 5 ]]; then

                    echo "                    |   --You are here--   |"
                else
                    echo "                    |                      |"
                fi
                echo "                    \______________________/ 
                                    |
${R} ______________${C}      ___________|__________ 
${R}/              \ ${C}   /                      \ 
${R}|              |${C}    |                      |
${R}|      ${RB}???${R}     |${C}____|   ${B}[ Main hallway ]${C}   |_________________"
                if [[ $room -eq 4 ]]; then

                    echo "${R}|              |${C}    |   --You are here--   |                 |"
                else
                    echo "${R}|              |${C}    |                      |                 |"
                fi
                echo "${R}\______________/${C}    \______________________/                 |
                            |                              |
                     _________|_______               ________|________
                    /                 \             /                 \ 
                    |                 |             |                 |
                    |   ${RB}[ Armoury ]${C}   |             |   ${YB}[ Treasury ]${C}  |"
                if [[ $room -eq 2 ]]; then
                    echo "                    | --you are here--|             |                 |"
                elif  [[ $room -eq 3 ]]; then
                    echo "                    |                 |             | --you are here--|"
                else
                    echo "                    |                 |             |                 |"
                fi
                echo "                    |                 |             |                 |
                    \_________________/             \_________________/
                            |                                |
                     _______|________                        |
                    /                \                       |
                    |                |                       |
                    |  ${G}[ Entrance ]${C}  |_______________________|"
                if [[ $room -eq 1 ]]; then

                echo "                    |--You are here--|"
                else
                echo "                    |                |"
                fi
                echo "                    |                |"
                echo "                    \________________/"
                echo
            else
                typewrite "${R} The map does not seem to look right..." 
            fi

            typewrite "${YB}Press [Enter] to continue.${RE}" "0.001"
            read -e nothing 
            ;;                
        look)
            dia=0 
            if [[ enemyfight=0 ]]; then
                manageroom 2
            else
                manageroom 1
            fi
            ;;
        flee)
            if [[ $room == 1 ]]; then
                typewrite "${Y}You cannot go back from here.${RE}" 
                sleep 0.5
            else
                case $room in
                    1) room=$room ;;
                    2) room=1;;
                    3) room=1;;
                    4) room=$lastroom;;
                    5) room=4 ;;
                    6) 
                        room=5
                        if [[ $enemybeaten -eq 6 ]]; then
                            typewrite "${R}Bro whyd you come back" 
                        fi ;;
                    *) room=$((room-1)) ;;
                esac
                enemyfight=0; dia=0; manageroom 1
            fi ;;
        inv*)
            pot=0
            ragepot=0
            if [[ inv["pot"] -eq 1 ]]; then
                pot=$((pot+1))
            fi
            if [[ inv["pot2"] -eq 1 ]]; then
                pot=$((pot+1))
            fi
            if [[ inv["pot3"] -eq 1 ]]; then
                pot=$((pot+1))
            fi
            if [[ inv["pot4"] -eq 1 ]]; then
                pot=$((pot+1))
            fi
            if [[ inv["rage"] -eq 1 ]]; then
                ragepot=$((ragepot+1))
            fi
            if [[ $pot -gt 0 ]]; then
                echo "${G}- Health Potion ${GL}x$pot"
            fi
            if [[ $ragepot -gt 0 ]]; then
                echo "${G}- ${RB}Rage${G} Potion ${GL}x$ragepot"
            fi
            if [[ $key -eq 1 ]]; then
                echo "${YB}Key x1"
            fi
            if [[ $pot -gt 0 || $key -eq 1 || $ragepot -gt 0 ]]; then
                typewrite "${YB}Press [Enter] to continue.${RE}" "0.001"
                read -e nothing
            else
                typewrite "${R}You dont have any items stored."
                sleep 0.5
            fi ;;
        use*)
            read -r use item <<< "$1"
            case $item in
                health*)
                    if [[ inv["pot"] -eq 1 ]]; then
                        typewrite "${GL}Drank a health potion.${G} Health has been restored!"
                        HP=$tHP
                        unset inv["pot"]
                    elif [[ inv["pot2"] -eq 1 ]]; then
                        typewrite "${GL}Drank a health potion.${G} Health has been restored!"
                        HP=$tHP
                        unset inv["pot2"]
                    elif [[ inv["pot3"] -eq 1 ]]; then
                        typewrite "${GL}Drank a health potion.${G} Health has been restored!"
                        HP=$tHP
                        unset inv["pot3"]
                    elif [[ inv["pot4"] -eq 1 ]]; then
                        typewrite "${GL}Drank a health potion.${G} Health has been restored!"
                        HP=$tHP
                        unset inv["pot4"]
                    else
                        typewrite "${R}You don't have a potion stored."
                    fi ;;
                rage*)
                    if [[ inv["rage"] -eq 1 ]]; then
                        typewrite "${GL}Drank a rage potion.${G} Attack damage has been temporarily increased by ${RB}50%!"
                        ATK=$((ATK+ATK/2))
                        unset inv["rage"]
                        sleep 0.4
                    else
                        typewrite "${RB}You don't have a potion stored."
                    fi ;;
            esac 
            sleep 0.5 ;;
        attack)
            if [[ enemyfight -eq 1 ]]; then
                rngATK=$((RANDOM%ATK + 1 + nextatk))
                enemyHP=$((enemyHP-rngATK))
                nextatk=0
                case $room in 
                    2) goblinHP=$enemyHP ;;
                    3) skeletonHP=$enemyHP ;;
                    4) knightHP=$enemyHP ;;
                    5) ghoulHP=$enemyHP ;;
                    6) bossHP=$enemyHP ;;
                    7) wardenHP=$enemyHP ;;
                    8) mercenaryHP=$enemyHP ;;
                    9) wraithHP=$enemyHP ;;
                    10) batHP=$enemyHP ;;
                esac
                if [[ $rngATK == $ATK ]]; then
                    typewrite "${RB}Critical Hit!${G} You dealt $rngATK damage.${RE}" 
                    crit=$((crit+1))
                    if [[ $crit -gt 1 ]]; then
                        nextatk=$((crit-1))
                    fi
                else
                    typewrite "${R}You dealt $rngATK damage.${RE}" 
                    crit=0
                fi
                sleep 0.4
                if [[ $enemyHP -lt 1 ]]; then
                    typewrite "${G}You defeated the $enemytype ${RE}" 
                    enemydown=1  
                    coinprev=$coin
                    case $enemy in
                        1) coin=$((coin+RANDOM%10+1));;
                        2) coin=$((coin+RANDOM%10+1));;
                        3) coin=$((coin+RANDOM%15+1));;
                        4) coin=$((coin+RANDOM%20+1));;
                        5) coin=$((coin+RANDOM%25+1));;
                        6) coin=$((coin+RANDOM%50+1));;
                        7) coin=$((coin+RANDOM%30+1));;
                        *) coin=$((coin+RANDOM%20+1));;
                    esac
                    earnedcoin=$((coin-coinprev))
                    if [[ $earnedcoin -eq 1 ]]; then
                        typewrite "${GL}You earned${YB} 1 coin..."
                    else
                        typewrite "${GL}You earned${YB} $((coin-coinprev)) coins!"
                    fi
                    if [[ $enemy -eq 6 ]]; then
                        typewrite "${GL}You have finally escaped the ${YB}dungeons... of \$BASH.${GL} Thank you so much for playing this game."
                    elif [[ $enemy -eq 2 ]]; then
                        roll
                        rollarmor
                    elif [[ $enemy -eq 5 ]]; then
                        typewrite "${G}The Ghoul dropped a health potion! It has been added to your inventory."
                        inv["pot3"]=1
                    fi
                else 
                    rngDMG=$((RANDOM%enemyATK + 1))
                    typewrite "${R}Enemy dealt $rngDMG Damage to you.${RE}"
                    HP=$((HP-rngDMG))
                    if [[ $HP -lt 1 ]]; then
                        echo
                        typewrite "${RB}YOU DIED. Retry? (y/n):${RE}" "0.2"
                        read -e -n 1 retry
                        if [[ $retry == "y" || $retry == "n" ]]; then
                            retry=$retry
                        else
                            retry="n"
                        fi
                    fi
                fi
            else
                typewrite "${R}There is no enemy to fight.${RE}"
            fi
            if [[ "$retry" != "y" && "$retry" != "n" ]]; then
                sleep 0.8
            fi 
            ;;
        open*)
            if [[ $chestnum -eq 1 ]]; then
                if [[ $chestopened -ne 1 && $chestopened -ne 3 ]];then
                    if [[ $rngloot -eq 0 ]]; then
                        typewrite "${G}You found a Health Potion! It has been added to your inventory."
                        inv["pot2"]=1
                    else
                        rollhelm
                    fi
                    if [[ $chestopened -eq 2 ]];then
                        chestopened=3
                    else
                        chestopened=1
                    fi
                else
                    typewrite "You already opened this chest."
                fi
            elif [[ $chestnum -eq 2 ]]; then
                if [[ $rngloot -eq 1 ]]; then
                    typewrite "${G}You found a Health Potion! It has been added to your inventory."
                    inv["pot2"]=1
                else
                    rollhelm
                fi    
                if [[ $chestopened -eq 1 ]];then
                    chestopened=3
                else
                    chestopened=2
                fi
            fi 
            typewrite "${YB}Press [Enter] to continue.${RE}" "0.001"
            read -e nothing ;;
        hack)
            typewrite "${YB}God Mode enabled"
            sleep 0.5 
            ATK=50
            tHP=100
            coin=999
            HP=$tHP;;
        skip123)
            room=6
            enemybeaten=6
            roomdialogue ;;
        shop)
            echo "${GL}Available Items:

    ${GL}1- ${RE}Common ${GL}shovel ${RB}[5 ATK] ${YB}(5 coins)
    ${GL}2- ${G}Uncommon ${GL}iron sword ${RB}[7 ATK] ${YB}(10 coins)
    ${GL}3- ${B}Rare Basalt sword ${RB}[8 ATK] ${YB}(15 coins)
    ${GL}4- ${B}Rare Copper Spear ${RB}[9 ATK] ${YB}(18 coins)
    ${GL}5- ${P}Mythic Arc Blaster Hammer ${RB}[25 ATK] ${YB}(30 coins)
    ${GL}6- ${P}Mythic ${C}Stormbreaker ${RB}[50 ATK] ${YB}(100 coins)

    To buy, type 'buy x', where x is the item number in the shop.
    Buy anything?"
            echo
            read -p "> " buy
            read name buying <<< $buy
            if [[ "$name" != "buy" ]]; then
                continue
            else
                case $buying in
                    1) purchase=5 ;;
                    2) purchase=10 ;;
                    3) purchase=15 ;;
                    4) purchase=18 ;;
                    5) purchase=30 ;;
                    6) purchase=50
                esac
                if [[ $coin -gt $purchase || $coin -eq $purchase ]]; then
                    case $buying in
                        1) typewrite "${GL}You bought a ${RE}Common ${GL}shovel! Attack damage goes from $ATK ---> 5" ; weapon="${RE}Shovel" ; ATK=5 ;;
                        2) typewrite "${GL}You bought an ${G}Uncommon ${GL}iron sword! Attack damage goes from $ATK ---> 7" ; weapon="${G}Iron Sword" ; ATK=7 ;;
                        3) typewrite "${GL}You bought a ${B}Rare Basalt sword!${GL} Attack damage goes from $ATK ---> 8" ; weapon="${B}Basalt Sword" ; ATK=8 ;;
                        4) typewrite "${GL}You bought a ${B}Rare Copper Spear!${GL} Attack damage goes from $ATK ---> 9" ; weapon="${B}Copper Sword" ; ATK=9 ;;
                        5) typewrite "${GL}You bought a ${P}Mythic Arc Blaster Hammer!${GL} Attack damage goes from $ATK ---> 25" ; weapon="${P}Arc Blaster Hammer" ; ATK=25 ;;
                        6) typewrite "${GL}You bought a ${P}Mythic Stormbreaker!${GL} Attack damage goes from $ATK ---> 50" ; weapon="${P}Stormbreaker" ; ATK=50 ;;
                    esac
                    coin=$((coin-purchase))
                    weapon="${RE}Shovel"
                    typewrite "${YB}Press [Enter] to continue.${RE}" "0.001"
                    read -e nothing
                else
                    typewrite "${R}Insufficient Funds."
                    sleep 0.5
                fi
            fi ;;
        go*)
            read -r one two <<< "$1"
            case $two in
                north)
                    if [[ "$validdir" == *1* ]]; then 
                        typewrite "Going north" 
                        lastroom=$room
                        case $room in 
                            1) room=2 ;;
                            2) room=4 ;;
                            3) room=4 ;;
                            4) room=5 ;;
                            5) room=6 ;;
                            6)
                                echo
                                typewrite "${G}YOU HAVE ESCAPED." "0.2"
                                echo
                                sleep 0.5
                                typewrite "${R}..." "0.2"
                                typewrite "Or did you?" "0.1"
                                room=7
                                manageroom ;;
                            7) room=8 ;;
                            8) room=9 ;;
                            9) room=10 ;;
                        esac
                        dia=0
                        manageroom
                    else
                        typewrite "${R}There is no path in that direction.${RE}"
                        sleep 0.5
                    fi ;;
                east)
                    if [[ "$validdir" == *2* ]]; then
                        typewrite "Going east" 
                        lastroom=$room
                        if [[ $room -eq 1 ]]; then
                            room=3
                            dia=0
                            manageroom
                        elif [[ $room -eq 3 ]]; then
                            if [[ $chestopened -ne 1 && $chestopened -ne 3 ]]; then
                                typewrite "${P}There is a loot chest. Open it?"
                                chestnum=1
                                typewrite "${YB}Press [Enter] to continue.${RE}" "0.001"
                                read -e nothing
                            fi
                        elif [[ $room -eq 4 ]]; then
                            room=3
                            dia=0
                            if [[ $enemybeaten -eq 2 ]]; then
                                manageroom
                            else
                                manageroom 1
                            fi
                        fi
                    else
                        typewrite "${R}There is no path in that direction.${RE}"
                        sleep 0.5
                    fi ;;
                south)
                    if [[ "$validdir" == *4* ]]; then
                        typewrite "Going south" 
                        if [[ $room -eq 2 || $room -eq 3 ]]; then
                            room=1
                        elif [[ $room -eq 4 ]]; then
                            room=$lastroom
                        elif [[ $room -eq 6 ]]; then
                            if $enemybeaten -eq 6 ; then
                                typewrite "${R}Bro whyd you come back"
                            fi
                            room=5
                        else
                            room=$((room-1))
                        fi
                        enemyfight=0; dia=0; manageroom 1
                    else
                        typewrite "${R}There is no path in that direction.${RE}"
                        sleep 0.5
                    fi ;;
                west)
                    if [[ "$validdir" == *3* ]]; then
                        typewrite "Going West"
                        if [[ $room -eq 3 ]]; then
                            if [[ $chestopened -ne 2 && $chestopened -ne 3 ]]; then
                                typewrite "${P}There is a loot chest. Open it?"
                                chestnum=2
                                typewrite "${YB}Press [Enter] to continue.${RE}" "0.001"
                                read -e nothing
                            fi
                        elif [[ $room -eq 4 ]]; then
                            if [[ $alropened -eq 0 ]]; then
                                if [[ key -eq 1 ]]; then
                                    typewrite "In front of you stands a large door with a keyhole. Insert the key? (y/n)"
                                    read -e -n 1 open
                                    if [[ "$open" = "y" ]]; then
                                    validdir=0
                                        typewrite "${R}The large doors slide open, and inside you find an ancient wall and there lies, engraved into the stone, a riddle:"
                                        typewrite "${YB}I hold mountains with no stone, rivers with no water, and cities with no people. 
Fold me wrong, and a kingdom disappears. What am I?"
                                        read -p "> " ans
                                        case $ans in
                                            *map*)
                                                key=0
                                                typewrite "${R}..." "0.2"
                                                typewrite "${G}That is correct!${GL} The wall makes way to an old chest."
                                                typewrite "${GL}Inside it you find a ${P}Mythic Axe!${GL} Attack Damage has been increased from $ATK ---> 30!"
                                                ATK=30 
                                                weapon="Mythic Axe"
                                                alropened=1
                                                validdir=1234
                                                typewrite "${YB}Press [Enter] to continue.${RE}" "0.001"
                                                read -e nothing ;;
                                            *)
                                                typewrite "${R}Wrong answer."
                                                validdir=1234
                                                sleep 0.5 ;;
                                        esac
                                    else
                                        typewrite "${Y}Returning..."
                                        room=4
                                        if [[ $enemybeaten -eq 4 ]]; then
                                            manageroom 1
                                        else
                                            manageroom
                                        fi
                                        validdir=1234
                                        sleep 0.5
                                    fi
                                else
                                    typewrite "${R}???" "0.2"
                                    typewrite "You are not ready yet. You lack a key."
                                    sleep 0.5
                                fi
                            else
                                typewrite "You already went there."
                                sleep 0.5
                            fi
                        fi
                    else
                        typewrite "${R}There is no path in that direction.${RE}"
                        sleep 0.5
                    fi ;;
            esac 
            ;;
        help)
            echo "${B} Available Commands:
    go north/south/east/west - Traverse the map.
    attack - fight the current enemy in front. you deal a random damage from 1 to your max $ATK. The enemy will deal back damage to you.${RE} 
    map - Display the full map and where you are
    open chest - Open a chest (duh)
    inv - Display the inventory
    use health potion / rage potion - Use a healing / attack increasing potion (if you have it.)
    shop - Open the shop and buy stuff with coins.
    look- Tells the description of where you are and the rooms you can go to.
    flee - retreat from a fight and go back to the previous room."
        typewrite "${YB}Press [Enter] to continue.${RE}" "0.001" ; read -e nothing ;;
        *)
            echo "${R}Invalid Command"
            sleep 0.5
    esac
}

rollarmor() {
    rngarmor=$((RANDOM%4+1))
    case $rngarmor in
        1) typewrite "${GL}You found an ${G}old leather armor! ${GL}max HP increased by 1." ; armourequip="${G}old leather armor${C}" ; tHP=$((tHP+1)) ;;
        2) typewrite "${GL}You found a ${B}rusted chainmail armor! ${GL}max HP increased by 2." ; armourequip="${B}rusted chainmail armor${C}" ; tHP=$((tHP+2)) ;;
        3) typewrite "${GL}You found an ${YB}iron armor! ${GL}max HP increased by 3." ; armourequip="${YB}iron armor${C}" ; tHP=$((tHP+3)) ;;
        4) typewrite "${P}You found a medieval knight armor! max HP increased by 4." ; armourequip="${P}medieval knight armor${C}" ; tHP=$((tHP+4)) ;;
    esac
}

rollhelm() {
    rnghelmet=$((RANDOM%4+1))
    case $rnghelmet in
        1) typewrite "${GL}You found an old rusty helmet! ${G}max HP increased by 1." ; tHP=$((tHP+1)) ;;
        2) typewrite "${GL}You found a hard helmet! ${G}max HP increased by 2." ; tHP=$((tHP+2)) ;;
        3) typewrite "${GL}You found an iron helmet! ${G}max HP increased by 3." ; tHP=$((tHP+3)) ;;
        4) typewrite "${P}You found an indestructible helmet! ${G}max HP increased by 4." ; tHP=$((tHP+4)) ;;
    esac
}

roll() {
    rng=$((RANDOM%5 + 1))
    case $rng in
        1) typewrite "${GL}You found a ${RE}common${GL} slate sword! Attack damage has been increased from 5 --> 6." ; weapon="${RE}slate sword${C}" ; ATK=6 ;;
        2) typewrite "${GL}You found an ${G}Uncommon${GL} Copper sword! Attack damage has been increased from 5 --> 7." ; weapon="${G}Copper sword${C}" ; ATK=7 ;;
        3) typewrite "${GL}You found a ${B}Rare${GL} Iron sword! Attack damage has been increased from 5 --> 8." ; weapon="${B}Iron sword${C}" ; ATK=8 ;;
        4) typewrite "${GL}You found a ${YB}Legendary${GL} Obsidian sword! Attack damage has been increased from 5 --> 9." ; weapon="${YB}Obsidian sword${C}" ; ATK=9 ;;
        5) typewrite "${P}You found a Mythic Crystal sword! Attack damage has been increased from 5 --> 10." ; weapon="${P}Crystal sword${C}" ; ATK=10 ;;
    esac 

}

typewrite() {
    for ((i=0 ; i<${#1} ; i++)); do
        temp=${1:i:1}
        echo -n "$temp"        
        #sleep 0.002
        sleep ${2:-0.007}
    done
    echo
}

roomdialogue() {
    if [[ $enemyfight -eq 1 ]]; then
        case $room in
            1) typewrite "${G}The Armoury [ North ] and Treasury [ East ] are unlocked." ; enemybeaten=1 ; validdir=12 ;;
            2) typewrite "${G}The main hallway [ North ] is unlocked." ; enemybeaten=2 ; wentarm=1;  validdir=14 ;;
            3) typewrite "${G}The main hallway [ North ] is unlocked. There are loot chests [ East ] and [ West ]." ; enemybeaten=3 ; validdir=1234 ;;
            4) typewrite "${G}The Infirmary [ North ] is unlocked." ; enemybeaten=4 ; validdir=1234 ;;
            5) typewrite "${G}The Exit room [ North ] is unlocked." ; enemybeaten=5 ; validdir=14 ;;
            6) typewrite "${YB}The Exit doors have been unlocked. So far, traveller, you may rest now. Go north, and you have escaped." ; enemybeaten=6 ; validdir=14 ;;
            7) typewrite "${G}The Laboratory [ North ] is unlocked." ; enemybeaten=7 ; validdir=1 ;;
            8) typewrite "${G}The Cellar [ North ] is unlocked." ; enemybeaten=8 ; validdir=14 ;;
            9) typewrite "${G}The Crypt [ North ] is unlocked." ; enemybeaten=9 ; validdir=14 ;;
            10) typewrite "${YB}You see a bed. Time to rest for now and more rooms will be unlocked for another time. Goodbye.." "0.07" ; enemybeaten=8 ; validdir=0 ; echo ; exit 0 ;;
        esac
        enemyfight=0
        typewrite "${YB}Press [Enter] to continue.${RE}" "0.001"
        read -e nothing
    fi
}

updateenemy() {
    case $enemy in
        1) enemyATK=2 ; enemytHP=5 ; enemytype="Rat";;
        2) enemyATK=4 ; enemytHP=10 ; enemytype="Goblin";;
        3) enemyATK=6 ; enemytHP=15 ; enemytype="Skeleton";;
        4) enemyATK=8 ; enemytHP=20 ; enemytype="Knight";;
        5) enemyATK=9 ; enemytHP=25 ; enemytype="Ghoul" ;;
        6) enemyATK=10 ; enemytHP=40 ; enemytype="Dungeon Boss";;
        7) enemyATK=6 ; enemytHP=25 ; enemytype="Warden" ;; 
        8) enemyATK=5 ; enemytHP=20 ; enemytype="Mercenary" ;; 
        9) enemyATK=7 ; enemytHP=25 ; enemytype="Wraith" ;;
        10) enemyATK=8 ; enemytHP=10 ; enemytype="Bat" ;;
        11) enemyATK=15 ; enemytHP=50 ; enemytype="The Gatekeeper." ;;
    esac
    if [[ $enemy -eq 1 || $enemy -eq 7 ]]; then
        enemyHP=$enemytHP
    fi
}

manageroom() { 
    if [[ $dia == 0 ]]; then
        case $room in
            1)  
                if [[ $enemybeaten -eq 0 ]]; then
                    typewrite "${B}You have reached at the entrance. To your ${C}North${B} there is an ${BB}Armoury${B}. To ${C}East${B} there is a ${BB}treasury.${RE}" 
                    typewrite "${B}In the entrace room there is a ${RB}Rat [5 HP]${R}. You cannot continue without defeating the enemy.${RE}" 
                    validdir=0
                    enemy=1 
                else
                    typewrite "${B}You have reached at the entrance. To your ${C}North${B} there is an ${BB}Armoury${B}. To ${C}East${B} there is a ${BB}treasury.${RE}" 
                    validdir=12
                fi ;;
            2)
                if [[ $enemybeaten -eq 1 ]]; then
                    typewrite "${B}You have reached the Armoury. To the ${C}North${B} there is a main hallway.  To the ${C}South${B} there is the entrance room.  In front of you stands a ${RB}Goblin [10 HP]${RE}"
                    if [[ $potlooked -eq 0 ]]; then
                        typewrite "${G}You found a Health Potion! It has been added to your inventory. To use it, type 'use health potion'. ${RE}"
                        inv["pot"]=1
                        potlooked=1
                    fi
                    enemyHP=$goblinHP
                    enemy=2
                    validdir=4
                else
                    typewrite "${B}You have reached the Armoury. To the ${C}North${B} there is a giant hall. To the ${C}South${B} there is the entrance room. ${RE}"
                    validdir=14
                fi ;;
            3)  
                if [[ $enemybeaten -eq 1 || $enemybeaten -eq 2 ]]; then
                    typewrite "${B}You have reached the Treasury. To the north there is the main hallway. To the ${C}South${B} there is the entrance room.  In front of you stands a ${RB}Skeleton [15 HP]${RE}"
                    if [[ $wentarm -eq 0 ]]; then
                        typewrite "${Y}(Maybe you should come back after going to the armoury.)${RE}"
                    fi
                    enemyHP=$skeletonHP
                    enemy=3
                    validdir=234
                else
                    typewrite "${B}You have reached the Treasury. To the north there is the main hallway. To the ${C}South${B} there is the entrance room. East and West are loot chests."
                    validdir=1234
                fi ;;
            4)
                if [[ $enemybeaten -eq 2 || $enemybeaten -eq 3 ]]; then
                    typewrite "${B}You have reached the main hallway. The atmosphere is eerie. To the north the infirmary can be seen. To the ${C}South${B} there is the Armoury and ${C}east${B} is the treasury. ${R}[ West ] ???${C}.  In front of you stands a ${RB}Knight [20 HP]${RE}"   
                    if [[ $enemybeaten -eq 2 ]]; then
                        typewrite "${Y}(Maybe you should come back after going to the treasury)"
                    fi
                    enemyHP=$knightHP
                    enemy=4
                    validdir=423
                else
                    typewrite "${B}You have reached the main hallway. The atmosphere is eerie. To the north the infirmary can be seen. To the ${C}South${B} there is the Armoury and ${C}east${B} is the treasury. ${R}[ West ] ???${C}"
                    validdir=1234
                fi ;;
            5)
                if [[ $enemybeaten -eq 4 ]]; then
                    typewrite "${B}You have reached the Infirmary. The torches are flickering... To the ${C}North${B} the exit is faintly visible. To the ${C}South${B} there is the Main Hallway. In your path stands an ominous ${RB}Ghoul [25 HP]${B}"
                    enemyHP=$ghoulHP
                    enemy=5
                    validdir=4
                else
                    typewrite "${B}You have reached the Infirmary. North is the exit room, South is the Main Hallway"
                    validdir=14
                fi ;;       
            6)
                if [[ $enemybeaten -eq 5 ]]; then
                    typewrite "${B}You have reached the Exit room. The Giant metal doors stand there, behind the ${RB}Dungeon boss [40 HP]${B}. Defeat it to find your way to victory."
                    enemyHP=$bossHP
                    enemy=6
                    validdir=4
                    sleep 0.5
                    if [[ $alropened -eq 0 ]]; then
                        typewrite "${Y}You see something shining on the ground beneath..."
                        typewrite "${Y}You found a ${YB}Key!${Y} Maybe it opens a room?"
                        key=1
                    fi
                else
                    typewrite "${B}You have reached the Exit room. Go north, and you have escaped."
                    validdir=14
                fi ;;
            7)
                if [[ $enemybeaten -eq 6 ]]; then
                    typewrite "${Y} The large doors open to... more rooms?!? You cannot rest, traveller, for you must finish the journey you have set out for."
                    sleep 0.5
                    typewrite "${B} You find some stairs, with which you go down deeper into the dungeons... ${R}The map has stopped here, and you find darkness ahead.${B} It opens to a Brewery. In which you find a ${RB} Warden [30 HP]"
                    if [[ $ragelooked -ne 1 ]]; then
                        typewrite "${GL}You found a ${RB}RAGE Potion!${G} Type 'use rage potion' to use it."
                        inv["rage"]=1
                        ragelooked=1
                    fi
                    enemyHP=$wardenHP
                    validdir=0
                    enemy=7 
                else
                    typewrite "${B}You have reached the Brewery. To the North is the Laboratory and to the South are the large gates which appears to be closed."
                    validdir=1
                fi ;; 
            8)
                if [[ $enemybeaten -eq 7 ]]; then
                    typewrite "${B}You have reached the Laboratory. To the North is the Cellar. In front of you stands a ${RB}Mercenary [20 HP]"
                    if [[ $potlooked2 -eq 0 ]]; then
                        typewrite "${G}You found a Health Potion! It has been added to your inventory. To use it, type 'use health potion'. ${RE}"
                        inv["pot4"]=1
                        potlooked2=1
                    fi
                    enemyHP=$mercenaryHP
                    validdir=4
                    enemy=8
                else
                    typewrite "${B}You have reached the Laboratory. To the North is the Cellar and South is the Brewery."
                    validdir=14
                fi ;; 
            9)
                if [[ $enemybeaten -eq 8 ]]; then
                    typewrite "${B}You have reached the Cellar. To the North is the Crypt. In front of you stands a ${RB}Wraith [25 HP]"
                    enemyHP=$wraithHP
                    validdir=4
                    enemy=9
                else
                    typewrite "${B}You have reached the Cellar. To the North is the Crypt and South is the Laboratory."
                    validdir=14
                fi ;; 
            10)
                if [[ $enemybeaten -eq 9 ]]; then
                    typewrite "${B}You have reached the Crypt. To the North is the Guardroom. The final door between you and freedom. In front of you stands a ${RB}Bat [10 HP]"
                    enemyHP=$batHP
                    validdir=4
                    enemy=10
                else
                    typewrite "${B}You have reached the Crypt. To the North is ${R}Unknown...${B} and South is the Cellar."
                    validdir=14
                fi ;; 
        esac
        if [[ $1 -eq 1 ]]; then
            enemydown=1
            enemyfight=0
        elif [[ $1 -eq 2 ]]; then
            #nothing
            HP=$HP
        else
            if [[ $enemybeaten -lt $enemy ]]; then
                enemyfight=1
                updateenemy
                enemydown=0
            fi
        fi
        dia=1
        typewrite "${YB}Press [Enter] to continue.${RE}" "0.001"
        read -e nothing
    fi
    if [[ $enemydown == 1 ]]; then
        if [[ $1 -ne 1 ]]; then
            roomdialogue 
        fi
    fi
}

renderHUD() {
    clear
    renderbar
    tput cup 0 0
    printf '\033[H'
    echo "${W}╔═══════════════════════════════════════════════════════════════════════════╗"
    echo "|${G}[HP]: ${green}$bar${RE}$barextra${W}| [$HP/$tHP]"
    if [[ enemyfight -eq 1 ]]; then
        echo "╠═══════════════════════════════════════════════════════════════════════════╣"
        echo "|${RB}[Enemy HP]: ${red}$enemybar${RE}$enemyextra${W}| [$enemyHP]"
        echo "╠═══════════════════════════════════════════════════════════════════════════╣ ${RB}[ATK = $ATK]${W}"
        echo "   ${RB}Primary: $weapon ${W}  |   ${RB}Armour: $armourequip ${W}  |   ${YB}Coins: $coin ${W}"
        echo " \_=═════════════════════════════════════════════════════════════════════=_/${RE}"
    else
        echo "╠═══════════════════════════════════════════════════════════════════════════╣ ${RB}[ATK = $ATK]${W}"
        echo "   ${RB}Primary: $weapon ${W}  |   ${RB}Armour: $armourequip ${W}  |   ${YB}Coins: $coin ${W}"
        echo " \_=═════════════════════════════════════════════════════════════════════=_/${RE}"
    fi
    echo
}

renderbar() {
    bar=""
    barpercent=$((HP*68/tHP))
    for (( i=0; i<$barpercent; i++)); do
        bar="$bar "
    done
    barextra=$(printf ' %.0s' $(seq 1 $((69 - ${#bar}))))
    enemybar=""
    enemypercent=$((enemyHP*62/enemytHP))
    for (( j=0; j<$enemypercent; j++)); do
        enemybar="$enemybar "
    done
    enemyextra=$(printf ' %.0s' $(seq 1 $((63 - ${#enemybar}))))
} 

while true ; do
    room=1
    tHP=10
    HP=$tHP
    ATK=5
    dia=0
    enemy=1
    enemydown=0
    command=0
    retry=0
    enemytHP=$test
    enemybeaten=0
    potlooked=0
    goblinHP=10
    skeletonHP=15
    wardenHP=25
    mercenaryHP=20
    wraithHP=25
    batHP=10
    knightHP=20
    ghoulHP=25
    wentarm=0
    rngloot=$((RANDOM%2))
    bossHP=40
    key=0
    coin=0
    weapon="${RE}wooden sword"
    armourequip="${RE}none"

    updateenemy
    renderHUD
    if [[ $1 == "ch2" ]]; then
        enemybeaten=6
        evaluate "skip123"
    else
        typewrite "${B}Welcome to Dungeons of Bash."
        typewrite "type ${G}'help'${B} for Available commands${RE}"

        read -n 1 -p "${B}Enter? (y/n): " enter
        echo
        if [[ "$enter" == "n" ]]; then 
            echo "${R}Well you dont have an option...${RE}"
        fi
    fi
    manageroom
    renderHUD

    while [[ true ]]; do
        if [[ $retry == "y" || $retry == "n" ]]; then
            break
        else
            read -e -p "${C}> " input

            evaluate "$input"
            manageroom
            renderHUD
        fi
    done
    if [[ $retry == "y" ]]; then
        enemyfight=0
        renderHUD
        continue
    else
        break
    fi
done
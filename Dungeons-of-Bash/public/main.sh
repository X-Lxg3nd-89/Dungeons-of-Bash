#!/bin/bash

evaluate() {
    case $1 in
        attack)
            rngATK=$((RANDOM%ATK + 1))
            enemyHP=$((enemyHP-rngATK))
            if [[ $rngATK == $ATK ]]; then
                typewrite "Critical Hit! You dealt $rngATK damage. " "0.04"
            else
                typewrite "You dealt $rngATK damage." "0.04"
            fi
            sleep 0.2
            if [[ $enemyHP -lt 1 ]]; then
                typewrite "You defeated $enemytype" 
                enemydown=1   
            else 
                rngDMG=$((RANDOM%enemyATK))
                typewrite "Enemy dealt $rngDMG Damage to you. $enemyHP"
            fi
            ;;
        go*)
            read -r one two <<< "$1"
            case $two in
                north)
                    if [[ "$validdir" == *1* ]]; then 
                        typewrite "Going north" 
                    else
                        typewrite "There is no path in that direction."
                    fi
                    ;;
            esac
            ;;
        help)
            echo " Available Commands:
    go north/south/east/west - Traverse the map.
    attack - fight the current enemy in front. you deal a random damage from 1 to your max $ATK. The enemy will deal back damage to you.
    flee - Retreat from the fight and the enemy stays where it is.
    use potion - Use a Health regen potion which restores health (if you have collected one)
    open chest - If you are near one, you can open it. " ;;
    esac
}

typewrite() {
    for ((i=0 ; i<${#1} ; i++)); do
        temp=${1:i:1}
        echo -n "$temp"
        #sleep ${2:-0.05}
        sleep 0.005
    done
    echo
}

roomdialogue() {
    case $room in
        1) typewrite "The treasury (east) and Armoury (north) are unlocked!" ; validdir=12 ;;
    esac
}

manageroom() {
    if [[ $room == 1 && $dia == 0 ]]; then
        typewrite "You have reached at the entrance. To your north there is an Armoury. To east there is a treasury. In the entrace room there is a Rat [5 HP]. You cannot continue without defeating the Rat." "0.03"
        case $enemy in
            1) enemyATK=2 ; enemyHP=5 ; enemytype="Rat";;
            2) enemyATK=4 ; enemyHP=10 ; enemytype="Goblin";;
            3) enemyATK=6 ; enemyHP=15 ; enemytype="Skeleton";;
            5) enemyATK=8 ; enemyHP=20 ; enemytype="Zombified Knight";;
            6) enemyATK=10 ; enemyHP=40 ; enemytype="Dungeon Boss";;
        esac
        dia=1
    fi
    if [[ $enemydown == 1 ]]; then
        roomdialogue 1
    fi
}

room=1
HP=10
ATK=5
dia=0
enemy=1
enemydown=0

typewrite "Welcome to Dungeons of Bash."
typewrite "type 'help' for Available commands"

while [[ true ]]; do
    manageroom
    read -e -p "> " input
    evaluate "$input"
done
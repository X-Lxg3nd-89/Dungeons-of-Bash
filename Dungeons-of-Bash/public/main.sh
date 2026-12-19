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
            sleep 0.4
            if [[ $enemyHP -lt 1 ]]; then
                typewrite "You defeated $enemytype" 
                enemydown=1   
            else 
                rngDMG=$((RANDOM%enemyATK + 1))
                typewrite "Enemy dealt $rngDMG Damage to you. $enemyHP"
                HP=$((HP-rngDMG))
                if [[ $HP -lt 1 ]]; then
                echo
                    typewrite "                    YOU DIED. Retry? (y/n):" "0.2"
                    read -e -n 1 retry
                    if [[ $retry == "y" || $retry == "n" ]]; then
                        retry=$retry
                    else
                        retry="n"
                    fi
                fi
            fi
            sleep 1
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
            if [[! $retry == "y" || $retry == "n" ]]; then
                sleep 1
            fi 
            ;;
        help)
            echo " Available Commands:
    go north/south/east/west - Traverse the map.
    attack - fight the current enemy in front. you deal a random damage from 1 to your max $ATK. The enemy will deal back damage to you.
    flee - Retreat from the fight and the enemy stays where it is.
    use potion - Use a Health regen potion which restores health (if you have collected one)
    open chest - If you are near one, you can open it. " ; sleep 5 ;;
        *)
            echo "Invalid Command"
            sleep 0.5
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
    sleep 1
}

manageroom() {
    if [[ $room == 1 && $dia == 0 ]]; then
        typewrite "You have reached at the entrance. To your north there is an Armoury. To east there is a treasury. In the entrace room there is a Rat [5 HP]. You cannot continue without defeating the Rat." "0.03"
        case $enemy in
            1) enemyATK=10 ; enemytHP=$test ; enemytype="Rat";;
            2) enemyATK=4 ; enemytHP=10 ; enemytype="Goblin";;
            3) enemyATK=6 ; enemytHP=15 ; enemytype="Skeleton";;
            5) enemyATK=8 ; enemytHP=20 ; enemytype="Zombified Knight";;
            6) enemyATK=10 ; enemytHP=40 ; enemytype="Dungeon Boss";;
        esac
        enemyHP=$enemytHP
        dia=1
        enemyfight=1
        sleep 1
    fi
    if [[ $enemydown == 1 ]]; then
        roomdialogue 1
    fi
}

renderHUD() {
    clear
    renderbar
    tput cup 0 0
    printf '\033[H'
    echo "|===========================================================================|"
    echo "|~~HP: $bar|"
    if [[ enemyfight -eq 1 ]]; then
        echo "|                                                                           |"
        echo "|~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|"
        echo "|~~Enemy HP: $enemybar|"
        echo " \_________________________________________________________________________/"
    else
        echo " \_________________________________________________________________________/"
    fi
    echo
    echo
    echo "HP: $HP"
}

renderbar() {
    bar=""
    barpercent=$((HP*68/tHP))
    for (( i=0; i<$barpercent; i++)); do
        bar="$bar#"
    done
    bar+=$(printf '_%.0s' $(seq 1 $((69 - ${#bar}))))
    enemybar=""
    enemypercent=$((enemyHP*62/enemytHP))
    for (( j=0; j<$enemypercent; j++)); do
        enemybar="$enemybar#"
    done
    enemybar+=$(printf '_%.0s' $(seq 1 $((63 - ${#enemybar})))-1)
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
    test=50
    enemytHP=$test

    renderHUD

    typewrite "Welcome to Dungeons of Bash."
    typewrite "type 'help' for Available commands"

    read -n 1 -p "Enter? (y/n): " enter
    echo
    if [[ "$enter" == "n" ]]; then 
        echo "Well you dont have an option..."
    fi
    manageroom
    renderHUD

    while [[ true ]]; do
        if [[ $retry == "y" || $retry == "n" ]]; then
            break
        else
            read -e -p "> " input

            evaluate "$input"
            manageroom
            renderHUD
        fi
    done
    if [[ $retry == "y" ]]; then
        renderHUD
        continue
    else
        break
    fi
done
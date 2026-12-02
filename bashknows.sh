#!/bin/bash

clear

echo -e "Bash knows: "

echo "
[1] Risk Of Resources
[2] Dictionary
[3] Jamal's Portfolio
[4] Exit
"

read -p "Selection: " selected

case $selected in
    '1')
        ./RiskOfRain.sh
    ;;

    '2')
        ./Dictionary.sh
    ;;

    '3')
        ./Portfolio.sh
    ;;

    '4')
        echo "BYE!!"
    ;;
esac
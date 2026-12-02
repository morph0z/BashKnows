#!/bin/bash

clear

html_gotted="$(curl -s "https://www.riskofresources.com/proc")"
if [[ -z $html_gotted ]]; then
    echo "try again when you have internet"
else
    #Getting proc Projectiles/Items
    temp_file_name=temp_risk_of_resources
    
    touch $temp_file_name.txt
    echo $html_gotted > $temp_file_name.txt

    #Get proc item names
    mapfile -t proc_item_names < <(grep -oP "(?<=<span class=\"item-name svelte-1v8ck23\">).*?(?=</span>)" $temp_file_name.txt)

    #Get proc item names
    mapfile -t proc_item_coeff < <(grep -oP "(?<=<span class=\"grid-item item-proc font-times svelte-1v8ck23\">).*?(?=</span>)" $temp_file_name.txt)

    rm $temp_file_name.txt

    menu_options="
    [1] List all proc items/projectiles with proc coefficent
    [2] Search specific item proc coefficent
    [3] List items with a specific proc coefficent
    "

    echo "$menu_options"

    read -p "Option: " option

    case $option in
        '1')
            clear
            for ((i=0; i<"${#proc_item_names[@]}"; i++)); do
                echo "${proc_item_names[i]}" ":" "${proc_item_coeff[i]}"
            done
        ;;
        '2')
            read -p "Item name: " search_name

            lower_search=${search_name,,}

            success=false

            declare -i index=0
            for item in "${proc_item_names[@]}"; do
                lower_item=${item,,}
                case "$lower_item" in
                    *$lower_search*) echo -n "$item"; echo ": ${proc_item_coeff[index]}"; success=true  ;;
                esac
                index+=1
            done

            if [[ $success == false ]]; then
                echo "Item not found!"
            fi

        ;;
        '3')
            read -p "Proc coefficent: " search_coeff

            success=false

            declare -i index=0
            for coeff in "${proc_item_coeff[@]}"; do
                case "$coeff" in
                    *$search_coeff*) echo -n "$coeff"; echo ": ${proc_item_names[index]}"; success=true  ;;
                esac
                index+=1
            done

            if [[ $success == false ]]; then
                echo "Items not found!"
            fi
        ;;
    esac
fi

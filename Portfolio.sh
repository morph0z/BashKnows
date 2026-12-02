#!/bin/bash

clear

html_gotted="$(curl -s "https://morph0z.github.io/")"

temp_file_name=temp_portfolio
#catch errors
touch $temp_file_name.txt

echo $html_gotted > $temp_file_name.txt

title=$(grep -oP "(?<=<title>).*?(?=</title>)" $temp_file_name.txt)

front_page_title=$(grep -oP "(?<=<h1 class = \"title\">).*?(?=</h1>)" $temp_file_name.txt)
front_page_subtitle=$(grep -oP "(?<=<p class = \"subtitle\">).*?(?=</p>)" $temp_file_name.txt)

text1=$(grep -oP "(?<=<div id=\"textBoxRight1\" style=\"white-space: pre-wrap;\">ABOUT ME <br>).*?(?=</div>)" $temp_file_name.txt)


echo $title

echo 

echo $front_page_title
echo $front_page_subtitle

echo

echo $text1


rm $temp_file_name.txt
#!/bin/bash

#curl [protocol:[dictionary_URL]:[word]

clear

read -p "Word to search: " word

curl dict://dict.org/d:$word
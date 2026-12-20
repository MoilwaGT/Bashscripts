#!/bin/bash

#By Gregory
#Dated 20/12/2026
# Exercising with the read command

read -p "What is your first name?:" name

read -p "What is your surname/family name?:" surname

read -N 4 -p "What is your extension number?:" extension

read -s -p "What access code would you like to use when dialing in?:" code

echo "name:$name,surname:$surname,extention:$extension,code:$code" >> extension.csv

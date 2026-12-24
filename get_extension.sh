#!/bin/bash

#By Gregory
#Dated 20/12/2026
# Exercising with the read command

read -p "What is your first name?:" name

read -p "What is your surname/family name?:" surname

PS3="Please select the type of phone you want:"

select phone in headset handheld;
do
echo "$phone"
break
done

PS3="Please select your department:"
select department in finace sales customer service engineering;
do
echo "$department"
break
done

read -N 4 -p "What is your extension number?:" extension

read -s -p "What access code would you like to use when dialing in?:" code

echo "name:$name,surname:$surname,phone:$phone,department:$department,extention:$extension,code:$code" >> extension.csv

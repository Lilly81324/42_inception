#!/bin/bash

cd /var/www/html/html_data

if [ $(ls /var/www/html/sikunne.42.fr/static | wc -l) -eq 0 ]
then
    echo "No html files in Volume, copying backup"
    cp -r ./static/. /var/html/www/sikunne.42.fr/static
else
    echo "Html files already exist in Volume"
fi

#!/bin/bash

while [ true ] ; do
    echo -n "    User input >"
    read var
    var=$(echo "$var" | tr "=" " ")
    export "$var" 2>/dev/null
    if [ $? -eq 1 ] ; then
        echo "Invalid Syntax, only alphanumeric characters or '_'"
        continue
    fi
    break
done
var=$var

echo "Result: $var"
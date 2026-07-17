#!/bin/bash
echo "=================================="
echo "          USER CHECKER            "
echo "=================================="

echo "Enter Linux username:"
read username

if id $username > /dev/null 2>&1
then
    echo "User exists!"
    echo "------------------------"
    
    echo "UID:"
    id -u $username
    
    echo "Home Directory:"
    getent passwd $username | awk -F: '{print $6}'
    
    echo "Default Shell:"
    getent passwd $username | awk -F: '{print $7}'
else
    echo "Error: User $username does not exist"
fi

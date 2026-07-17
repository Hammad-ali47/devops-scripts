#!/bin/bash

echo "-----------------------------------"
echo "==========SERVICE CHECKER=========="
echo "-----------------------------------"
echo
echo "Enter the service name to check: "
read service
echo
if systemctl list-unit-files --type=service | grep -q "^$service.service"
then
    if systemctl is-active --quiet $service
    then
        echo "$service is in ACTIVE state"
    else
	echo "Here the steps to  start it manually: "
	echo
        echo "$service is installed but INACTIVE"
        echo "In order to start $service, type command:"
        echo "sudo systemctl start $service"
        echo
    fi
else
    echo "$service is not Installed"
    echo
fi

#Modified for day-11 task

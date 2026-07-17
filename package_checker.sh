#!/bin/bash
echo "=================================="
echo "         PACKAGE CHECKER          "
echo "=================================="

echo "Enter package name:"
read package

if dpkg -s $package > /dev/null 2>&1
then
    echo "$package is installed"
    dpkg -s $package | grep "Version:"
else
    echo "$package is not installed"
    echo "To install it, type: sudo apt install $package"
fi

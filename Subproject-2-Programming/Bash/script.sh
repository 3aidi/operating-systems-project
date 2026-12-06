#!/bin/bash

read -p "Enter student name: " name
read -p "Enter mark 1: " mark1
read -p "Enter mark 2: " mark2
read -p "Enter mark 3: " mark3

average=$(echo "scale=2; ($mark1 + $mark2 + $mark3) / 3" | bc)

echo
echo "Student: $name"
echo "Marks: $mark1 $mark2 $mark3"
echo "Average: $average"

if (( $(echo "$average >= 50" | bc -l) )); then
    echo "Result: PASS"
else
    echo "Result: FAIL"
fi

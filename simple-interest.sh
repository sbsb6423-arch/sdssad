
#!/bin/bash

# Simple Interest Calculator

echo "================================"
echo "     SIMPLE INTEREST CALCULATOR"
echo "================================"

read -p "Enter Principal Amount: " principal
read -p "Enter Annual Interest Rate (%): " rate
read -p "Enter Time (Years): " time

if [[ ! "$principal" =~ ^[0-9]+([.][0-9]+)?$ ]] || \
   [[ ! "$rate" =~ ^[0-9]+([.][0-9]+)?$ ]] || \
   [[ ! "$time" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
    echo "Error: Please enter valid positive numbers."
    exit 1
fi

interest=$(awk "BEGIN {printf \"%.2f\", ($principal * $rate * $time) / 100}")

echo "--------------------------------"
echo "Principal Amount: $principal"
echo "Interest Rate: $rate%"
echo "Time: $time years"
echo "Simple Interest: $interest"
echo "================================"

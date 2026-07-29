#!/bin/bash

# Simple Interest Calculator
# This script computes simple interest based on user input

# Function to calculate simple interest
calculate_simple_interest() {
    local principal=$1
    local rate=$2
    local time=$3
    
    # Simple Interest = (Principal * Rate * Time) / 100
    echo "scale=2; ($principal * $rate * $time) / 100" | bc
}

# Display header
echo "======================================"
echo "   SIMPLE INTEREST CALCULATOR"
echo "======================================"
echo ""

# Get user input for Principal
read -p "Enter Principal Amount (P): " principal
if ! [[ "$principal" =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
    echo "Error: Please enter a valid number for Principal."
    exit 1
fi

# Get user input for Rate of Interest
read -p "Enter Rate of Interest (R) in %: " rate
if ! [[ "$rate" =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
    echo "Error: Please enter a valid number for Rate of Interest."
    exit 1
fi

# Get user input for Time Period
read -p "Enter Time Period (T) in years: " time
if ! [[ "$time" =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
    echo "Error: Please enter a valid number for Time Period."
    exit 1
fi

# Calculate simple interest
interest=$(calculate_simple_interest $principal $rate $time)

# Display the result
echo ""
echo "======================================"
echo "              RESULT"
echo "======================================"
echo "Principal Amount (P):   $principal"
echo "Rate of Interest (R):   $rate%"
echo "Time Period (T):        $time years"
echo "--------------------------------------"
echo "Simple Interest (SI):   $interest"
echo "Total Amount (P + SI):  $(echo "scale=2; $principal + $interest" | bc)"
echo "======================================"
